# cython: language_level=3

from re import *
from re import __all__ as __all__

__all__.append("prefixmatch")

cpdef object prefixmatch(str pattern, str string, object flags=0):
    return match(pattern, string, flags)