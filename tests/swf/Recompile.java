// Compile ActionScript 2 sources and compare the byte code with the original movie, script by script.
//
//   java -cp <ffdec>/lib/ffdec_lib.jar:<ffdec>/lib/* tests/swf/Recompile.java <game folder> <list> <results>
//
// <list>: lines of movie TAB script TAB source file. Results: movie TAB script TAB one of
//   bytes     every byte of the script is the same
//   differs   something is not (followed by the first difference)
//   error     does not compile (followed by the message)
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.action.Action;
import com.jpexs.decompiler.flash.action.parser.script.ActionScript2Parser;
import com.jpexs.decompiler.flash.tags.base.ASMSource;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.logging.*;

public class Recompile {
	/** One instruction. Targets are instruction numbers; push items keep their text apart from the constant pool. */
	static class Ins {
		int op;
		List<Object> push;         // String, or byte[] with the type byte first
		List<String> pool;
		byte[] head = new byte[0]; // payload before the targets
		byte[] tail = new byte[0];
		int[] targets = {};
	}

	/** ActionScript 1/2 byte code, read and written without FFDec, which caches what it parsed. */
	static class Code {
		static final java.nio.charset.Charset RAW = java.nio.charset.StandardCharsets.ISO_8859_1;

		static List<Ins> read(byte[] b) {
			List<Integer> at = new ArrayList<>();
			for (int p = 0; p < b.length;) {
				at.add(p);
				p += (b[p] & 0x80) == 0 ? 1 : 3 + u16(b, p + 1);
			}
			at.add(b.length);
			List<Ins> out = new ArrayList<>();
			List<String> pool = List.of();
			for (int i = 0; i < at.size() - 1; i++) {
				Ins ins = new Ins();
				ins.op = b[at.get(i)] & 255;
				int from = Math.min(at.get(i) + 3, at.get(i + 1)), end = at.get(i + 1);
				byte[] d = ins.op < 0x80 ? new byte[0] : Arrays.copyOfRange(b, from, end);
				int ends = 0;
				switch (ins.op) {
					case 0x88 -> {
						ins.pool = new ArrayList<>();
						for (int n = u16(d, 0), p = 2; n > 0; n--) {
							String t = text(d, p);
							ins.pool.add(t);
							p += t.length() + 1;
						}
						pool = ins.pool;
					}
					case 0x96 -> {
						ins.push = new ArrayList<>();
						for (int p = 0; p < d.length;) {
							int type = d[p];
							if (type == 0) {
								String t = text(d, p + 1);
								ins.push.add(t);
								p += t.length() + 2;
							} else if (type == 8 || type == 9) {
								ins.push.add(pool.get(type == 8 ? d[p + 1] & 255 : u16(d, p + 1)));
								p += type - 6;
							} else {
								int n = new int[] {0, 5, 1, 1, 2, 2, 9, 5}[type];
								ins.push.add(Arrays.copyOfRange(d, p, p + n));
								p += n;
							}
						}
					}
					case 0x99, 0x9D -> ins.targets = new int[] {end + (short) u16(d, 0)};
					case 0x94, 0x9B, 0x8E -> {
						ins.head = Arrays.copyOf(d, d.length - 2);
						ins.targets = new int[] {end + u16(d, d.length - 2)};
					}
					case 0x8F -> {
						int t = end + u16(d, 1), c = t + u16(d, 3), f = c + u16(d, 5);
						ins.head = Arrays.copyOf(d, 1);
						ins.targets = new int[] {t, c, f};
						ins.tail = Arrays.copyOfRange(d, 7, d.length);
					}
					default -> ins.head = d;
				}
				for (int k = 0; k < ins.targets.length; k++) {
					int n = Collections.binarySearch(at, ins.targets[k]);
					if (n < 0) {
						throw new IllegalStateException("jump into an instruction");
					}
					ins.targets[k] = n;
				}
				out.add(ins);
			}
			return out;
		}

