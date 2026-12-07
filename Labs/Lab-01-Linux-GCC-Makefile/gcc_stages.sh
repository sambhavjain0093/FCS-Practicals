#!/usr/bin/env bash
# ------------------------------------------------------------------
# Part B.2 - Four stages of GCC compilation on File1.c
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

gcc -E File1.c -o File1.i     # 1. Preprocessing  -> File1.i
gcc -S File1.c -o File1.s     # 2. Compilation    -> File1.s (assembly)
gcc -c File1.c -o File1.o     # 3. Assembly       -> File1.o (object code)
gcc File1.o -o File1          # 4. Linking        -> File1 (executable)
./File1
echo "Exit status: $?"        # check exit status of the last command

# Default one-step build (produces a.out) and diagnostics flags
gcc File1.c && ./a.out
gcc -Wall -g File1.c -o File1_debug   # all warnings + DWARF debug symbols
