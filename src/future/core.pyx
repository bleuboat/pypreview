# cython: language_level=3

import sys, typing

class frozendict:
    def __init__(self, *args, **kwargs) -> None:
        self._dict = dict(*args, **kwargs)

    def copy(self):
        return self

    @classmethod
    def fromkeys(cls, iterable, value=None, /):
        return cls({item: value for item in iterable})

    def get(self, key, default=None, /):
        return self._dict.get(key, default)

    def keys(self):
        return self._dict.keys()

    def values(self):
        return self._dict.values()

    def items(self):
        return self._dict.items()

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

    def __hash__(self) -> int:
        return hash(frozenset(hash(k) + hash(v) for k, v in self.items()))

    def __or__(self, value, /):
        if isinstance(value, frozendict):
            return type(self)(self._dict | value._dict)
        return type(self)(self._dict | value)

    def __ror__(self, value, /):
        if isinstance(value, frozendict):
            return type(self)(value._dict | self._dict)
        return value | self._dict

class sentinel:
    def __new__(cls, name, /, *, repr=None):
        self = super().__new__(cls)
        self.name = name
        self.module = sys._getframemodulename()
        self.repr = repr
        return self
    
    @property
    def __name__(self):
        return self.name
    
    @property
    def __module__(self):
        return self.module

    def __repr__(self):
        if self.repr is not None:
            return self.repr
        return self.name

    def __copy__(self, /):
        return self

    def __deepcopy__(self, memo, /):
        return self

    def __reduce__(self):
        return (sentinel, (self.name,))

    def __or__(self, other, /):
        return typing.Union[self, other]

    def __ror__(self, other, /):
        return typing.Union[other, self]

    def __eq__(self, value):
        return isinstance(value, sentinel) and self.name == value.name

    def __ne__(self, value):
        return not isinstance(value, sentinel) or self.name != value.name