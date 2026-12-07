# Program 3: Directory-Oriented Commands (cd, pwd, mkdir, rmdir)

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 25 &nbsp;|&nbsp; **Course Outcome(s):** CO1


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-03_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-2%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Execute Directory-Oriented Commands: cd, pwd, mkdir, rmdir and their Options

## Aim / Objective

To build core competencies in navigating and structuring the Linux filesystem hierarchy using directory-specific commands (pwd, cd, mkdir, rmdir), including logical vs. physical symlink path resolution, nested directory creation with permission modes, and safe empty-directory removal.

## Specific Learning Outcomes

- Differentiate between logical (-L) and physical (-P) working directory paths using pwd.
- Traverse directories quickly using shell shortcuts (~, .., -, /) and physical mode (cd -P).
- Build multi-level nested directory trees with custom octal permissions using mkdir -pm.
- Safely delete empty single and nested directory hierarchies using rmdir -pv and understand its protection against deleting non-empty folders.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-03_Summary.txt`](Lab-03_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`directory_commands_lab.sh`](directory_commands_lab.sh) | mkdir -pm, ln -s, pwd -L/-P, cd -, rmdir -pv, rmdir safety |
| [`screenshots/`](screenshots/) | 2 execution screenshots (Figures 3.1 - 3.2) |

## How to run

```bash
cd "Labs/Lab-03-Directory-Commands"
bash directory_commands_lab.sh    # run in your home directory; adjust the symlink path to your username
```

## Result

Directory-oriented commands were executed successfully. pwd -L displayed /home/sambhavjain/link_dir while pwd -P resolved the symlink to /home/sambhavjain/app/build/logs/2026. mkdir -pm 755 created the 4-level directory tree with drwxr-xr-x permissions, and rmdir safely refused to delete project/src because it contained main.c.

## Viva-Voce / Conceptual Review Questions

**Q1. Why is rmdir safer than rm -r for removing directories?**  
**Ans:** rmdir only deletes completely empty directories and immediately fails if any file or subdirectory exists inside, preventing accidental data loss.

**Q2. What does cd - do in Bash?**  
**Ans:** It toggles back to the previous working directory stored in the $OLDPWD environment variable and prints that path.

**Q3. What permission does mode 755 grant on a directory?**  
**Ans:** Owner gets read, write, and execute/traverse (rwx = 7); group and others get read and execute/traverse (r-x = 5).

## Execution & Output Screenshots

**Figure 3.1:** Executing mkdir -pm 755 -v, Symbolic Link Traversal (pwd -L vs pwd -P), cd -, and rmdir -pv

![Figure 3.1](screenshots/figure-3-1.png)

**Figure 3.2:** Verifying rmdir Safety Against Non-Empty Directories and Selective Empty Directory Cleanup

![Figure 3.2](screenshots/figure-3-2.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 3.1**

  ![Figure 3.1](screenshots/fig-03-01.png)

- **Figure 3.2**

  ![Figure 3.2](screenshots/fig-03-02.png)

