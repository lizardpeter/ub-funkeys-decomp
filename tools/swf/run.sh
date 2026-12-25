#!/usr/bin/env bash
# Decompile one Flash movie's code with FFDec into analysis/swf/<id>/: ActionScript, and the p-code it came from.
#
#   FFDEC=/path/to/ffdec.jar tools/swf/run.sh <swf-id>
set -euo pipefail
cd "$(dirname "$0")/../.."
id=$1 work=$PWD/.work/swf/$1 out=analysis/swf/$1
: "${FFDEC:?set FFDEC to ffdec.jar}"
swf=$(python3 tools/fetch_originals.py "$id")
rm -rf "$work"; mkdir -p "$work"
java -Djava.awt.headless=true -jar "$FFDEC" -format script:as -export script "$work/as" "$swf" >"$work/as.log" 2>&1
java -Djava.awt.headless=true -jar "$FFDEC" -format script:pcode -export script "$work/pcode" "$swf" >"$work/pcode.log" 2>&1
n=$(find "$work/as" -name '*.as' | wc -l)
test "$n" -gt 0 || { tail -30 "$work/as.log"; echo "FFDec exported no scripts"; exit 1; }
rm -rf "$out"; mkdir -p "$out"
mv "$work/as" "$out/actionscript"; mv "$work/pcode" "$out/pcode"
echo "$id: $n scripts"
