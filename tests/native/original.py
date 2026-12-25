"""Run functions of an original 32-bit Delphi program inside an emulator (Unicorn), one call at a time.

The program itself is never started: no entry point, no window. Windows functions it calls are answered here, with files
kept in memory. A Windows function that has no answer stops the test with its name.
"""
import re
import struct
import sys
from pathlib import Path

from unicorn import UC_ARCH_X86, UC_HOOK_CODE, UC_HOOK_MEM_INVALID, UC_MODE_32, Uc, UcError
from unicorn.x86_const import (UC_X86_REG_DS, UC_X86_REG_EAX, UC_X86_REG_EBP, UC_X86_REG_EBX, UC_X86_REG_ECX, UC_X86_REG_EDI,
                               UC_X86_REG_EDX, UC_X86_REG_EIP, UC_X86_REG_ES, UC_X86_REG_ESI, UC_X86_REG_ESP, UC_X86_REG_FPCW,
                               UC_X86_REG_FS, UC_X86_REG_GDTR, UC_X86_REG_SS)

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools"))
from fetch_originals import build_path  # noqa: E402
from model import ROOT  # noqa: E402, F401

STUBS, HEAP, STACK, TIB, GDT, STOP = 0x70000000, 0x20000000, 0x60000000, 0x7F000000, 0x7F010000, 0x7F020000
# Where each program keeps the addresses of these; its startup code would fill them in
FILLED_IN = {"UBFunkeys_v5": {"RaiseException": 0x004CD014, "RtlUnwind": 0x004CD018}}
TLS_INDEX = {"UBFunkeys_v5": 0x004C80C4}  # the same for the number of its block of thread variables
STACK_SIZE, HEAP_SIZE = 0x200000, 0x4000000


UNWINDING = 2
SAVED = (UC_X86_REG_EBX, UC_X86_REG_ESI, UC_X86_REG_EDI, UC_X86_REG_EBP)


class Raised(Exception):
    """The original raised a Delphi exception that none of its handlers took."""


class DelphiError(Exception):
    """Raised by a stand-in: becomes a Delphi exception inside the original."""


