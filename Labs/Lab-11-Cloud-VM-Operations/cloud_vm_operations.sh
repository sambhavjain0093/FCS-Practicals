#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 11 - The 10 Linux operations on cloud-lab-vm
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

# Run inside the browser SSH session of cloud-lab-vm
pwd                                   # 1. current directory
ls                                    # 2. list files and directories
mkdir cloudlab                        # 3. create a directory
cd cloudlab                           # 4. enter the directory
echo "Cloud Computing Lab" > test.txt # 5. create a file with content
cat test.txt                          # 6. display file contents
whoami                                # 7. current user
free -h                               # 8. RAM utilisation
df -h /                               # 9. disk space usage
uname -a                              # 10. kernel version

# Extra checks shown in Figure 11.2
cat /etc/os-release
lsblk
hostname -I
