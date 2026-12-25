"""Run functions of an original 32-bit Delphi program inside an emulator (Unicorn), one call at a time.

The program itself is never started: no entry point, no window. Windows functions it calls are answered here, with files
kept in memory. A Windows function that has no answer stops the test with its name.
"""
import struct
import sys
from pathlib import Path

from unicorn import UC_ARCH_X86, UC_HOOK_CODE, UC_HOOK_MEM_INVALID, UC_MODE_32, Uc, UcError
from unicorn.x86_const import (UC_X86_REG_DS, UC_X86_REG_EAX, UC_X86_REG_ECX, UC_X86_REG_EDX, UC_X86_REG_EIP,
                               UC_X86_REG_ES, UC_X86_REG_ESP, UC_X86_REG_FS, UC_X86_REG_GDTR, UC_X86_REG_SS)

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools"))
from fetch_originals import build_path  # noqa: E402
from model import ROOT  # noqa: E402, F401

STUBS, HEAP, STACK, TIB, GDT, STOP = 0x70000000, 0x20000000, 0x60000000, 0x7F000000, 0x7F010000, 0x7F020000
# Where each program keeps the address of RaiseException; its startup code would fill it in
RAISE = {"UBFunkeys_v5": 0x004CD014}
STACK_SIZE, HEAP_SIZE = 0x200000, 0x4000000


class Raised(Exception):
    """The original raised a Delphi exception."""


