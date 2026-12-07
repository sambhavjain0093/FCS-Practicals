#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 4 - Basic and user status commands
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

# --- User identity & sessions ---
whoami
id
who -H
tty

# --- Privileges ---
sudo -l                      # list sudo rights of the current user

# --- Built-in help & history ---
help cd
man -f ls                    # same as whatis
history | tail -n 10

# --- System telemetry ---
uname -a
uptime
uptime -s                    # system running since
free -h
free -m
hostname -I
date +"%Y-%m-%d %H:%M:%S"
cal
cal -3

# --- Terminal / power management ---
clear
# reboot                     # uncomment to restart the machine (needs privileges)
