# Program 11: Cloud-Based Virtual Machine & Basic Linux Operations

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 58 &nbsp;|&nbsp; **Course Outcome(s):** CO5


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-11_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-2%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Creating and Configuring a Cloud-Based Virtual Machine & Performing Basic Linux Operations

## Aim / Objective

To create and configure an Ubuntu Linux cloud virtual machine (cloud-lab-vm) on Google Cloud Compute Engine and execute fundamental Linux file, directory, user, memory, disk, and kernel administration commands via SSH.

## Specific Learning Outcomes

- Create a Cloud VM: Configure and launch the cloud-lab-vm instance on Google Compute Engine (region, machine type, boot disk, and VPC network).
- Connect Securely: Open an SSH session to the running VM from the browser.
- Administer the VM: Execute basic Linux file, directory, user, memory, disk, and kernel administration commands and record their output.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-11_Summary.txt`](Lab-11_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`cloud_vm_operations.sh`](cloud_vm_operations.sh) | The 10 documented Linux operations + os-release / lsblk / hostname -I |
| [`create_vm_gcloud_optional.sh`](create_vm_gcloud_optional.sh) | Optional gcloud CLI equivalent of the console VM creation (reference only) |
| [`screenshots/`](screenshots/) | 2 execution screenshots (Figures 11.1 - 11.2) |

## How to run

```bash
cd "Labs/Lab-11-Cloud-VM-Operations"
# Run on the browser-SSH terminal of cloud-lab-vm
bash cloud_vm_operations.sh
```

## Result

The cloud-based Ubuntu Linux virtual machine (cloud-lab-vm) was successfully created, configured, accessed via browser SSH, and verified across all 10 Linux administration and system telemetry operations.

## Viva-Voce / Conceptual Review Questions

**Q1. What protocol is used to securely access a remote Linux cloud VM?**  
**Ans:** SSH (Secure Shell, TCP port 22), which encrypts all terminal commands, output, and authentication traffic.

**Q2. What is the difference between df -h and free -h?**  
**Ans:** df -h reports mounted filesystem disk storage capacity and usage, whereas free -h reports volatile physical RAM and swap memory usage.

**Q3. What does the '-gcp' suffix in uname -a kernel version indicate?**  
**Ans:** It indicates a Google Cloud Platform-optimized Ubuntu Linux kernel compiled with cloud-specific virtual hardware drivers.

## Execution & Output Screenshots

**Figure 11.1:** Cloud VM Browser SSH Session Executing File, User, Memory (free -h), Disk (df -h), and Kernel (uname -a) Commands

![Figure 11.1](screenshots/figure-11-1.png)

**Figure 11.2:** Inspecting OS Release (/etc/os-release), Block Storage Partitions (lsblk), and Private IP (hostname -I)

![Figure 11.2](screenshots/figure-11-2.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 11.1**

  ![Figure 11.1](screenshots/fig-11-01.png)

- **Figure 11.2**

  ![Figure 11.2](screenshots/fig-11-02.png)