class Original:
    def __init__(self, build):
        data = build_path(build).read_bytes()
        self.uc = uc = Uc(UC_ARCH_X86, UC_MODE_32)
        at = struct.unpack_from("<I", data, 0x3C)[0]
        count, opt = struct.unpack_from("<H", data, at + 6)[0], struct.unpack_from("<H", data, at + 20)[0]
        self.base, size = struct.unpack_from("<I", data, at + 52)[0], struct.unpack_from("<I", data, at + 80)[0]
        self.size = (size + 0xFFF) & ~0xFFF
        uc.mem_map(self.base, self.size)
        for i in range(count):
            _, rva, raw, off = struct.unpack_from("<IIII", data, at + 24 + opt + 40 * i + 8)
            uc.mem_write(self.base + rva, data[off:off + raw])
        for start, length in ((STUBS, 0x10000), (HEAP, HEAP_SIZE), (STACK, STACK_SIZE), (TIB, 0x10000), (GDT, 0x1000),
                              (STOP, 0x1000)):
            uc.mem_map(start, length)
        self._segments()
        self.names = {}
        self._imports(struct.unpack_from("<I", data, at + 24 + 96 + 8)[0])
        stub = next(va for va, name in self.names.items() if name == "RaiseException")
        uc.mem_write(RAISE[build], struct.pack("<I", stub))
        self.sizes = {}
        self.files, self.handles, self.error, self.failure = {}, {}, 0, None
        self.top = HEAP + 0x1000
        uc.hook_add(UC_HOOK_CODE, self._stub, begin=STUBS, end=STUBS + 0xFFFF)
        uc.hook_add(UC_HOOK_MEM_INVALID, self._invalid)

    def _segments(self):
        def entry(base, limit, access):
            return struct.pack("<Q", (limit & 0xFFFF) | (base & 0xFFFFFF) << 16 | access << 40 |
                               (limit >> 16 & 15) << 48 | 0xC << 52 | (base >> 24) << 56)
        self.uc.mem_write(GDT, bytes(8) + entry(0, 0xFFFFF, 0x93) + entry(TIB, 0xFFFFF, 0x93))
        self.uc.reg_write(UC_X86_REG_GDTR, (0, GDT, 0xFFF, 0))
        for reg in (UC_X86_REG_DS, UC_X86_REG_ES, UC_X86_REG_SS):
            self.uc.reg_write(reg, 1 << 3)
        self.uc.reg_write(UC_X86_REG_FS, 2 << 3)
        self.uc.mem_write(TIB, struct.pack("<III", 0xFFFFFFFF, STACK + STACK_SIZE, STACK))
        self.uc.mem_write(TIB + 0x2C, struct.pack("<I", TIB + 0x1000))  # thread variables
        self.uc.mem_write(TIB + 0x1000, struct.pack("<I", TIB + 0x2000) * 64)

    def _imports(self, rva):
        p, stub = self.base + rva, STUBS
        while self.u32(p + 12):
            names, slots = self.u32(p) or self.u32(p + 16), self.u32(p + 16)
            i = 0
            while (ref := self.u32(self.base + names + 4 * i)):
                name = f"#{ref & 0xFFFF}" if ref >> 31 else self.text(self.base + ref + 2)
                self.uc.mem_write(self.base + slots + 4 * i, struct.pack("<I", stub))
                self.uc.mem_write(stub, b"\xC3")
                self.names[stub] = name
                stub, i = stub + 4, i + 1
            p += 20

    # memory
    def u32(self, va):
        return struct.unpack("<I", self.uc.mem_read(va, 4))[0]

    def read(self, va, size):
        return bytes(self.uc.mem_read(va, size)) if size else b""

    def text(self, va):
        out = b""
        while (c := self.read(va, 1)) != b"\0":
            out, va = out + c, va + 1
        return out.decode("latin-1")

    def alloc(self, data):
        """Room for bytes or a number of zero bytes; released only by restore()."""
        data = bytes(data)
        va = self.top
        self.top += (len(data) + 0x1F) & ~0xF
        assert self.top < HEAP + HEAP_SIZE, "emulated heap is full"
        self.uc.mem_write(va, data + b"\0\0")
        return va

    def widestring(self, s):
        raw = s.encode("utf-16-le", "surrogatepass")
        return self.alloc(struct.pack("<I", len(raw)) + raw + b"\0\0") + 4 if raw else 0

    def read_widestring(self, va):
        return self.read(va, self.u32(va - 4)).decode("utf-16-le", "surrogatepass") if va else ""

    def snapshot(self):
        """Everything a call can change; give it to restore() to run the next call from the same state."""
        return self.top, self.read(self.base, self.size), self.read(HEAP, self.top - HEAP), self.read(TIB, 0x10000)

    def restore(self, saved):
        self.top, image, heap, tib = saved
        for va, data in ((self.base, image), (HEAP, heap), (TIB, tib)):
            self.uc.mem_write(va, data)
        self.sizes, self.files, self.handles, self.error = {}, {}, {}, 0

    # calls
    def call(self, va, *args):
        """Delphi's register convention: EAX, EDX, ECX, then the stack from left to right."""
        sp = STACK + STACK_SIZE - 0x1000
        for a in args[3:]:
            sp -= 4
            self.uc.mem_write(sp, struct.pack("<I", a & 0xFFFFFFFF))
        sp -= 4
        self.uc.mem_write(sp, struct.pack("<I", STOP))
        self.uc.mem_write(TIB, struct.pack("<I", 0xFFFFFFFF))
        for reg, a in zip((UC_X86_REG_EAX, UC_X86_REG_EDX, UC_X86_REG_ECX), args[:3]):
            self.uc.reg_write(reg, a & 0xFFFFFFFF)
        self.uc.reg_write(UC_X86_REG_ESP, sp)
        self.failure = None
        try:
            self.uc.emu_start(va, STOP)
        except UcError as e:
            raise self.failure or RuntimeError(f"{e} at {self.uc.reg_read(UC_X86_REG_EIP):08X}") from None
        if self.failure:
            raise self.failure
        return self.uc.reg_read(UC_X86_REG_EAX)

    def _invalid(self, uc, access, va, size, value, _):
        self.failure = self.failure or RuntimeError(
            f"bad memory access to {va:08X} at {uc.reg_read(UC_X86_REG_EIP):08X}")
        return False

    # Windows
    def _stub(self, uc, address, size, _):
        name = self.names.get(address)
        handler = getattr(self, "w_" + name, None) if name else None
        if handler is None:
            self.failure = RuntimeError(f"no answer for Windows function {name}")
            uc.emu_stop()
            return
        sp = uc.reg_read(UC_X86_REG_ESP)
        n = handler.__code__.co_argcount - 1
        back, *args = struct.unpack(f"<{n + 1}I", uc.mem_read(sp, 4 * n + 4))
        try:
            result = handler(*args)
        except Raised as e:
            self.failure = e
            uc.emu_stop()
            return
        uc.reg_write(UC_X86_REG_EAX, (result or 0) & 0xFFFFFFFF)
        uc.reg_write(UC_X86_REG_ESP, sp + 4 + 4 * n - 4)  # the stub's own RET pops the last 4
        uc.mem_write(sp + 4 * n, struct.pack("<I", back))

    def w_RaiseException(self, code, flags, count, args):
        raise Raised(f"{code:08X}")

    def w_LocalAlloc(self, flags, size):
        return self.alloc(bytes(size))

    def w_VirtualAlloc(self, va, size, kind, protect):
        if va:
            return va
        self.top = (self.top + 0xFFFF) & ~0xFFFF
        return self.alloc(bytes(size))

    def w_VirtualFree(self, va, size, kind):
        return 1

    def w_LocalFree(self, va):
        return 0

    def w_GlobalAlloc(self, flags, size):  # a handle here is the address itself
        self.sizes[va := self.alloc(bytes(size))] = size
        return va

    def w_GlobalReAlloc(self, handle, size, flags):
        va = self.w_GlobalAlloc(flags, size)
        self.uc.mem_write(va, self.read(handle, min(size, self.sizes[handle])))
        return va

    def w_GlobalLock(self, handle):
        return handle

    w_GlobalHandle = w_GlobalLock

    def w_GlobalUnlock(self, handle):
        return 0

    w_GlobalFree = w_GlobalUnlock

    def w_InitializeCriticalSection(self, va):
        return 0

    w_EnterCriticalSection = w_LeaveCriticalSection = w_InitializeCriticalSection

    def w_GetLastError(self):
        return self.error

    def w_SetLastError(self, code):
        self.error = code

    def w_TlsGetValue(self, index):
        return TIB + 0x2000

    def w_SysAllocStringLen(self, source, chars):
        raw = self.read(source, 2 * chars) if source else bytes(2 * chars)
        return self.alloc(struct.pack("<I", 2 * chars) + raw + b"\0\0") + 4

    def w_SysReAllocStringLen(self, slot, source, chars):
        self.uc.mem_write(slot, struct.pack("<I", self.w_SysAllocStringLen(source, chars)))
        return 1

    def w_SysFreeString(self, va):
        return 0

    def w_MultiByteToWideChar(self, page, flags, source, size, target, room):
        raw = self.read(source, size) if size != 0xFFFFFFFF else self.text(source).encode("latin-1") + b"\0"
        out = raw.decode("cp1252", "replace").encode("utf-16-le")
        if room:
            self.uc.mem_write(target, out[:2 * room])
        return len(out) // 2

    def w_WideCharToMultiByte(self, page, flags, source, chars, target, room, default, used):
        if chars == 0xFFFFFFFF:
            chars = 1
            while self.read(source + 2 * chars - 2, 2) != b"\0\0":
                chars += 1
        out = self.read(source, 2 * chars).decode("utf-16-le", "replace").encode("cp1252", "replace")
        if room:
            self.uc.mem_write(target, out[:room])
        return len(out)

    def _open(self, name, new):
        if new:
            self.files[name] = bytearray()
        if name not in self.files:
            self.error = 2
            return 0xFFFFFFFF
        handle = 0x100 + 4 * len(self.handles)
        self.handles[handle] = [name, 0]
        return handle

    def w_CreateFileA(self, name, access, share, security, how, flags, template):
        return self._open(self.text(name), how == 2)

    def w_CloseHandle(self, handle):
        return 1

    def w_ReadFile(self, handle, target, size, done, overlapped):
        name, at = self.handles[handle]
        data = bytes(self.files[name][at:at + size])
        self.uc.mem_write(target, data)
        self.uc.mem_write(done, struct.pack("<I", len(data)))
        self.handles[handle][1] += len(data)
        return 1

    def w_WriteFile(self, handle, source, size, done, overlapped):
        name, at = self.handles[handle]
        self.files[name][at:at + size] = self.read(source, size)
        self.uc.mem_write(done, struct.pack("<I", size))
        self.handles[handle][1] += size
        return 1

    def w_SetFilePointer(self, handle, low, high, origin):
        name, at = self.handles[handle]
        low -= (low >> 31) << 32
        self.handles[handle][1] = at = (0, at, len(self.files[name]))[origin] + low
        if high:
            self.uc.mem_write(high, bytes(4))
        return at

    def w_FindFirstFileA(self, name, data):
        if self.text(name) not in self.files:
            self.error = 2
            return 0xFFFFFFFF
        self.uc.mem_write(data, struct.pack("<I", 0x20) + bytes(40))
        return 0x90

    def w_FindClose(self, handle):
        return 1

    def w_FileTimeToLocalFileTime(self, source, target):
        self.uc.mem_write(target, self.read(source, 8))
        return 1

    def w_FileTimeToDosDateTime(self, source, date, time):
        self.uc.mem_write(date, b"\x21\x3A")
        self.uc.mem_write(time, b"\0\0")
        return 1
