"""Minimal NBT reader/writer (Java Edition).

Used for two things:
  * writing .nbt structure templates for the realm2 datapack;
  * patching level.dat so the new datapack is enabled in an existing world.

Only the tag types that Minecraft actually uses are implemented. Everything is
Big-Endian, strings are unsigned-short length prefixed UTF-8, exactly like the
game expects.
"""
from __future__ import annotations

import gzip
import struct

# tag ids
TAG_END, TAG_BYTE, TAG_SHORT, TAG_INT, TAG_LONG = 0, 1, 2, 3, 4
TAG_FLOAT, TAG_DOUBLE, TAG_BYTE_ARRAY, TAG_STRING = 5, 6, 7, 8
TAG_LIST, TAG_COMPOUND, TAG_INT_ARRAY, TAG_LONG_ARRAY = 9, 10, 11, 12


# --------------------------------------------------------------------------- read
class _Reader:
    __slots__ = ("b", "i")

    def __init__(self, data: bytes):
        self.b = data
        self.i = 0

    def take(self, n: int) -> bytes:
        v = self.b[self.i:self.i + n]
        self.i += n
        return v

    def u1(self) -> int:
        return self.take(1)[0]

    def i2(self) -> int:
        return struct.unpack(">h", self.take(2))[0]

    def u2(self) -> int:
        return struct.unpack(">H", self.take(2))[0]

    def i4(self) -> int:
        return struct.unpack(">i", self.take(4))[0]

    def i8(self) -> int:
        return struct.unpack(">q", self.take(8))[0]

    def f4(self) -> float:
        return struct.unpack(">f", self.take(4))[0]

    def f8(self) -> float:
        return struct.unpack(">d", self.take(8))[0]

    def string(self) -> str:
        # surrogateescape keeps even the odd CESU-8/modified-UTF-8 byte
        # sequences of old level.dat files intact on a round trip
        return self.take(self.u2()).decode("utf-8", "surrogateescape")


def _read_payload(r: _Reader, t: int):
    if t == TAG_BYTE:
        return r.u1()
    if t == TAG_SHORT:
        return r.i2()
    if t == TAG_INT:
        return r.i4()
    if t == TAG_LONG:
        return r.i8()
    if t == TAG_FLOAT:
        return r.f4()
    if t == TAG_DOUBLE:
        return r.f8()
    if t == TAG_BYTE_ARRAY:
        return r.take(r.i4())
    if t == TAG_STRING:
        return r.string()
    if t == TAG_LIST:
        sub = r.u1()
        n = r.i4()
        return [_read_payload(r, sub) for _ in range(n)]
    if t == TAG_COMPOUND:
        out = {}
        while True:
            tt = r.u1()
            if tt == TAG_END:
                return out
            name = r.string()
            out[name] = _read_payload(r, tt)
    if t == TAG_INT_ARRAY:
        return list(struct.unpack(">%di" % (n := r.i4()), r.take(4 * n)))
    if t == TAG_LONG_ARRAY:
        return list(struct.unpack(">%dq" % (n := r.i4()), r.take(8 * n)))
    raise ValueError("unknown tag id %r" % (t,))


def read(data: bytes):
    """Return the root compound of a (possibly gzipped) NBT blob."""
    if data[:2] == b"\x1f\x8b":
        data = gzip.decompress(data)
    r = _Reader(data)
    t = r.u1()
    r.string()  # root name
    return _read_payload(r, t)


def read_file(path: str):
    with open(path, "rb") as fh:
        return read(fh.read())


# --------------------------------------------------------------- typed reader
def _read_typed_payload(r: "_Reader", t: int):
    if t == TAG_BYTE:
        return Byte(struct.unpack(">b", r.take(1))[0])
    if t == TAG_SHORT:
        return Short(r.i2())
    if t == TAG_INT:
        return r.i4()
    if t == TAG_LONG:
        return Long(r.i8())
    if t == TAG_FLOAT:
        return Float(r.f4())
    if t == TAG_DOUBLE:
        return r.f8()
    if t == TAG_BYTE_ARRAY:
        return ByteArray(r.take(r.i4()))
    if t == TAG_STRING:
        return r.string()
    if t == TAG_LIST:
        sub = r.u1()
        n = r.i4()
        return [_read_typed_payload(r, sub) for _ in range(n)]
    if t == TAG_COMPOUND:
        out = {}
        while True:
            tt = r.u1()
            if tt == TAG_END:
                return out
            name = r.string()
            out[name] = _read_typed_payload(r, tt)
    if t == TAG_INT_ARRAY:
        return IntArray(struct.unpack(">%di" % (n := r.i4()), r.take(4 * n)))
    if t == TAG_LONG_ARRAY:
        return LongArray(struct.unpack(">%dq" % (n := r.i4()), r.take(8 * n)))
    raise ValueError(t)


