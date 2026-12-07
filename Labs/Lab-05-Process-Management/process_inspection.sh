#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 5 - Inspecting process hierarchy and states
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

ps -f                         # processes of the current terminal
pstree                        # parent-child process tree
ps -eo pid,ppid,stat,cmd | head -n 20   # PID, PPID, state and command
