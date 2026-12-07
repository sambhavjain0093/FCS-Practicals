#!/usr/bin/env bash
# ------------------------------------------------------------------
# Part B.1 - Install & verify GCC (build-essential) on Ubuntu
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

sudo apt update
sudo apt install build-essential
gcc --version
gcc -v