def read_typed(data: bytes):
    """Like read(), but keeps the original tag types so the tree can be
    re-serialised byte for byte (needed when patching level.dat)."""
    if data[:2] == b"\x1f\x8b":
        data = gzip.decompress(data)
    r = _Reader(data)
    t = r.u1()
    r.string()
    return _read_typed_payload(r, t)


def read_typed_file(path: str):
    with open(path, "rb") as fh:
        return read_typed(fh.read())


# -------------------------------------------------------------------------- write
# Python -> tag type mapping. dict/list/tuple special cased, plus explicit
# wrappers for the ambiguous numeric/array cases.
class Byte(int):
    pass


class Short(int):
    pass


class Float(float):
    pass


class Long(int):
    pass


class ByteArray(bytes):
    pass


class IntArray(list):
    pass


class LongArray(list):
    pass


def _type_of(v) -> int:
    if isinstance(v, bool):
        return TAG_BYTE
    if isinstance(v, Byte):
        return TAG_BYTE
    if isinstance(v, Short):
        return TAG_SHORT
    if isinstance(v, Long):
        return TAG_LONG
    if isinstance(v, int):
        return TAG_INT
    if isinstance(v, Float):
        return TAG_FLOAT
    if isinstance(v, float):
        return TAG_DOUBLE
    if isinstance(v, ByteArray):
        return TAG_BYTE_ARRAY
    if isinstance(v, IntArray):
        return TAG_INT_ARRAY
    if isinstance(v, LongArray):
        return TAG_LONG_ARRAY
    if isinstance(v, str):
        return TAG_STRING
    if isinstance(v, (list, tuple)):
        return TAG_LIST
    if isinstance(v, dict):
        return TAG_COMPOUND
    raise TypeError("cannot encode %r" % (type(v),))


def _enc_string(s: str) -> bytes:
    raw = s.encode("utf-8", "surrogateescape")
    return struct.pack(">H", len(raw)) + raw


def _write_payload(out: bytearray, v):
    t = _type_of(v)
    if t == TAG_BYTE:
        out += struct.pack(">b", int(v))
    elif t == TAG_SHORT:
        out += struct.pack(">h", int(v))
    elif t == TAG_INT:
        out += struct.pack(">i", int(v))
    elif t == TAG_LONG:
        out += struct.pack(">q", int(v))
    elif t == TAG_FLOAT:
        out += struct.pack(">f", float(v))
    elif t == TAG_DOUBLE:
        out += struct.pack(">d", float(v))
    elif t == TAG_STRING:
        out += _enc_string(v)
    elif t == TAG_BYTE_ARRAY:
        raw = bytes(v)
        out += struct.pack(">i", len(raw)) + raw
    elif t == TAG_INT_ARRAY:
        out += struct.pack(">i%di" % len(v), len(v), *v)
    elif t == TAG_LONG_ARRAY:
        out += struct.pack(">i%dq" % len(v), len(v), *v)
    elif t == TAG_LIST:
        if v:
            sub = {_type_of(x) for x in v}
            if len(sub) != 1:
                raise TypeError("NBT lists must be homogeneous: %r" % (v,))
            sub_t = sub.pop()
        else:
            sub_t = TAG_END
        out += struct.pack(">bi", sub_t, len(v))
        for item in v:
            _write_payload(out, item)
    elif t == TAG_COMPOUND:
        for k, val in v.items():
            out += struct.pack(">b", _type_of(val))
            out += _enc_string(k)
            _write_payload(out, val)
        out += b"\x00"
    else:  # pragma: no cover
        raise TypeError(t)


def write(root: dict, name: str = "") -> bytes:
    out = bytearray()
    out += struct.pack(">b", TAG_COMPOUND)
    out += _enc_string(name)
    _write_payload(out, root)
    return bytes(out)


def write_file(path: str, root: dict, name: str = "", compress: bool = True):
    raw = write(root, name)
    with open(path, "wb") as fh:
        fh.write(gzip.compress(raw, 9) if compress else raw)
