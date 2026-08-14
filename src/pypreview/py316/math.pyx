# cython: language_level=3

from math import *

cpdef double sinpi(double x):
    cdef double y
    cdef double r
    cdef int n
    if not isfinite(x):
        return sin(x)
    y = fmod(fabs(x), 2.0)
    n = (<int>round(2.0 * y))
    if n == 0:
        r = sin(pi * y)
    elif n == 1:
        r = cos(pi * (y - 0.5))
    elif n == 2:
        r = sin(pi * (1.0 - y))
    elif n == 3:
        r = -cos(pi * (y - 1.5))
    else:
        r = sin(pi * (y - 2.0))
    return copysign(1.0, x) * r

cpdef double cospi(double x):
    if not isfinite(x):
        return cos(x)
    x = fabs(x - 2.0 * round(0.5 * x))
    if x <= 0.25:
        return cos(pi * x);
    if x == 0.5:
        return 0.0
    if x <= 0.75:
        return sin(pi * (0.5 - x))
    return -cos(pi * (1.0 - x))

cpdef double tanpi(double x):
    cdef double y
    cdef double absy
    if not isfinite(x):
        return tan(x)
    y = x - 2.0 * round(0.5 * x)
    absy = fabs(y)
    if absy == 0.0:
        return copysign(0.0, x)
    if absy == 1.0:
        return copysign(0.0, -x)
    if absy == 0.5:
        return 1.0 / copysign(0.0, y)
    if absy <= 0.25:
        return tan(pi * y)
    if absy > 0.5:
        y -= copysign(1.0, y)
        absy = fabs(y)
    return copysign(1.0 / tan(pi * (0.5 - absy)), y)

cpdef double asinpi(double x):
    cdef double r = asin(x) / pi
    cdef double absr = fabs(r)
    if isfinite(absr) and absr > 0.5:
        return copysign(0.5, r)
    return r

cpdef double acospi(double x):
    if x >= 0.5:
        return 2.0 * asin(sqrt((1.0 - x) / 2.0)) / pi
    cdef double r = acos(x) / pi
    cdef double absr = fabs(r)
    if isfinite(absr) and absr > 1.0:
        return copysign(1.0, r)
    return r

cpdef double atanpi(double x):
    cdef double r = atan(x) / pi
    cdef double absr = fabs(r)
    if isfinite(absr) and absr > 0.5:
        return copysign(0.5, r)
    return r

cpdef double atan2pi(double y, double x):
    cdef double r = atan2(y, x) / pi
    cdef double absr = fabs(r)
    if isfinite(absr) and absr > 1.0:
        return copysign(1.0, r)
    return r