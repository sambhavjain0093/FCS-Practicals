# Program 8: Basic Linux Command-Line Operations & Obtaining Help

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 48 &nbsp;|&nbsp; **Course Outcome(s):** CO1


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-08_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-2%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Basic Linux Command-Line Operations: File Management, Directory Navigation, File Viewing & Obtaining Help

## Aim / Objective

To establish comprehensive proficiency in Linux CLI workflows, combining nested directory creation, multi-file creation and archiving, selective text inspection (cat, less, head, tail), built-in documentation search (whatis, --help, man -k), and interactive cleanup.

## Specific Learning Outcomes

- Construct structured workspace trees with mkdir -p and verify recursive hierarchies via ls -R.
- Create, populate, back up, move, and rename project files using touch, echo redirection, cp, and mv.
- Inspect complete files (cat -n), top lines (head), bottom lines (tail), and large system files (less).
- Independently research command flags and manual sections using whatis, --help, and man -k.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-08_Summary.txt`](Lab-08_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`cli_operations_lab.sh`](cli_operations_lab.sh) | mkdir -p, touch, cp, mv, cat -n, head, tail, whatis, man -k, interactive cleanup |
| [`screenshots/`](screenshots/) | 2 execution screenshots (Figures 8.1 - 8.2) |

## How to run

```bash
cd "Labs/Lab-08-Linux-CLI-Operations"
bash cli_operations_lab.sh
```

## Result

All Linux CLI file management, text inspection (cat, head, tail), documentation lookup (whatis, man -k), and interactive deletion workflows were executed cleanly without errors.

## Viva-Voce / Conceptual Review Questions

**Q1. What is the difference between head and tail?**  
**Ans:** head outputs the first N lines of a file (default 10), while tail outputs the last N lines; tail -f is widely used to monitor live log files in real time.

**Q2. What does man -k 'directory' do?**  
**Ans:** It acts like the apropos command, searching all manual page short descriptions for the keyword 'directory' and listing matching commands and man sections.

**Q3. What do man section numbers (e.g., 1 vs 2) signify?**  
**Ans:** Section 1 covers general user commands (e.g., ls, cp), Section 2 covers Linux kernel system calls (e.g., fork, brk), and Section 3 covers C library functions (e.g., printf, malloc).

## Execution & Output Screenshots

**Figure 8.1:** Creating ~/cli_lab Workspace, Manipulating Files, Inspecting via cat -n & head, and Querying whatis

![Figure 8.1](screenshots/figure-8-1.png)

**Figure 8.2:** Viewing Tail Lines (/etc/passwd), Keyword Manual Search (man -k), and Interactive Cleanup

![Figure 8.2](screenshots/figure-8-2.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 8.1**

  ![Figure 8.1](screenshots/fig-08-01.png)

- **Figure 8.2**

  ![Figure 8.2](screenshots/fig-08-02.png)

