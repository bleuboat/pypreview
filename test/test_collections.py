from pypreview.py315 import collections

c = collections.Counter(a=5, b=3, c=2, d=2)
d = collections.Counter(a=1, b=3, c=5, e=1)

result = c ^ d
print(result)

c ^= d
print(c)