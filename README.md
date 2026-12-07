# Fundamentals of Computer Science (`26CSE0107`)

> **Student:** Sambhav Jain | **Roll No.:** `2610990093` | **Group:** `G9`  
> **Program:** B.E. Computer Science & Engineering (1st Semester, Batch 2026)  
> **Institution:** Chitkara University, Punjab  
> **Faculty:** Dr. Sunil Gupta, Associate Professor

---

## Contents

- [Overview](#overview)
- [Repository Layout](#repository-layout)
- [Lab Index](#lab-index)
- [Quick Start](#quick-start)

---

## Overview

This repository organizes all **13 Fundamentals of Computer Science (`26CSE0107`)** lab modules, shell scripts, C system-call programs, Makefiles, output screenshots, and the compiled practical file ([`Sambhav_Jain_FCS_Practical_File_26CSE0107.docx`](Sambhav_Jain_FCS_Practical_File_26CSE0107.docx)).

---

## Repository Layout

```text
.
├── Labs/
│   ├── Lab-01-Linux-GCC-Makefile/
│   ├── Lab-02-Basic-Linux-Commands/
│   ├── Lab-03-Directory-Commands/
│   ├── Lab-04-User-Status-Commands/
│   ├── Lab-05-Process-Management/
│   ├── Lab-06-Linux-Memory-Management/
│   ├── Lab-07-Git-Fundamentals/
│   ├── Lab-08-Linux-CLI-Operations/
│   ├── Lab-09-GitHub-Remote-Sync/
│   ├── Lab-10-Cloud-Service-Models/
│   ├── Lab-11-Cloud-VM-Operations/
│   ├── Lab-12-Virtualization-VirtualBox/
│   └── Lab-13-System-Performance/
├── scripts/
│   └── build_all_c.sh
├── Sambhav_Jain_FCS_Practical_File_26CSE0107.docx
├── .gitignore
├── LICENSE
└── README.md
```

---

## Lab Index

| Lab | Module | Key Topics |
| :-: | :--- | :--- |
| 01 | [`Lab-01-Linux-GCC-Makefile`](Labs/Lab-01-Linux-GCC-Makefile/) | Ubuntu VM setup, GCC compilation stages, `Makefile` automation |
| 02 | [`Lab-02-Basic-Linux-Commands`](Labs/Lab-02-Basic-Linux-Commands/) | File inspection, `grep`, `wc`, `chmod`, basic shell utilities |
| 03 | [`Lab-03-Directory-Commands`](Labs/Lab-03-Directory-Commands/) | `mkdir`, `cd`, `ls`, `ln`, directory tree operations |
| 04 | [`Lab-04-User-Status-Commands`](Labs/Lab-04-User-Status-Commands/) | `whoami`, `uname`, `uptime`, `free`, `ip`, `history` |
| 05 | [`Lab-05-Process-Management`](Labs/Lab-05-Process-Management/) | `fork()`, `exec()`, `wait()`, `ps -f` process inspection |
| 06 | [`Lab-06-Linux-Memory-Management`](Labs/Lab-06-Linux-Memory-Management/) | `sbrk()`, `malloc()`, `mmap`, RSS demand paging, `vmstat` |
| 07 | [`Lab-07-Git-Fundamentals`](Labs/Lab-07-Git-Fundamentals/) | `git init`, staging, commits, `git diff`, branching, `git log` |
| 08 | [`Lab-08-Linux-CLI-Operations`](Labs/Lab-08-Linux-CLI-Operations/) | Redirection, pipes, filters, CLI file workflows |
| 09 | [`Lab-09-GitHub-Remote-Sync`](Labs/Lab-09-GitHub-Remote-Sync/) | `git remote`, `push`, `clone`, `pull` synchronization |
| 10 | [`Lab-10-Cloud-Service-Models`](Labs/Lab-10-Cloud-Service-Models/) | IaaS, PaaS, SaaS & cloud VM shell basics |
| 11 | [`Lab-11-Cloud-VM-Operations`](Labs/Lab-11-Cloud-VM-Operations/) | Cloud Compute Engine VM creation & SSH operations |
| 12 | [`Lab-12-Virtualization-VirtualBox`](Labs/Lab-12-Virtualization-VirtualBox/) | VirtualBox hypervisor config & guest verification |
| 13 | [`Lab-13-System-Performance`](Labs/Lab-13-System-Performance/) | Real-time CPU & memory monitoring (`top`, `htop`, `iostat`) |

---

## Quick Start

Compile all C programs in one go:

```bash
bash scripts/build_all_c.sh
```

Or build the Lab 01 multi-file project with `make`:

```bash
cd Labs/Lab-01-Linux-GCC-Makefile/makefile_project
make
./test.exe
```
