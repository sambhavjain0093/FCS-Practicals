# Program 6: Linux Memory Management (free, vmstat, malloc, sbrk, mmap)

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 37 &nbsp;|&nbsp; **Course Outcome(s):** CO3


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-06_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-5%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Implement Linux Memory Management Commands (free, vmstat) & Memory Allocation System Calls (malloc, sbrk, mmap)

## Aim / Objective

To gain an in-depth understanding of Linux virtual memory architecture, system-wide memory telemetry (free, vmstat), user-space dynamic allocation (malloc), and low-level kernel system calls (brk, sbrk, mmap), analyzing how physical RAM (RSS) vs. virtual memory (VIRT) is utilized by running processes.

## Specific Learning Outcomes

- Interpret total, used, free, shared, buff/cache, available, and swap memory columns using free and vmstat.
- Differentiate between Virtual Memory Size (VIRT), Resident Set Size (RSS), and Shared Memory (SHR).
- Trace heap program break expansion directly via sbrk() and inspect malloc() thresholds using strace.
- Demonstrate lazy allocation (Demand Paging) and inspect process address maps using pmap.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-06_Summary.txt`](Lab-06_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`sbrk_demo.c`](sbrk_demo.c) | Heap break expansion with sbrk() (+128 KB) |
| [`malloc_demo.c`](malloc_demo.c) | malloc() small (brk) vs large (mmap) allocation thresholds |
| [`rss_demo.c`](rss_demo.c) | 100 MB demand-paging demo - VIRT vs RSS |
| [`memory_commands.sh`](memory_commands.sh) | free, vmstat, strace, pmap, /proc/meminfo, /proc/self/status |
| [`screenshots/`](screenshots/) | 5 execution screenshots (Figures 6.1 - 6.5) |

## How to run

```bash
cd "Labs/Lab-06-Linux-Memory-Management"
gcc -Wall sbrk_demo.c   -o sbrk_demo   && ./sbrk_demo
gcc -Wall malloc_demo.c -o malloc_demo && ./malloc_demo
gcc -Wall rss_demo.c    -o rss_demo    && ./rss_demo      # press ENTER at each prompt
bash memory_commands.sh                                    # telemetry + strace/pmap hints
```

## Result

System-wide memory metrics were analyzed via free and vmstat. Direct sbrk() expanded and restored the heap break by exactly 131,072 bytes. strace confirmed glibc malloc() uses brk() for 10 KB allocations and mmap()/munmap() for 500 KB allocations, and pmap -x verified physical RSS expansion to ~102 MB after memset() triggered demand paging.

## Viva-Voce / Conceptual Review Questions

**Q1. Why does malloc() use mmap() for large allocations instead of brk()?**  
**Ans:** Heap memory allocated via brk() can only shrink from the top of the heap, leading to fragmentation; mmap() maps independent anonymous regions that munmap() immediately returns to the OS kernel when freed.

**Q2. What is the difference between VIRT and RSS?**  
**Ans:** VIRT is the total virtual address space reserved by a process (including untouched allocations and shared libraries), whereas RSS (Resident Set Size) is the actual portion currently occupying physical RAM.

**Q3. Why is 'available' memory in free -h higher than 'free' memory?**  
**Ans:** Because 'available' includes reclaimable Page Cache and kernel buffers that Linux immediately frees whenever an application needs RAM.

## Execution & Output Screenshots

**Figure 6.1:** Linux Process Virtual Memory Map (Text, Data, BSS, Heap, Program Break, and Stack)

![Figure 6.1](screenshots/figure-6-1.png)

**Figure 6.2:** Baseline Telemetry (free -h, vmstat 1 3) and Direct Heap Expansion Output (sbrk_demo)

![Figure 6.2](screenshots/figure-6-2.png)

**Figure 6.3:** Executing malloc_demo (Heap vs. mmap) and rss_demo (100 MB Demand Paging)

![Figure 6.3](screenshots/figure-6-3.png)

**Figure 6.4:** Tracing Kernel Memory Calls via strace (brk, mmap, munmap) and Inspecting RSS with pmap -x

![Figure 6.4](screenshots/figure-6-4.png)

**Figure 6.5:** Inspecting /proc/meminfo and Per-Process Memory Counters in /proc/self/status

![Figure 6.5](screenshots/figure-6-5.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 6.1**

  ![Figure 6.1](screenshots/fig-06-01.png)

- **Figure 6.2**

  ![Figure 6.2](screenshots/fig-06-02.png)

- **Figure 6.3**

  ![Figure 6.3](screenshots/fig-06-03.png)

- **Figure 6.4**

  ![Figure 6.4](screenshots/fig-06-04.png)

