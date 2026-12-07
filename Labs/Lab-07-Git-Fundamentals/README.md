# Program 7: Version Control & Fundamental Git Operations

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 43 &nbsp;|&nbsp; **Course Outcome(s):** CO4


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-07_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-4%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Version Control Concepts and Fundamental Git Operations (init, status, add, commit, diff, log)

## Aim / Objective

To introduce Distributed Version Control Systems (DVCS) using Git, providing hands-on proficiency in configuring Git identity, initializing repositories, managing file transitions across the Working Directory, Staging Area (Index), and Local Repository, and inspecting project history.

## Specific Learning Outcomes

- Explain the three-tree architecture of Git (Working Directory, Staging Area, Local Repository).
- Install and configure Git global metadata (user.name, user.email, init.defaultBranch).
- Initialize repositories (git init), track state (git status), stage files (git add), and record immutable snapshots (git commit).
- Inspect line-level modifications (git diff) and analyze history logs (git log --oneline, --stat, --graph).

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-07_Summary.txt`](Lab-07_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`git_fundamentals.sh`](git_fundamentals.sh) | config, init, status, add, commit, diff, log |
| [`git_branching.sh`](git_branching.sh) | Feature branch + fast-forward merge extension |
| [`screenshots/`](screenshots/) | 4 execution screenshots (Figures 7.1 - 7.4) |

## How to run

```bash
cd "Labs/Lab-07-Git-Fundamentals"
bash git_fundamentals.sh
bash git_branching.sh
```

## Result

Git was configured globally, a new repository was initialized in ~/git_demo, multiple snapshots were staged and committed cleanly, line differences were audited with git diff, and full commit metadata was inspected using git log.

## Viva-Voce / Conceptual Review Questions

**Q1. Why does Git have a Staging Area (Index) instead of committing directly?**  
**Ans:** The staging area lets developers split unrelated edits across multiple files into clean, logical, atomic commits rather than bundling every working-directory edit into one commit.

**Q2. What is stored inside the hidden .git directory?**  
**Ans:** It stores the entire object database (blobs, trees, commits), branch references (HEAD, refs/heads/main), configuration, hooks, and the staging index.

**Q3. What is the difference between git log --oneline and git log --stat?**  
**Ans:** --oneline shows only the abbreviated commit hash and subject line per commit, while --stat additionally lists modified files and insertion/deletion counts.

## Execution & Output Screenshots

**Figure 7.1:** Initializing Local Git Repository, Checking Status, Staging, and Creating Root Commit

![Figure 7.1](screenshots/figure-7-1.png)

**Figure 7.2:** Reviewing Line-by-Line Changes (git diff), Second Commit, and History Logs (git log)

![Figure 7.2](screenshots/figure-7-2.png)

**Figure 7.3:** Verifying Global Git Configuration (git config --list) and Branch Graph (git log --graph)

![Figure 7.3](screenshots/figure-7-3.png)

**Figure 7.4:** Creating a Feature Branch, Committing Changes, and Fast-Forward Merging into main

![Figure 7.4](screenshots/figure-7-4.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 7.1**

  ![Figure 7.1](screenshots/fig-07-01.png)

- **Figure 7.2**

  ![Figure 7.2](screenshots/fig-07-02.png)

- **Figure 7.3**

  ![Figure 7.3](screenshots/fig-07-03.png)

