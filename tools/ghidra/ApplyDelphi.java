// Pre-analysis script: create and name the functions listed by tools/delphi/extract.py. Many are reached only through
// class tables, so auto-analysis alone does not find them.
// Args: <analysis/<build>/delphi>
//@category Funkeys
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

import ghidra.app.script.GhidraScript;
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
		println("named " + functions + " functions, " + failed + " failed");
	}
}
