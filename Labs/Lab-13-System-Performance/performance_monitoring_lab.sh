#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 13 - System performance analysis
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

# 1. Monitor live CPU & processes with top (press 'q' to exit)
top

# 2. Install and run interactive htop (press 'F10' to exit)
sudo apt update && sudo apt install -y htop
htop

# 3. Monitor virtual memory, context switches & CPU every 2 seconds
vmstat 2 3

# 4. Install sysstat and monitor CPU & disk I/O throughput
sudo apt install -y sysstat
iostat

# 5. Inspect human-readable RAM & Swap usage
free -h

# Non-interactive snapshots (Figure 13.4)
ps aux --sort=-%mem | head -n 10
du -sh ~
