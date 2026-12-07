# Program 4: Basic & User Status Commands (su, sudo, man, who, uname, uptime, free ...)

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 29 &nbsp;|&nbsp; **Course Outcome(s):** CO1


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-04_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-3%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Execute Basic and User Status Commands: su, sudo, man, help, history, who, whoami, id, uname, uptime, free, tty, cal, date, hostname, reboot, clear and their Options

## Aim / Objective

To introduce Linux system administration, user session auditing, privilege escalation, kernel and resource telemetry, built-in documentation systems, and terminal/power management commands.

## Specific Learning Outcomes

- Audit active user identity, UID/GID, group memberships, login sessions, and terminal devices (whoami, id, who, tty).
- Elevate privileges safely using su and sudo while understanding /etc/sudoers controls.
- Inspect kernel details, system uptime, memory utilization, network hostname, and date/calendar (uname, uptime, free, hostname, date, cal).
- Consult manual pages, shell built-in help, and command history (man, help, history) and manage terminal display/reboots (clear, reboot).

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-04_Summary.txt`](Lab-04_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`user_status_commands.sh`](user_status_commands.sh) | whoami, id, who, tty, sudo -l, help, history, uname, uptime, free, hostname, date, cal |
| [`screenshots/`](screenshots/) | 3 execution screenshots (Figures 4.1 - 4.3) |

## How to run

```bash
cd "Labs/Lab-04-User-Status-Commands"
bash user_status_commands.sh
```

## Result

All user identity, privilege inspection, system telemetry, documentation, and terminal management commands were executed and verified. System output confirmed Ubuntu Linux kernel 6.5.0-28-generic (x86_64), 3.8 GiB RAM, active terminal /dev/pts/0, and full sudo privileges for sambhavjain.

## Viva-Voce / Conceptual Review Questions

**Q1. What is the difference between su and sudo?**  
**Ans:** su switches the entire shell to another user (typically root, requiring the target user's password), whereas sudo executes a single command with elevated privileges using the invoking user's own password and logs the action for auditing.

**Q2. Why does help work for cd but not for ls?**  
**Ans:** help only documents Bash shell built-in commands (like cd, echo, alias, history), whereas ls is an external binary located in /usr/bin/ls documented via man ls.

**Q3. What do the three numbers in uptime load average represent?**  
**Ans:** They represent the average number of runnable or uninterruptible processes over the last 1 minute, 5 minutes, and 15 minutes.

## Execution & Output Screenshots

**Figure 4.1:** Auditing User Identity (whoami, id, who -H, tty), Sudo Privileges (sudo -l), and Built-in Help

![Figure 4.1](screenshots/figure-4-1.png)

**Figure 4.2:** Checking Kernel, Uptime, RAM, IP Address, Custom Date, Calendar, and Command History

![Figure 4.2](screenshots/figure-4-2.png)

**Figure 4.3:** Checking Boot Time (uptime -s), Memory in MB (free -m), 3-Month Calendar (cal -3), and man -f

![Figure 4.3](screenshots/figure-4-3.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 4.1**

  ![Figure 4.1](screenshots/fig-04-01.png)

- **Figure 4.2**

  ![Figure 4.2](screenshots/fig-04-02.png)

