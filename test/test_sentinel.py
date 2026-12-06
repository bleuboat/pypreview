from pypreview.py315 import sentinel

MISSING = sentinel("MISSING", repr="<MISSING>")
print(MISSING)
print(MISSING.__name__)
print(MISSING.__module__)
MISSING.__module__ = "builtins"
print(MISSING.__module__)

def example(default: int | MISSING = MISSING):
    if default is MISSING:
        default = 0
    return default

print(example())
print(example(1))
print(example(None))