#!/usr/bin/env bash
# ------------------------------------------------------------------
# Compile every C program of the FCS practical file into ./build/
# Usage (from the repository root):   bash scripts/build_all_c.sh
# Requires: gcc and make  (sudo apt install build-essential)
# ------------------------------------------------------------------
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT/build"
P="$ROOT/Labs"
mkdir -p "$OUT"
ok=0; fail=0

compile() {            # compile <source.c> <output-name>
  if gcc -Wall "$1" -o "$OUT/$2" 2>"$OUT/$2.log"; then
    echo "  [ OK ]   $2"; ok=$((ok+1))
  else
    echo "  [FAIL]   $2  (see build/$2.log)"; fail=$((fail+1))
  fi
}

echo "Program 1 - GCC / Makefile"
compile "$P/Lab-01-Linux-GCC-Makefile/File1.c" File1
( cd "$P/Lab-01-Linux-GCC-Makefile/makefile_project" && make -s && mv test.exe "$OUT/test.exe" && make -s clean ) \
  && { echo "  [ OK ]   test.exe (make)"; ok=$((ok+1)); } || { echo "  [FAIL]   make"; fail=$((fail+1)); }

echo "Program 5 - Process management"
for f in fork_demo exec_demo wait_demo; do compile "$P/Lab-05-Process-Management/$f.c" "$f"; done

echo "Program 6 - Memory management"
for f in sbrk_demo malloc_demo rss_demo; do compile "$P/Lab-06-Linux-Memory-Management/$f.c" "$f"; done

echo
echo "Built: $ok   Failed: $fail   ->  binaries are in: build/"
echo "Run e.g.:  ./build/fork_demo   ./build/wait_demo   ./build/sbrk_demo   ./build/test.exe"
[ "$fail" -eq 0 ]