def path(name):
    """The full name of a file. Windows takes slashes for backslashes, several for one, and a folder with or without one
    at the end. The current folder is C:\\Game."""
    name = re.sub(r"[\\/]+", r"\\", name).rstrip("\\")
    if name[1:2] != ":":
        name = "C:\\Game\\" + name
    return re.sub(r"\\[^\\]+\\\.\.(?=\\)", "", name)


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
        for wanted, slot in FILLED_IN.get(build, {}).items():
            uc.mem_write(slot, struct.pack("<I", next(va for va, name in self.names.items() if name == wanted)))
        if build in TLS_INDEX:
            uc.mem_write(TLS_INDEX[build], bytes(4))
        uc.reg_write(UC_X86_REG_FPCW, 0x1332)  # Delphi's setting for floating point: 64-bit mantissa
        self.sizes = {}
        self.files, self.folders, self.handles, self.searches, self.error, self.failure = {}, set(), {}, {}, 0, None
        self.hooks, self.frames, self.next_stub, self.interrupt = {}, [], STUBS + 0x8000, None
        self.windows = {}  # a test's own answers for Windows functions, by name
        self.handler_done = self.stub(self._handler_done, 0)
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
        self.sizes, self.files, self.folders, self.handles, self.searches = {}, {}, set(), {}, {}
        self.error, self.frames, self.interrupt = 0, [], None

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
        while va != STOP:
            self.failure, self.nil = None, False
            try:
                self.uc.emu_start(va, STOP)
            except UcError as e:
                if not self.nil:
                    raise self.failure or RuntimeError(f"{e} at {self.uc.reg_read(UC_X86_REG_EIP):08X}") from None
                # Windows tells the program, and Delphi makes an exception of it
                self._throw("Access violation")
                sp = self.uc.reg_read(UC_X86_REG_ESP)
                va = self.u32(sp)
                self.uc.reg_write(UC_X86_REG_ESP, sp + 4)
                continue
            if self.failure:
                raise self.failure
            va = STOP
        return self.uc.reg_read(UC_X86_REG_EAX)

    def _invalid(self, uc, access, va, size, value, _):
        if (va < 0x1000 or va >= 0xFFFFF000) and uc.reg_read(UC_X86_REG_EIP) > 0x1000:
            self.nil = True
            return False
        self.failure = self.failure or RuntimeError(
            f"bad memory access to {va:08X} at {uc.reg_read(UC_X86_REG_EIP):08X}")
        return False

    # stand-ins: Python functions called by the original
    def stub(self, function, stack=0):
        """An address that calls function(eax, edx, ecx, *stack arguments from left to right)."""
        va = self.next_stub
        self.next_stub += 4
        self.uc.mem_write(va, b"\xC3")
        self.hooks[va] = function, stack
        return va

    def replace(self, va, function, stack=0):
        """Let a function of the original call Python instead."""
        self.uc.mem_write(va, b"\xC3")
        self.hooks[va] = function, stack
        self.uc.hook_add(UC_HOOK_CODE, self._stub, begin=va, end=va)

    def _hook(self, uc, address):
        function, n = self.hooks[address]
        sp = uc.reg_read(UC_X86_REG_ESP)
        back, *args = struct.unpack(f"<{n + 1}I", uc.mem_read(sp, 4 * n + 4))
        regs = [uc.reg_read(x) for x in (UC_X86_REG_EAX, UC_X86_REG_EDX, UC_X86_REG_ECX)]
        try:
            result = function(*regs, *reversed(args))
        except DelphiError as e:
            self._throw(str(e))
            return
        if result is NotImplemented:  # the function has set the registers itself
            return
        uc.reg_write(UC_X86_REG_EAX, (result or 0) & 0xFFFFFFFF)
        uc.reg_write(UC_X86_REG_ESP, sp + 4 * n)
        uc.mem_write(sp + 4 * n, struct.pack("<I", self._by_way_of(back)))

    def jump(self, sp, target, *stack):
        """Continue at target when the current stub returns, with these values on the stack."""
        sp -= 4 * len(stack) + 4
        self.uc.mem_write(sp, struct.pack(f"<{len(stack) + 1}I", target, *stack))
        self.uc.reg_write(UC_X86_REG_ESP, sp)

    def ansistring(self, s):
        raw = s.encode("cp1252", "replace")
        return self.alloc(struct.pack("<iI", -1, len(raw)) + raw) + 8 if raw else 0

    def read_ansistring(self, va):
        return self.read(va, self.u32(va - 4)).decode("cp1252", "replace") if va else ""

    # exceptions, as Windows hands them to a 32-bit program
    def _throw(self, message):
        """Create an Exception with this message and raise it, by the original's own code."""
        create, throw, cls = 0x0040E304, 0x004041B4, 0x004081EC
        raw = b"\xB2\x01\xB8" + struct.pack("<I", cls) + b"\xB9" + struct.pack("<I", self.ansistring(message))
        code = self.alloc(bytes(32))
        for target in (create, throw):
            raw += b"\xE8" + struct.pack("<i", target - (code + len(raw) + 5))
        self.uc.mem_write(code, raw)
        self.jump(self.uc.reg_read(UC_X86_REG_ESP), code)

    def _frame(self):
        return self.u32(TIB)

    def _run_handler(self):
        """Call the handler of the exception frame at the top of self.frames."""
        f = self.frames[-1]
        self.jump(f["sp"], self.u32(f["at"] + 4), self.handler_done, f["record"], f["at"], f["context"], 0)

    def _handler_done(self, eax, edx, ecx):
        # A handler that takes an exception never returns; what it left behind lies above the frame that does
        while self.frames[-1]["sp"] - 16 != self.uc.reg_read(UC_X86_REG_ESP):
            self.frames.pop()
        f = self.frames[-1]
        if not f["unwind"] and eax != 1:
            raise Raised("a handler asked to continue the program")
        if f["unwind"]:
            self.uc.mem_write(TIB, struct.pack("<I", self.u32(f["at"])))
        f["at"] = self.u32(f["at"])
        self._next_frame()
        return NotImplemented

    def _next_frame(self):
        f = self.frames[-1]
        if f["unwind"] and f["at"] == f["target"]:
            self.frames.pop()
            self.uc.mem_write(TIB, struct.pack("<I", f["target"]))
            for reg, value in zip(SAVED, f["saved"]):
                self.uc.reg_write(reg, value)
            self.jump(f["sp"] + 0x400 + 20, f["back"])
        elif f["at"] == 0xFFFFFFFF:
            raise Raised("not handled")
        else:
            self._run_handler()

    def _raise(self, sp, code, flags, count, args):
        record = self.alloc(struct.pack("<5I", code, flags, 0, 0, count) + self.read(args, 4 * count))
        self.frames.append({"unwind": False, "at": self._frame(), "record": record, "context": self.alloc(bytes(0x2CC)),
                            "sp": sp - 0x400})
        self._next_frame()

    def _unwind(self, sp, back, target, ip, record, value):
        record = record or self.alloc(struct.pack("<5I", 0xC0000027, 0, 0, 0, 0))
        self.uc.mem_write(record + 4, struct.pack("<I", self.u32(record + 4) | UNWINDING))
        self.frames.append({"unwind": True, "at": self._frame(), "target": target, "record": record, "sp": sp - 0x400,
                            "context": self.alloc(bytes(0x2CC)), "back": back,
                            "saved": [self.uc.reg_read(r) for r in SAVED]})
        self._next_frame()

    # Windows
    def _stub(self, uc, address, size, _):
        try:
            if address in self.hooks:
                self._hook(uc, address)
                return
            name = self.names.get(address)
            sp = uc.reg_read(UC_X86_REG_ESP)
            if name == "RaiseException":
                self._raise(sp, *struct.unpack("<4I", uc.mem_read(sp + 4, 16)))
                return
            if name == "RtlUnwind":
                self._unwind(sp, *struct.unpack("<5I", uc.mem_read(sp, 20)))
                return
        except Exception as e:  # leaves the emulator before it is reported
            self.failure = e
            uc.emu_stop()
            return
        handler = self.windows.get(name) or getattr(self, "w_" + name, None) if name else None
        if handler is None:
            self.failure = RuntimeError(f"no answer for Windows function {name}")
            uc.emu_stop()
            return
        sp = uc.reg_read(UC_X86_REG_ESP)
        n = handler.__code__.co_argcount - (handler.__name__[:2] == "w_")
        back, *args = struct.unpack(f"<{n + 1}I", uc.mem_read(sp, 4 * n + 4))
        try:
            result = handler(*args)
        except Raised as e:
            self.failure = e
            uc.emu_stop()
            return
        uc.reg_write(UC_X86_REG_EAX, (result or 0) & 0xFFFFFFFF)
        uc.reg_write(UC_X86_REG_ESP, sp + 4 + 4 * n - 4)  # the stub's own RET pops the last 4
        uc.mem_write(sp + 4 * n, struct.pack("<I", self._by_way_of(back)))

    def _by_way_of(self, back):
        """Where to go on after a stand-in: first to self.interrupt (code, EAX, EDX and maybe another stand-in), if a test
        has set that."""
        if not self.interrupt:
            return back
        (code, eax, edx, *then), self.interrupt = self.interrupt, None
        back = then[0] if then else back
        return self.alloc(b"\x68" + struct.pack("<I", back) + b"\x60\xB8" + struct.pack("<I", eax) + b"\xBA" +
                          struct.pack("<I", edx) + b"\xB9" + struct.pack("<I", code) + b"\xFF\xD1\x61\xC3")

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

    def w_VariantInit(self, va):
        self.uc.mem_write(va, bytes(16))
        return 0

    w_VariantClear = w_VariantInit

    def w_VariantCopy(self, target, source):
        self.uc.mem_write(target, self.read(source, 16))
        if self.u32(source) & 0xFFFF == 8:
            text = self.read_widestring(self.u32(source + 8))
            self.uc.mem_write(target + 8, struct.pack("<I", self.widestring(text)))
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
        name = path(name)
        if new and "\\" in name and name.rpartition("\\")[0] not in self.folders or name in self.folders:
            self.error = 3
            return 0xFFFFFFFF
        if new:
            self.files[name] = bytearray()
        if name not in self.files or "locked" in name:
            self.error = 2 if name not in self.files else 32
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
        folder, _, last = path(self.text(name)).rpartition("\\")
        if "*" in last:
            inside = [n[len(folder) + 1:] for n in (*self.files, *self.folders) if n.startswith(folder + "\\")]
            names = [".", "..", *sorted((n for n in inside if "\\" not in n), key=str.upper)]
        else:
            names = [last] * (f"{folder}\\{last}" in self.files or f"{folder}\\{last}" in self.folders)
        handle = 0x9000 + 4 * len(self.searches)
        self.searches[handle] = folder, names
        if self.w_FindNextFileA(handle, data):
            return handle
        self.error = 2
        return 0xFFFFFFFF

    def w_FindNextFileA(self, handle, data):
        folder, names = self.searches[handle]
        if not names:
            self.error = 18
            return 0
        name = names.pop(0)
        file = self.files.get(f"{folder}\\{name}")
        self.uc.mem_write(data, struct.pack("<I24xII8x", 0x10 if file is None else 0x20, 0, len(file or b"")) +
                          name.encode("cp1252", "replace") + b"\0")
        return 1

    def w_FindClose(self, handle):
        return 1

    def w_FileTimeToLocalFileTime(self, source, target):
        self.uc.mem_write(target, self.read(source, 8))
        return 1

    def w_FileTimeToDosDateTime(self, source, date, time):
        self.uc.mem_write(date, b"\x21\x3A")
        self.uc.mem_write(time, b"\0\0")
        return 1

    def w_GetFileAttributesA(self, name):
        name = path(self.text(name))
        return 0x20 if name in self.files else 0x10 if name in self.folders else 0xFFFFFFFF

    def w_SetFileAttributesA(self, name, attributes):
        return path(self.text(name)) in self.files

    def w_CreateDirectoryA(self, name, security):
        name = path(self.text(name))
        if name in self.folders or name in self.files or name.rpartition("\\")[0] not in self.folders:
            return 0
        self.folders.add(name)
        return 1

    def w_DeleteFileA(self, name):
        return self.files.pop(path(self.text(name)), None) is not None

    def w_RemoveDirectoryA(self, name):
        name = path(self.text(name))
        if name not in self.folders or any(n.startswith(name + "\\") for n in (*self.files, *self.folders)):
            return 0
        self.folders.remove(name)
        return 1

    def w_MoveFileA(self, old, new):
        old, new = path(self.text(old)), path(self.text(new))
        if new in self.files or new in self.folders or new.rpartition("\\")[0] not in self.folders:
            return 0
        if old in self.files:
            self.files[new] = self.files.pop(old)
            return 1
        return 0

    def w_CopyFileA(self, old, new, keep):
        old, new = path(self.text(old)), path(self.text(new))
        if old not in self.files or new in self.folders or keep and new in self.files or new.rpartition("\\")[0] not in self.folders:
            return 0
        self.files[new] = bytearray(self.files[old])
        return 1

    def w_MessageBoxA(self, window, text, title, kind):
        raise RuntimeError(f"message box: {self.text(text)}")

    def w_GetFullPathNameA(self, name, size, target, last):
        raw = path(self.text(name)).encode("cp1252", "replace")
        self.uc.mem_write(target, raw + b"\0")
        if last:
            self.uc.mem_write(last, struct.pack("<I", target + raw.rfind(b"\\") + 1))
        return len(raw)

    def w_FormatMessageA(self, flags, source, message, language, target, size, args):
        return 0

    def w_GetKeyboardType(self, kind):
        return 0

    def w_Sleep(self, ms):
        return 0

    def w_LoadStringA(self, module, number, target, size):
        self.uc.mem_write(target, b"\0")
        return 0

    def w_CompareStringA(self, locale, flags, a, m, b, n):
        a, b = (self.read(p, k).decode("cp1252", "replace").lower() for p, k in ((a, m), (b, n)))
        return 2 + (a > b) - (a < b)

    def w_CreateFileW(self, name, access, share, security, how, flags, template):
        raw = b""
        while (c := self.read(name + len(raw), 2)) != b"\0\0":
            raw += c
        return self._open(raw.decode("utf-16-le"), how == 2)

    def w_CharNextA(self, va):
        return va + (self.read(va, 1) != b"\0")

    def w_GetModuleHandleA(self, name):
        return 0x500

    def w_GetProcAddress(self, module, name):
        """The address of an answer below or in self.windows; 0 for others, and Delphi then takes its own function."""
        name = self.text(name)
        if name not in self.windows and not hasattr(self, "w_" + name):
            return 0
        va = self.next_stub
        self.next_stub += 4
        self.uc.mem_write(va, b"\xC3")
        self.names[va] = name
        return va

    def w_StringFromCLSID(self, guid, target):
        a, b, c, *rest = struct.unpack("<IHH8B", self.read(guid, 16))
        text = f"{{{a:08X}-{b:04X}-{c:04X}-{bytes(rest[:2]).hex()}-{bytes(rest[2:]).hex()}}}".upper()
        self.uc.mem_write(target, struct.pack("<I", self.alloc(text.encode("utf-16-le") + b"\0\0")))
        return 0

    def w_CoTaskMemFree(self, va):
        return 0

    def w_VarI4FromStr(self, text, locale, flags, target):
        try:
            self.uc.mem_write(target, struct.pack("<i", int(self.read_widestring(text))))
        except (ValueError, struct.error):
            return 0x80020005  # DISP_E_TYPEMISMATCH
        return 0

    def w_GetPrivateProfileStringA(self, section, key, default, target, size, name):
        value, here = self.text(default), False
        for line in bytes(self.files.get(path(self.text(name)), b"")).decode("cp1252").splitlines():
            if line.startswith("["):
                here = line[1:].partition("]")[0].lower() == self.text(section).lower()
            elif here and line.partition("=")[0].strip().lower() == self.text(key).lower():
                value = line.partition("=")[2].strip()
                break
        raw = value.encode("cp1252")[:size - 1]
        self.uc.mem_write(target, raw + b"\0")
        return len(raw)
