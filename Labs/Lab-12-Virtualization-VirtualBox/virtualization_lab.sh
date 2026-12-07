#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 12 - Commands executed inside the Ubuntu-Lab VM
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

pwd
ls
mkdir lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h
hostnamectl          # shows Chassis: vm and Virtualization: oracle
df -h /              # 20 GB virtual disk partition
systemd-detect-virt  # prints "oracle" inside VirtualBox
