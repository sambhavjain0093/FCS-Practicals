# Program 5: Process Management using fork(), exec() and wait()

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 33 &nbsp;|&nbsp; **Course Outcome(s):** CO3


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-05_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-3%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Process Creation and Management using System Calls (fork(), exec(), wait())

## Aim / Objective

To gain hands-on experience in POSIX process creation and lifecycle management in Linux using fork(), exec(), and wait() system calls, studying parent-child Process IDs (PID/PPID), address-space replacement, synchronization, and process tree inspection.

## Specific Learning Outcomes

- Spawn child processes using fork() and branch execution paths cleanly based on PID return values.
- Overwrite a child process's memory image with a new executable binary using execlp().
- Synchronize parent execution with child termination using wait() and decode exit codes with WIFEXITED and WEXITSTATUS.
- Inspect running process hierarchies and states using ps and pstree.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-05_Summary.txt`](Lab-05_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`fork_demo.c`](fork_demo.c) | Process creation with fork() - PID / PPID |
| [`exec_demo.c`](exec_demo.c) | Replacing the child image with execlp("ls", ...) |
| [`wait_demo.c`](wait_demo.c) | Synchronisation with wait(), WIFEXITED, WEXITSTATUS |
| [`process_inspection.sh`](process_inspection.sh) | ps -f, pstree and ps -eo pid,ppid,stat,cmd |
| [`screenshots/`](screenshots/) | 3 execution screenshots (Figures 5.1 - 5.3) |

## How to run

```bash
cd "Labs/Lab-05-Process-Management"
gcc -Wall fork_demo.c -o fork_demo && ./fork_demo
gcc -Wall exec_demo.c -o exec_demo && ./exec_demo
gcc -Wall wait_demo.c -o wait_demo && ./wait_demo
bash process_inspection.sh
```

## Result

All three POSIX process-control C programs (fork_demo.c, exec_demo.c, wait_demo.c) compiled cleanly with gcc -Wall and executed as expected. The parent accurately received the child's PID, execlp() replaced the child image with /bin/ls, and wait() successfully captured child exit code 42.

## Viva-Voce / Conceptual Review Questions

**Q1. What is a Zombie process and how does wait() prevent it?**  
**Ans:** A zombie (defunct) process has finished execution but still retains an entry in the kernel process table so its parent can read its exit status. Calling wait() or waitpid() reaps the status and frees the table slot.

**Q2. What is an Orphan process?**  
**Ans:** An orphan process is a running child whose parent terminated before it; the Linux kernel immediately reparents it to PID 1 (systemd/init).

**Q3. Why is NULL passed as the final argument to execlp()?**  
**Ans:** execlp() accepts a variable-length argument list (argv[]) and requires a terminating NULL pointer to know where the argument list ends.

## Execution & Output Screenshots

**Figure 5.1:** Compiling and Executing fork_demo.c and exec_demo.c

![Figure 5.1](screenshots/figure-5-1.png)

**Figure 5.2:** Synchronized Parent-Child Output with wait() and Active Process Listing (ps -f)

![Figure 5.2](screenshots/figure-5-2.png)

**Figure 5.3:** Inspecting Parent-Child Process Tree (pstree) and Live States (ps -eo pid,ppid,stat,cmd)

![Figure 5.3](screenshots/figure-5-3.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 5.1**

  ![Figure 5.1](screenshots/fig-05-01.png)

- **Figure 5.2**

  ![Figure 5.2](screenshots/fig-05-02.png)

- **Figure 5.3**

  ![Figure 5.3](screenshots/fig-05-03.png)

