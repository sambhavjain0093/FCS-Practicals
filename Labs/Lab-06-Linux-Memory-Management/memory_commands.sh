#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 6 - Memory telemetry & tracing commands
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

# System-wide memory telemetry
free -h
vmstat 1 3

# Build the demos
gcc -Wall sbrk_demo.c   -o sbrk_demo
gcc -Wall malloc_demo.c -o malloc_demo
gcc -Wall rss_demo.c    -o rss_demo

./sbrk_demo

# Trace kernel memory calls made by malloc (brk vs mmap/munmap)
strace -e trace=brk,mmap,munmap ./malloc_demo

# Demand paging: run ./rss_demo in one terminal, then in another run:
# pmap -x <PID>          (watch RSS grow after the memset step)

# /proc based inspection
head -n 10 /proc/meminfo
grep -E 'VmSize|VmRSS|VmData|VmStk' /proc/self/status
