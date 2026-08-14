from _collections_abc import (
    Callable,
    Iterable,
    Iterator,
    Mapping,
    dict_items,
    dict_keys,
    dict_values,
)
from _io import (
    BufferedRandom,
    BufferedReader,
    BufferedWriter,
    FileIO,
    TextIOWrapper,
)
from _typeshed import (
    FileDescriptorOrPath,
    OpenBinaryMode,
    OpenBinaryModeReading,
    OpenBinaryModeUpdating,
    OpenBinaryModeWriting,
    OpenTextMode,
    SupportsKeysAndGetItem,
)
from types import GenericAlias
from typing import Any, BinaryIO, IO, Self, final, overload

class frozendict[KT, VT](Mapping[KT, VT]):
    """
    dict() -> new empty dictionary
    dict(mapping) -> new dictionary initialized from a mapping object's
        (key, value) pairs
    dict(iterable) -> new dictionary initialized as if via:
        d = {}
        for k, v in iterable:
            d[k] = v
    dict(**kwargs) -> new dictionary initialized with the name=value pairs
        in the keyword argument list.  For example:  dict(one=1, two=2)
    """
    @overload
    def __new__(cls, /) -> frozendict[Any, Any]: ...
    @overload
    def __new__(cls: type[frozendict[str, VT]], /, **kwargs: VT) -> frozendict[str, VT]: ...
    @overload
    def __new__(cls, map: SupportsKeysAndGetItem[KT, VT], /) -> frozendict[KT, VT]: ...
    @overload
    def __new__(
        cls: type[frozendict[str, VT]], map: SupportsKeysAndGetItem[str, VT], /, **kwargs: VT
    ) -> frozendict[str, VT]: ...
    @overload
    def __new__(cls, iterable: Iterable[tuple[KT, VT]], /) -> frozendict[KT, VT]: ...
    @overload
    def __new__(
        cls: type[frozendict[str, VT]], iterable: Iterable[tuple[str, VT]], /, **kwargs: VT
    ) -> frozendict[str, VT]: ...
    def copy(self) -> frozendict[KT, VT]: ...
    @overload
    @classmethod
    def fromkeys[T](cls, iterable: Iterable[T], value: None = None, /) -> frozendict[T, Any | None]: ...
    @overload
    @classmethod
    def fromkeys[T, S](cls, iterable: Iterable[T], value: S, /) -> frozendict[T, S]: ...
    @overload
    def get(self, key: KT, default: None = None, /) -> VT | None: ...
    @overload
    def get(self, key: KT, default: VT, /) -> VT: ...
    @overload
    def get[T](self, key: KT, default: T, /) -> VT | T: ...
    def keys(self) -> dict_keys[KT, VT]: ...
    def values(self) -> dict_values[KT, VT]: ...
    def items(self) -> dict_items[KT, VT]: ...
    def __len__(self) -> int: ...
    def __getitem__(self, key: KT, /) -> VT: ...
    def __reversed__(self) -> Iterator[KT]: ...
    def __iter__(self) -> Iterator[KT]: ...
    def __hash__(self) -> int: ...
    def __class_getitem__(cls, item: Any, /) -> GenericAlias: ...
    def __or__[T1, T2](self, value: dict[T1, T2] | frozendict[T1, T2], /) -> frozendict[KT | T1, VT | T2]: ...
    @overload
    def __ror__[T1, T2](self, value: dict[T1, T2], /) -> dict[KT | T1, VT | T2]: ...
    @overload
    def __ror__[T1, T2](self, value: frozendict[T1, T2], /) -> frozendict[KT | T1, VT | T2]: ...

type _Opener = Callable[[str, int], int]

@overload
def open(
    file: FileDescriptorOrPath,
    mode: OpenTextMode = "r",
    buffering: int = -1,
    encoding: str | None = None,
    errors: str | None = None,
    newline: str | None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> TextIOWrapper: ...
@overload
def open(
    file: FileDescriptorOrPath,
    mode: OpenBinaryMode,
    buffering: Literal[0],
    encoding: None = None,
    errors: None = None,
    newline: None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> FileIO: ...
@overload
def open(
    file: FileDescriptorOrPath,
    mode: OpenBinaryModeUpdating,
    buffering: Literal[-1, 1] = -1,
    encoding: None = None,
    errors: None = None,
    newline: None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> BufferedRandom: ...
@overload
def open(
    file: FileDescriptorOrPath,
    mode: OpenBinaryModeWriting,
    buffering: Literal[-1, 1] = -1,
    encoding: None = None,
    errors: None = None,
    newline: None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> BufferedWriter: ...
@overload
def open(
    file: FileDescriptorOrPath,
    mode: OpenBinaryModeReading,
    buffering: Literal[-1, 1] = -1,
    encoding: None = None,
    errors: None = None,
    newline: None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> BufferedReader: ...
@overload
def open(
    file: FileDescriptorOrPath,
    mode: OpenBinaryMode,
    buffering: int = -1,
    encoding: None = None,
    errors: None = None,
    newline: None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> BinaryIO: ...
@overload
def open(
    file: FileDescriptorOrPath,
    mode: str,
    buffering: int = -1,
    encoding: str | None = None,
    errors: str | None = None,
    newline: str | None = None,
    closefd: bool = True,
    opener: _Opener | None = None,
) -> IO[Any]: ...

@final
class sentinel:
    """
    sentinel(name, /, *, repr=None)

    Create a unique sentinel object with the given name.
    """
    __name__: str
    __module__: str
    def __new__(cls, name: str, /, *, repr: str | None = None) -> Self: ...
    def __copy__(self, /) -> Self: ...
    def __deepcopy__(self, memo: Any, /) -> Self: ...
    def __or__(self, other: Any, /) -> Any: ...
    def __ror__(self, other: Any, /) -> Any: ...