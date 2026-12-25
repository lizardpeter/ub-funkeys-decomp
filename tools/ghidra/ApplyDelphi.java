// Pre-analysis script: create and name the functions listed by tools/delphi/extract.py. Many are reached only through
// class tables, so auto-analysis alone does not find them.
// Then apply records/names.tsv: names and prototypes we worked out ourselves, mostly of Delphi's own library.
// Args: <analysis/<build>/delphi> <records/names.tsv> <build>
//@category Funkeys
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

import ghidra.app.cmd.function.ApplyFunctionSignatureCmd;
import ghidra.app.script.GhidraScript;
import ghidra.app.util.parser.FunctionSignatureParser;
import ghidra.program.model.data.FunctionDefinitionDataType;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;

public class ApplyDelphi extends GhidraScript {
	@Override
	public void run() throws Exception {
		Path dir = Path.of(getScriptArgs()[0]);
		int functions = 0, failed = 0;
		List<String> rows = Files.readAllLines(dir.resolve("functions.tsv"));
		for (String row : rows.subList(1, rows.size())) {
			String[] c = row.split("\t", -1);
			Address a = toAddr(Long.parseLong(c[0], 16));
			disassemble(a);
			Function f = getFunctionAt(a);
			if (f == null) {
				f = createFunction(a, null);
			}
			if (f == null) {
				failed++;
				println("no function at " + c[0] + " " + c[1]);
				continue;
			}
			f.setName(c[1], SourceType.IMPORTED);
			functions++;
		}
		rows = Files.readAllLines(dir.resolve("classes.tsv"));
		for (String row : rows.subList(1, rows.size())) {
			String[] c = row.split("\t", -1);
			createLabel(toAddr(Long.parseLong(c[0], 16)), "VMT_" + c[1], true, SourceType.IMPORTED);
		}
		FunctionSignatureParser parser = new FunctionSignatureParser(currentProgram.getDataTypeManager(), null);
		int typed = 0;
		rows = Files.readAllLines(Path.of(getScriptArgs()[1]));
		for (String row : rows.subList(1, rows.size())) {
			String[] c = row.split("\t", -1);
			if (!c[0].equals(getScriptArgs()[2])) {
				continue;
			}
			Address a = toAddr(Long.parseLong(c[1], 16));
			disassemble(a);
			if (getFunctionAt(a) == null) {
				createFunction(a, null);
			}
			Function f = getFunctionAt(a);
			if (f == null) {
				throw new IllegalStateException("records/names.tsv: no function starts at " + c[1] + " (" + c[2] + ")");
			}
			f.setName(c[2], SourceType.USER_DEFINED);
			if (!c[3].isEmpty()) {
				int at = c[3].indexOf('(');
				FunctionDefinitionDataType d = (FunctionDefinitionDataType) parser.parse(null,
					c[3].substring(0, at) + " " + c[2] + c[3].substring(at));
				d.setCallingConvention(f.getProgram().getCompilerSpec().getDefaultCallingConvention().getName());
				if (!new ApplyFunctionSignatureCmd(a, d, SourceType.USER_DEFINED).applyTo(currentProgram, monitor)) {
					throw new IllegalStateException("prototype of " + c[2]);
				}
				typed++;
			}
		}
		println(typed + " prototypes from records/names.tsv");
		println("named " + functions + " functions, " + failed + " failed");
	}
}
