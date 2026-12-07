#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 3 - Directory-oriented commands lab procedure
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

# 1. Create deep directory structure with explicit 755 permissions
mkdir -pm 755 -v app/build/logs/2026
ls -ld app/build/logs/2026

# 2. Test Logical (-L) vs Physical (-P) path resolution via symlink
ln -s /home/sambhavjain/app/build/logs/2026 link_dir
cd link_dir
pwd -L
pwd -P
cd -

# 3. Recursive empty directory removal
mkdir -p grandparent/parent/nested
rmdir -pv grandparent/parent/nested

# 4. Verify rmdir safety on non-empty directories
mkdir -p project/src project/bin project/docs
touch project/src/main.c
rmdir project/src
rmdir --ignore-fail-on-non-empty project/src
rmdir -v project/bin project/docs
