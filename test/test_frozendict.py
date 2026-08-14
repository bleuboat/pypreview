from pypreview.py315 import frozendict

frozen = frozendict({1: 1, 2: 3, 5: 8})
print(frozen)
print(hash(frozen))
print(hash(frozen))