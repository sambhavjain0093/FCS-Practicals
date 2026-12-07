#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 8 - Basic Linux command-line operations
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

# 1. Structure & file creation
mkdir -p ~/cli_lab/notes ~/cli_lab/data
cd ~/cli_lab
touch notes/day1.txt notes/day2.txt data/dataset1.csv
ls -R

# 2. Content generation, backup & archiving
echo "Linux CLI Fundamentals - Day 1 Notes" > notes/day1.txt
echo "Linux CLI Fundamentals - Day 2 Notes" > notes/day2.txt
cp notes/day1.txt notes/day1_backup.txt
mv notes/day1_backup.txt data/
mv notes/day2.txt notes/day2_archived.txt

# 3. File viewing & documentation inquiry
cat -n notes/day1.txt notes/day2_archived.txt
head -n 3 /etc/passwd
tail -n 4 /etc/passwd
whatis cp ls
man -k "directory" | head -n 4

# 4. Safe interactive cleanup
cd ~
rm -i ~/cli_lab/data/day1_backup.txt ~/cli_lab/data/dataset1.csv
rmdir ~/cli_lab/data
rm -r -i ~/cli_lab
