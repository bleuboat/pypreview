# cython: language_level=3

from re import *

cpdef object prefixmatch(str pattern, str string, object flags=0):
    return match(pattern, string, flags)