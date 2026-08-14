# cython: language_level=3

import builtins, sys, typing, types

__all__ = ["frozendict", "open", "sentinel"]

cdef class frozendict:
    cdef readonly dict _dict
    cdef readonly Py_ssize_t _cached_hash

    def __cinit__(self, *args, **kwargs):
        self._dict = dict(*args, **kwargs)
        self._cached_hash = -1

    @classmethod
    def fromkeys(cls, iterable, value=None):
        return cls({item: value for item in iterable})

    cpdef frozendict copy(self):
        return self

    cpdef object get(self, key, default=None):
        return self._dict.get(key, default)

    cpdef object keys(self):
        return self._dict.keys()

    cpdef object values(self):
        return self._dict.values()

    cpdef object items(self):
        return self._dict.items()

    cdef Py_ssize_t _hash(self):
        if self._cached_hash != -1:
            return self._cached_hash
        cdef Py_ssize_t h = 0
        cdef object k, v
        for k, v in self._dict.items():
            p = hash(k) + hash(v)
            h ^= ((p ^ 89869747) ^ (p << 16)) * 3644798167
        h ^= 1927868237
        h ^= (h >> 11) ^ (h >> 25);
        h = h * 69069 + 907133923;
        if h == -1:
            h = 590923713
        self._cached_hash = h
        return h

    def __repr__(self):
        return f"{type(self).__name__}({self._dict!r})"

    def __len__(self):
        return self._dict.__len__()

    def __getitem__(self, key, /):
        return self._dict.__getitem__(key)

    def __reversed__(self):
        return self._dict.__reversed__()

    def __iter__(self):
        return self._dict.__iter__()

    def __contains__(self, key):
        return self._dict.__contains__(key)

    def __hash__(self):
        return self._hash()

    def __or__(self, value, /):
        if isinstance(value, frozendict):
            return type(self)(self._dict | value._dict)
        return type(self)(self._dict | value)

    def __ror__(self, value, /):
        if isinstance(value, frozendict):
            return type(self)(value._dict | self._dict)
        return value | self._dict

    def __eq__(self, other):
        if isinstance(other, frozendict):
            return self._dict == other._dict
        return self._dict == other

    def __ne__(self, other):
        if isinstance(other, frozendict):
            return self._dict != other._dict
        return self._dict != other

    __class_getitem__ = classmethod(types.GenericAlias)

cpdef object open(
    object file,
    str mode = "r",
    int buffering = -1,
    object encoding = None,
    object errors = None,
    object newline = None,
    bool closefd = True,
    object opener = None,
):
    if encoding is None:
        encoding = "utf-8"
    return builtins.open(
        file=file,
        mode=mode,
        buffering=buffering,
        encoding=encoding,
        errors=errors,
        newline=newline,
        closefd=closefd,
        opener=opener,
    )

cdef class sentinel:
    cdef readonly str name
    cdef readonly str module
    cdef readonly object repr

    def __cinit__(self, str name, /, *, object repr=None):
        self.name = name
        self.module = sys._getframemodulename()
        self.repr = repr

    @property
    def __name__(self):
        return self.name
    
    @property
    def __module__(self):
        return self.module
    
    @__module__.setter
    def __module__(self, value):
        self.module = value

    def __repr__(self):
        if self.repr is not None:
            return self.repr
        return self.name

    cpdef sentinel __copy__(self):
        return self

    cpdef sentinel __deepcopy__(self, memo):
        return self

    cpdef object __reduce__(self):
        return (sentinel, (self.name,))

    def __or__(self, other, /):
        return typing.Union[self, other]

    def __ror__(self, other, /):
        return typing.Union[other, self]

    def __eq__(self, value):
        if not isinstance(value, sentinel):
            return False
        return self.name == (<sentinel>value).name

    def __ne__(self, value):
        if not isinstance(value, sentinel):
            return True
        return self.name != (<sentinel>value).name