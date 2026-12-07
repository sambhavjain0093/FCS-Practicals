# Program 2: Basic Linux Commands (ls, cd, cp, mv, rm, cat, less, whereis, whatis)

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 19 &nbsp;|&nbsp; **Course Outcome(s):** CO1


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-02_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-6%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Basic Commands of Linux OS: Navigation (ls, cd), File Manipulation (cp, mv, rm), Viewing (cat, less), whereis, whatis and their Options

## Aim / Objective

To develop foundational Linux Command-Line Interface (CLI) fluency for navigating the filesystem tree, safely copying, moving, renaming, and deleting files, inspecting textual files, and querying command binaries and manual summaries.

## Specific Learning Outcomes

- Navigate the Linux directory hierarchy using absolute and relative paths with ls and cd.
- Perform safe file manipulation (cp, mv, rm) using protective and verbose flags (-i, -v, -r, -f).
- Display short and long text files using cat (whole-file output) and less (paginated navigation).
- Locate system executables and manual pages using whereis and whatis.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-02_Summary.txt`](Lab-02_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`linux_commands_lab.sh`](linux_commands_lab.sh) | Hands-on lab procedure (ls, cd, cp, mv, cat, whereis, whatis, rm) |
| [`grep_wc_chmod.sh`](grep_wc_chmod.sh) | Text filtering with grep, counting with wc, permissions with chmod |
| [`screenshots/`](screenshots/) | 6 execution screenshots (Figures 2.1 - 2.6) |

## How to run

```bash
cd "Labs/Lab-02-Basic-Linux-Commands"
# Best executed step by step (copy-paste blocks) because `less` and `rm -r -i` are interactive.
bash linux_commands_lab.sh
bash grep_wc_chmod.sh
```

## Result

All fundamental Linux navigation, file manipulation, text viewing, and documentation lookup commands were executed and verified successfully using their standard options.

## Viva-Voce / Conceptual Review Questions

**Q1. Why is rm -rf considered dangerous in Linux?**  
**Ans:** Linux CLI deletions bypass any graphical Trash/Recycle Bin; rm -rf recursively and forcibly deletes files and directories without prompting, making data recovery extremely difficult.

**Q2. When should you prefer less over cat?**  
**Ans:** cat dumps the entire file to the terminal at once (best for short files), whereas less loads pages lazily on demand with backward/forward scrolling and search (essential for large log files).

**Q3. What is the difference between > and >> redirection operators?**  
**Ans:** > overwrites the destination file (or creates it if absent), while >> appends new output to the end of an existing file without erasing previous content.

## Execution & Output Screenshots

**Figure 2.1:** Inspecting Directory Listings with ls -l ~, ls -l, ls, and Checking User with whoami

![Figure 2.1](screenshots/figure-2-1.png)

**Figure 2.2:** Creating Directories, Navigating with cd, Creating Sample.txt, and Viewing with cat

![Figure 2.2](screenshots/figure-2-2.png)

**Figure 2.3:** Editing Sample.txt Inside GNU Nano Editor

![Figure 2.3](screenshots/figure-2-3.png)

**Figure 2.4:** Deleting Sample.txt using rm and Verifying Removal with ls

![Figure 2.4](screenshots/figure-2-4.png)

**Figure 2.5:** Executing cp -v, mv -v, cat -n, whereis, whatis, and Safe Interactive Cleanup (rm -r -i)

![Figure 2.5](screenshots/figure-2-5.png)

**Figure 2.6:** Searching Patterns with grep -in, Counting with wc -lwc, and Setting Mode 640 with chmod

![Figure 2.6](screenshots/figure-2-6.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 2.1**

  ![Figure 2.1](screenshots/fig-02-01.png)

- **Figure 2.2**

  ![Figure 2.2](screenshots/fig-02-02.png)

- **Figure 2.3**

  ![Figure 2.3](screenshots/fig-02-03.png)

- **Figure 2.4**

  ![Figure 2.4](screenshots/fig-02-04.png)

- **Figure 2.5**

  ![Figure 2.5](screenshots/fig-02-05.png)

- **Figure 2.6**

  ![Figure 2.6](screenshots/fig-02-06.png)

