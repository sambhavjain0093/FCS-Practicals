# Program 12: Virtualization using Oracle VirtualBox & Ubuntu

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 61 &nbsp;|&nbsp; **Course Outcome(s):** CO1


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-12_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-2%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Understanding Virtualization by Creating and Using a Virtual Machine in Oracle VirtualBox

## Aim / Objective

To understand the architecture and practical benefits of hardware virtualization by creating, configuring, and operating an isolated Ubuntu Linux virtual machine (Ubuntu-Lab) inside Oracle VM VirtualBox.

## Specific Learning Outcomes

- Explain Virtualization: Describe hardware virtualization, hypervisor types, and the benefits of isolated virtual machines.
- Create the VM: Build the Ubuntu-Lab VM in Oracle VirtualBox with allocated RAM and a dynamically allocated VDI disk, and install Ubuntu from the ISO.
- Operate the VM: Use the guest terminal to create directories and files, inspect the kernel and memory, and verify virtualization with hostnamectl and df -h.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-12_Summary.txt`](Lab-12_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`virtualization_lab.sh`](virtualization_lab.sh) | Linux operations + virtualization verification (hostnamectl, df -h) |
| [`screenshots/`](screenshots/) | 2 execution screenshots (Figures 12.1 - 12.2) |

## How to run

```bash
cd "Labs/Lab-12-Virtualization-VirtualBox"
# Run inside the Ubuntu-Lab guest VM
bash virtualization_lab.sh
```

## Virtualization stack

```text
Physical Computer (Host Hardware)
         |
   Oracle VirtualBox (Type-2 Hypervisor)
         |
   Virtual Machine (Ubuntu-Lab: 2 GB RAM, 20 GB VDI)
         |
   Guest Operating System (Ubuntu 22.04 LTS Linux)
```

## Result

A virtual machine named Ubuntu-Lab was successfully created using Oracle VirtualBox, Ubuntu Linux was installed, and all Linux operations and virtualization diagnostics were verified inside the isolated guest environment.

## Viva-Voce / Conceptual Review Questions

**Q1. What is the difference between Type-1 and Type-2 hypervisors?**  
**Ans:** Type-1 hypervisors run directly on physical hardware (higher performance, used in cloud servers), whereas Type-2 hypervisors run inside a host operating system (easier for personal desktop labs).

**Q2. How does Linux know it is running inside a Virtual Machine?**  
**Ans:** Utilities like hostnamectl and systemd-detect-virt inspect CPUID hypervisor flags and virtual DMI/BIOS strings exposed by Oracle VirtualBox.

**Q3. What are two key advantages of virtualization?**  
**Ans:** Hardware consolidation (running multiple OSes on one physical machine) and strong fault/security isolation (crashes or experiments inside a VM do not harm the host OS).

## Execution & Output Screenshots

**Figure 12.1:** Executing Linux Commands (pwd, ls, mkdir, echo, cat, uname -a, free -h) Inside Ubuntu-Lab VM

![Figure 12.1](screenshots/figure-12-1.png)

**Figure 12.2:** Confirming Oracle Virtualization Chassis (hostnamectl) and 20 GB Virtual Disk Partition (df -h /)

![Figure 12.2](screenshots/figure-12-2.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 12.1**

  ![Figure 12.1](screenshots/fig-12-01.png)

- **Figure 12.2**

  ![Figure 12.2](screenshots/fig-12-02.png)

