#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 2 - Basic Linux commands lab procedure
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

# 1. Workspace setup & navigation
pwd
mkdir -p ~/linux_lab/docs
cd ~/linux_lab

# 2. File creation & manipulation
echo "Line 1: Linux system administration" > sample.txt
echo "Line 2: Command line interface basics" >> sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt

# 3. File viewing & system inquiry
cat -n primary.txt
whereis ls
whatis cat less

# 4. Safe interactive cleanup
cd ~
rm -r -i ~/linux_lab
