# Program 13: System Performance Analysis (top, htop, vmstat, iostat, free)

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 64 &nbsp;|&nbsp; **Course Outcome(s):** CO5


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-13_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-4%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Computer System Performance Analysis using top, htop, vmstat, iostat, and free

## Aim / Objective

To analyze Linux computer system performance by monitoring real-time CPU utilization, memory and swap consumption, disk I/O throughput, and active processes using top, htop, vmstat, iostat, and free.

## Specific Learning Outcomes

- Monitor CPU and Processes: Use top and htop to observe real-time CPU utilization and active processes.
- Monitor Memory and I/O: Use vmstat, iostat, and free to analyse virtual memory, swap, context switches, and disk throughput.
- Install Monitoring Tools: Install the htop and sysstat packages and interpret the output of each utility.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-13_Summary.txt`](Lab-13_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`performance_monitoring_lab.sh`](performance_monitoring_lab.sh) | top, htop, vmstat, iostat, free + ps aux / du snapshots |
| [`screenshots/`](screenshots/) | 4 execution screenshots (Figures 13.1 - 13.4) |

## How to run

```bash
cd "Labs/Lab-13-System-Performance"
sudo apt update && sudo apt install -y htop sysstat
bash performance_monitoring_lab.sh     # top and htop are interactive: q / F10 to quit
```

## Result

The performance of the Linux computer system was successfully analyzed across CPU utilization, memory and swap distribution, disk I/O throughput, and active process scheduling using top, htop, vmstat, iostat, and free. All metrics indicated a healthy, responsive system with zero swap thrashing and over 95% idle CPU headroom.

## Viva-Voce / Conceptual Review Questions

**Q1. What does high %wa (I/O wait) in top or iostat indicate?**  
**Ans:** High %iowait indicates that the CPU is sitting idle waiting for slow disk or network I/O operations to complete, pointing to a storage bottleneck.

**Q2. What advantages does htop offer over classic top?**  
**Ans:** htop provides color-coded visual resource meters, mouse/keyboard scrolling, hierarchical process tree view (F5), and one-key process searching/killing without typing PIDs manually.

**Q3. What does non-zero 'si' and 'so' in vmstat indicate?**  
**Ans:** Active swap-in (si) and swap-out (so) values mean the system has exhausted physical RAM and is paging memory to/from disk, causing severe performance degradation (thrashing).

## Execution & Output Screenshots

**Figure 13.1:** Monitoring Real-Time CPU Utilization, Memory, and Running Processes using top

![Figure 13.1](screenshots/figure-13-1.png)

**Figure 13.2:** Interactive Color-Coded Resource & Process Monitoring using htop

![Figure 13.2](screenshots/figure-13-2.png)

**Figure 13.3:** Analyzing Virtual Memory (vmstat 2 3), Disk I/O Activity (iostat), and RAM/Swap (free -h)

![Figure 13.3](screenshots/figure-13-3.png)

**Figure 13.4:** Auditing Top Memory-Consuming Processes (ps aux) and Workspace Storage (du -sh)

![Figure 13.4](screenshots/figure-13-4.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 13.1**

  ![Figure 13.1](screenshots/fig-13-01.png)

- **Figure 13.2**

  ![Figure 13.2](screenshots/fig-13-02.png)

- **Figure 13.3**

  ![Figure 13.3](screenshots/fig-13-03.png)

