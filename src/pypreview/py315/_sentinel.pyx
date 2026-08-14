# cython: language_level=3

import sys, typing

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