		static byte[] write(List<Ins> code) {
			List<byte[]> parts = new ArrayList<>();
			int[] at = new int[code.size() + 1];
			List<String> pool = List.of();
			for (int i = 0; i < code.size(); i++) {
				Ins ins = code.get(i);
				ByteArrayOutputStream d = new ByteArrayOutputStream();
				if (ins.pool != null) {
					pool = ins.pool;
					put16(d, pool.size());
					for (String t : pool) {
						d.writeBytes((t + "\0").getBytes(RAW));
					}
				} else if (ins.push != null) {
					for (Object o : ins.push) {
						if (o instanceof byte[] raw) {
							d.writeBytes(raw);
							continue;
						}
						int n = pool.indexOf(o);
						if (n < 0) {
							d.write(0);
							d.writeBytes((o + "\0").getBytes(RAW));
						} else if (n < 256) {
							d.write(8);
							d.write(n);
						} else {
							d.write(9);
							put16(d, n);
						}
					}
				} else {
					d.writeBytes(ins.head);
					d.writeBytes(new byte[2 * ins.targets.length]);
					d.writeBytes(ins.tail);
				}
				parts.add(d.toByteArray());
				at[i + 1] = at[i] + (ins.op < 0x80 ? 1 : 3 + d.size());
			}
			ByteArrayOutputStream out = new ByteArrayOutputStream();
			for (int i = 0; i < code.size(); i++) {
				Ins ins = code.get(i);
				byte[] d = parts.get(i);
				for (int k = 0, from = at[i + 1]; k < ins.targets.length; k++) {
					int target = at[ins.targets[k]], n = target - from;
					d[ins.head.length + 2 * k] = (byte) n;
					d[ins.head.length + 2 * k + 1] = (byte) (n >> 8);
					from = ins.op == 0x8F ? target : from;
				}
				out.write(ins.op);
				if (ins.op >= 0x80) {
					put16(out, d.length);
					out.writeBytes(d);
				}
			}
			return out.toByteArray();
		}

		static int u16(byte[] b, int p) {
			return b[p] & 255 | (b[p + 1] & 255) << 8;
		}

		static void put16(ByteArrayOutputStream o, int n) {
			o.write(n);
			o.write(n >> 8);
		}

		static String text(byte[] b, int p) {
			int e = p;
			while (b[e] != 0) {
				e++;
			}
			return new String(b, p, e - p, RAW);
		}

		/** One line per instruction, for reports. */
		static List<String> lines(List<Ins> code) {
			List<String> out = new ArrayList<>();
			for (Ins ins : code) {
				StringBuilder s = new StringBuilder(String.format("%02X", ins.op));
				if (ins.pool != null) {
					s.append(" pool ").append(ins.pool);
				}
				if (ins.push != null) {
					for (Object o : ins.push) {
						s.append(o instanceof byte[] raw ? " " + HexFormat.of().formatHex(raw) : " \"" + o + '"');
					}
				}
				s.append(' ').append(ins.op == 0x9B || ins.op == 0x8E ? new String(ins.head, RAW).replaceAll("[^ -~]+", " ")
					+ HexFormat.of().formatHex(ins.head) : HexFormat.of().formatHex(ins.head));
				if (ins.targets.length > 0) {
					s.append(" -> ").append(Arrays.toString(ins.targets));
				}
				out.add(s.toString());
			}
			return out;
		}
	}

	/** What Macromedia's compiler does differently from FFDec's, found by comparing with the original movies. */
	static void asMacromedia(List<Ins> code) {
		Map<String, Integer> uses = new LinkedHashMap<>();
		for (Ins ins : code) {
			if (ins.push == null) {
				continue;
			}
			for (int i = 0; i < ins.push.size(); i++) {
				if (ins.push.get(i) instanceof String t) {
					uses.merge(t, 1, Integer::sum);
				} else if (ins.push.get(i) instanceof byte[] raw && raw[0] == 7 && raw[1] == 0 && raw[2] == 0 && raw[3] == 0
						&& raw[4] == 0) {
					ins.push.set(i, new byte[] {6, 0, 0, 0, 0, 0, 0, 0, 0});  // zero is written as a double
				}
			}
		}
		// A script that uses any string twice gets a pool of all its strings in order of first use; others get none
		if (uses.values().stream().noneMatch(n -> n > 1)) {
			uses.clear();
		}
		if (code.isEmpty() || code.get(0).pool == null) {
			return;
		}
		code.get(0).pool = new ArrayList<>(uses.keySet());
		if (uses.isEmpty()) {
			code.remove(0);
			for (Ins ins : code) {
				for (int k = 0; k < ins.targets.length; k++) {
					ins.targets[k]--;
				}
			}
		}
	}

