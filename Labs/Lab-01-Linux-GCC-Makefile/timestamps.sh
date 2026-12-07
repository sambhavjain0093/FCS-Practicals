#!/usr/bin/env bash
# ------------------------------------------------------------------
# Part B.3 - File time stamping with stat & touch
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

touch File2.txt   # create the file first if it does not exist
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# Compare the different timestamps
ls -lu File2.txt   # access time (atime)
ls -l  File2.txt   # modify time (mtime)
ls -lc File2.txt   # change time (ctime)
