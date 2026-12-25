#!/usr/bin/env bash
# Analyse, export and decompile one native build, then publish analysis/<build>/. CI and local runs both use this.
#
#   GHIDRA=/path/to/ghidra tools/ghidra/run.sh <build-id>
set -euo pipefail
cd "$(dirname "$0")/../.."
build=$1 work=$PWD/build/ghidra/$1 heap=${HEAP:-5G}
: "${GHIDRA:?set GHIDRA to the unpacked Ghidra folder}"
exe=$(python3 tools/fetch_originals.py --build "$build")
# Under build/, not .work/: Ghidra rejects a project path with a folder name starting with a dot
python3 tools/delphi/extract.py "$build"
rm -rf "$work"; mkdir -p "$work/proj" "$work/raw"
# Ghidra 12 names the default MAXMEM_DEFAULT; PrepAnalysis.java aborts if the heap is still small
sed -i -E "s/^#?MAXMEM(_DEFAULT)?=.*/MAXMEM\1=$heap/" "$GHIDRA/support/analyzeHeadless"
"$GHIDRA/support/analyzeHeadless" "$work/proj" funkeys -import "$exe" \
  -scriptPath tools/ghidra -preScript PrepAnalysis.java -preScript FixLocals.java \
  -preScript ApplyDelphi.java "analysis/$build/delphi" records/names.tsv "$build" -postScript ExportAll.java "$work/raw" \
  -analysisTimeoutPerFile 3000 -log "$work/raw/analyze.log" -scriptlog "$work/raw/analyze-scripts.log" >"$work/analyze.out" 2>&1 \
  || { tail -50 "$work/analyze.out"; exit 1; }
# Ghidra carries on after a failed script
! grep -A3 "REPORT SCRIPT ERROR" "$work/raw/analyze.log" || exit 1
test -s "$work/raw/functions.tsv" || { tail -50 "$work/analyze.out"; echo "Ghidra produced no export"; exit 1; }
"$GHIDRA/support/analyzeHeadless" "$work/proj" funkeys -process "$(basename "$exe")" -noanalysis -readOnly \
  -scriptPath tools/ghidra -postScript Decompile.java "$work/raw/decomp-0.jsonl" 0 1 90 \
  -log "$work/raw/decompile.log" -scriptlog "$work/raw/decompile-scripts.log" >"$work/decompile.out" 2>&1 \
  || { tail -50 "$work/decompile.out"; exit 1; }
test -s "$work/raw/decomp-0.jsonl" || { tail -50 "$work/decompile.out"; echo "no decompiler output"; exit 1; }
python3 tools/ghidra/publish.py "$build" "$work/raw"
# The saved project, split under GitHub's 100 MB file limit. Restore: cat project.tar.gz.part-* | tar -xz
out=analysis/$build/ghidra
rm -f "$out"/project.*
tar -C "$work/proj" -cf - . | gzip -n > "$work/project.tar.gz"
split -b 95m -d -a 2 "$work/project.tar.gz" "$out/project.tar.gz.part-"
sha256sum "$work/project.tar.gz" | cut -d' ' -f1 > "$out/project.tar.gz.sha256"