	static String compare(SWF swf, ASMSource asm, String source) throws Exception {
		byte[] before = asm.getActionBytes().getRangeData();
		List<Action> actions;
		try {
			actions = new ActionScript2Parser(swf, asm).actionsFromString(source, swf.getCharset());
		} catch (Exception | StackOverflowError e) {
			return "error\t" + String.valueOf(e.getMessage()).replaceAll("\\s+", " ");
		}
		byte[] after = Action.actionsToBytes(actions, true, swf.version);
		// A script may end without the closing zero byte; the player treats both alike
		if (before.length + 1 == after.length && after[after.length - 1] == 0) {
			after = Arrays.copyOf(after, before.length);
		}
		List<Ins> original = Code.read(before), ours = Code.read(after);
		if (!Arrays.equals(before, Code.write(original))) {
			return "error\tthe byte code reader does not reproduce the original";
		}
		if (Arrays.equals(before, after)) {
			return "bytes\t";
		}
		asMacromedia(ours);
		if (Arrays.equals(before, Code.write(ours))) {
			return "bytes\t";
		}
		List<String> x = Code.lines(original), y = Code.lines(ours);
		for (int i = 0; i < Math.max(x.size(), y.size()); i++) {
			String a = i < x.size() ? x.get(i) : "(end)", b = i < y.size() ? y.get(i) : "(end)";
			if (!a.equals(b)) {
				return "differs\t" + (i + ": " + a + " => " + b).replaceAll("\\s+", " ");
			}
		}
		return "differs\tonly in how the bytes are written";
	}

	public static void main(String[] args) throws Exception {
		Throwable[] failed = new Throwable[1];
		Thread t = new Thread(null, () -> {  // deeply nested source needs a large stack
			try {
				run(args);
			} catch (Throwable e) {
				failed[0] = e;
			}
		}, "recompile", 1L << 29);
		t.start();
		t.join();
		if (failed[0] != null) {
			failed[0].printStackTrace();
		}
		System.exit(failed[0] == null ? 0 : 1);  // FFDec leaves a thread waiting
	}

	static void run(String[] args) throws Exception {
		Logger.getLogger("").setLevel(Level.OFF);
		Map<String, Map<String, String>> work = new LinkedHashMap<>();
		for (String line : Files.readAllLines(Path.of(args[1]))) {
			String[] c = line.split("\t");
			work.computeIfAbsent(c[0], k -> new LinkedHashMap<>()).put(c[1], c[2]);
		}
		try (PrintWriter out = new PrintWriter(args[2], "UTF-8")) {
			for (var movie : work.entrySet()) {
				SWF swf;
				try (InputStream in = new BufferedInputStream(new FileInputStream(args[0] + "/" + movie.getKey()))) {
					swf = new SWF(in, false);
				}
				Map<String, ASMSource> found = new HashMap<>();
				for (var e : swf.getASMs(true).entrySet()) {
					found.put(e.getKey().replace('\\', '/').replaceFirst("^/", "").replaceAll("\\[(\\d+)\\]", "_$1") + ".as", e.getValue());
				}
				for (var script : movie.getValue().entrySet()) {
					ASMSource asm = found.get(script.getKey());
					String result = asm == null ? "error\tno such script; have " + found.keySet().stream().filter(k -> k.startsWith(script.getKey().replaceFirst("[^/]*$", ""))).toList()
						: compare(swf, asm, Files.readString(Path.of(script.getValue())));
					out.println(movie.getKey() + "\t" + script.getKey() + "\t" + result);
				}
			}
		}
	}
}
