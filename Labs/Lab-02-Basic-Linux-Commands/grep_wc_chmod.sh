#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 2 - Text filtering (grep), word count (wc) and permissions (chmod)
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

cd ~/linux_lab 2>/dev/null || mkdir -p ~/linux_lab && cd ~/linux_lab
echo "Line 1: Linux system administration" > primary.txt
echo "Line 2: Command line interface basics" >> primary.txt

grep -in "linux" primary.txt     # case-insensitive search with line numbers
wc -lwc primary.txt              # lines, words, bytes
chmod 640 primary.txt            # rw- for owner, r-- for group, --- for others
ls -l primary.txt
