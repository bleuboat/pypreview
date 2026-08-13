from future315 import frozendict, sentinel

frozen = frozendict({1: 1, 2: 3, 5: 8})
print(frozen)
print(hash(frozen))
print(hash(frozen))

MISSING = sentinel("MISSING", repr="<MISSING>")
print(MISSING)
print(MISSING.__name__)
print(MISSING.__module__)
MISSING.__module__ = "builtins"
print(MISSING.__module__)

def example(default: int | MISSING = MISSING):
    if default == MISSING:
        default = 0
    return default

print(example())
print(example(1))
print(example(None))