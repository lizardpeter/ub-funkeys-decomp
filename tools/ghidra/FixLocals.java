// Pre-analysis script: Delphi clears many local variables with a loop of PUSH 0 that Ghidra cannot follow; from there on
// it loses the stack and with it every local variable. Replace the loop, in Ghidra's copy only, by code that moves the
// stack pointer as far:  mov ecx,n / push 0 / push 0 / dec ecx / jnz  ->  sub esp,8n / xor ecx,ecx / nop...
//@category Funkeys
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.mem.MemoryBlock;

public class FixLocals extends GhidraScript {
	@Override
	public void run() throws Exception {
		byte[] code = {(byte) 0xB9, 0, 0, 0, 0, 0x6A, 0, 0x6A, 0, 0x49, 0x75, (byte) 0xF9};
		byte[] mask = {-1, 0, 0, 0, 0, -1, -1, -1, -1, -1, -1, -1};
		int n = 0;
		for (MemoryBlock block : currentProgram.getMemory().getBlocks()) {
			if (!block.isExecute() || !block.isInitialized()) {
				continue;
			}
			Address a = block.getStart();
			while ((a = currentProgram.getMemory().findBytes(a, block.getEnd(), code, mask, true, monitor)) != null) {
				int size = getInt(a.add(1)) * 8;
				byte[] fixed = {(byte) 0x81, (byte) 0xEC, (byte) size, (byte) (size >> 8), (byte) (size >> 16),
					(byte) (size >> 24), 0x31, (byte) 0xC9, (byte) 0x90, (byte) 0x90, (byte) 0x90, (byte) 0x90};
				clearListing(a, a.add(11));
				setBytes(a, fixed);
				disassemble(a);
				a = a.add(12);
				n++;
			}
		}
		println("replaced " + n + " loops that clear local variables");
	}
}
