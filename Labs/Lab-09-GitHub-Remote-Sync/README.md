# Program 9: Creating & Managing a GitHub Repository (Local & Remote Sync)

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 51 &nbsp;|&nbsp; **Course Outcome(s):** CO4


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-09_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-3%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Creating and Managing a GitHub Repository & Synchronizing Local and Remote Repositories

## Aim / Objective

To equip students with practical fluency in remote version control using Git and GitHub, covering remote repository creation, HTTPS/PAT authentication, remote binding (git remote add), publishing (git push -u), replication (git clone), and bidirectional synchronization (git fetch and git pull).

## Specific Learning Outcomes

- Create an empty remote repository on GitHub and configure authentication via SSH key or Personal Access Token (PAT).
- Link a local repository to a remote alias (origin) and verify fetch/push endpoints with git remote -v.
- Publish local commits to GitHub and configure upstream branch tracking via git push -u origin main.
- Simulate multi-developer collaboration by cloning into a secondary workspace, pushing changes, and pulling updates back into the primary workspace.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-09_Summary.txt`](Lab-09_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`github_sync_lab.sh`](github_sync_lab.sh) | remote add, push -u, clone, push, pull, fetch, remote show |
| [`screenshots/`](screenshots/) | 3 execution screenshots (Figures 9.1 - 9.3) |

## How to run

```bash
cd "Labs/Lab-09-GitHub-Remote-Sync"
# 1) create an EMPTY repository on GitHub first, 2) edit the URL inside the script to your own, then:
bash github_sync_lab.sh
```

## Result

A remote GitHub repository (github-sync-demo) was successfully created, linked to a local repository, published via git push, cloned into a secondary folder, updated, and synchronized back to the primary workspace via fast-forward git pull.

## Viva-Voce / Conceptual Review Questions

**Q1. What is the difference between git fetch and git pull?**  
**Ans:** git fetch downloads new commits and refs from the remote without changing your working files, whereas git pull runs git fetch followed immediately by git merge (or rebase) into your active branch.

**Q2. Why does GitHub require a Personal Access Token (PAT) or SSH key instead of an account password?**  
**Ans:** Account password authentication for Git HTTPS operations was deprecated for stronger security; PATs provide scoped, revocable, time-limited credentials, and SSH keys use asymmetric cryptography.

**Q3. What does the -u flag do in git push -u origin main?**  
**Ans:** It sets origin/main as the upstream tracking branch for local main, allowing future commands to simply run git push or git pull without specifying remote and branch names.

## Execution & Output Screenshots

**Figure 9.1:** Initializing Local Repository, Binding Remote 'origin', and Pushing to GitHub (git push -u)

![Figure 9.1](screenshots/figure-9-1.png)

**Figure 9.2:** Cloning Remote Repository, Pushing Update from Secondary Copy, and Pulling into Primary Workspace

![Figure 9.2](screenshots/figure-9-2.png)

**Figure 9.3:** Verifying Remote Tracking Status with git fetch, git status -sb, and git remote show origin

![Figure 9.3](screenshots/figure-9-3.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 9.1**

  ![Figure 9.1](screenshots/fig-09-01.png)

- **Figure 9.2**

  ![Figure 9.2](screenshots/fig-09-02.png)

- **Figure 9.3**

  ![Figure 9.3](screenshots/fig-09-03.png)

