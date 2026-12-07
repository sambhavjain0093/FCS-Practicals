# Program 1: Linux Installation, GCC Compiler, Time Stamping & Makefile

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 1 &nbsp;|&nbsp; **Course Outcome(s):** CO1, CO2


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-01_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-23%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Installation: Configuration & Customisations of Linux; Introduction to GCC Compiler: Basics, Compilation, Execution, Time Stamping & Automating Execution using Makefile

## Aim / Objective

By the end of this experiment, students will be able to successfully download, install, configure, and customize a Linux distribution (Ubuntu 22.04 LTS) on an Oracle VM VirtualBox virtual machine using step-by-step hardware allocation and post-installation verification procedures.

To provide a foundational understanding of the GNU Compiler Collection (GCC) toolchain, examine the four sequential stages of C compilation, compile and execute C programs on Linux, inspect and modify file timestamps using stat and touch, and automate multi-file C builds using a GNU Makefile.

## Specific Learning Outcomes

- Prepare the Environment: Download and install Oracle VM VirtualBox and verify the Ubuntu Linux ISO image.
- Configure the Virtual Machine: Create a new VM instance with appropriate virtual hardware settings (allocated RAM, CPU cores, video memory, and dynamically allocated VDI disk size).
- Execute the OS Installation: Attach the ISO to the virtual optical drive, boot the VM, complete the Ubuntu installation wizard, and configure user credentials.
- Verify Functionality: Launch Ubuntu Linux, verify kernel/CPU parameters, and enable VirtualBox Guest Additions for seamless screen scaling and shared clipboard integration.
- Explain the modular architecture (Frontend, Middle-end, Backend) and four compilation stages of GCC.
- Install and verify the build-essential toolchain (gcc, g++, make) on Ubuntu Linux.
- Use key GCC command-line flags (-E, -S, -c, -o, -Wall, -v) to inspect intermediate build artifacts (.i, .s, .o).
- Inspect and manually update Access, Modify, and Change timestamps using stat and touch.
- Write and execute a Makefile with dependency rules and a clean target to automate multi-file C builds.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-01_Summary.txt`](Lab-01_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`install_gcc.sh`](install_gcc.sh) | Install and verify the GCC toolchain (build-essential) |
| [`File1.c`](File1.c) | First C program compiled with gcc / run as ./a.out |
| [`gcc_stages.sh`](gcc_stages.sh) | The four GCC stages (-E, -S, -c, -o) on File1.c plus -Wall / -g |
| [`timestamps.sh`](timestamps.sh) | atime / mtime / ctime with stat and touch |
| [`makefile_project/`](makefile_project/) | Multi-file C project (calc.h, add.c, sub.c, mul.c, main.c) automated with a Makefile |
| [`screenshots/`](screenshots/) | 23 execution screenshots (Figures 1.1 - 1.23) |

## How to run

```bash
cd "Labs/Lab-01-Linux-GCC-Makefile"

# Part B.1 - install the toolchain (Ubuntu)
bash install_gcc.sh

# Part B.2 - compile & run the first program
gcc File1.c && ./a.out
bash gcc_stages.sh            # shows the four stages (-E, -S, -c, -o)

# Part B.3 - timestamps
bash timestamps.sh

# Part B.4 - multi-file project with a Makefile
cd makefile_project
make                          # builds test.exe
./test.exe
make clean
```

## Result

Ubuntu Linux (64-bit) was successfully installed, configured, and verified inside Oracle VM VirtualBox. Post-installation terminal checks confirmed the active Linux kernel, virtualized CPU cores, and loaded VirtualBox Guest Additions kernel module (vboxguest).

The GCC compiler toolchain was verified, all four compilation stages were inspected, C programs were compiled and executed, file timestamps were modified via touch and verified with stat, and a multi-file C project was automated successfully using a GNU Makefile.

## Viva-Voce / Conceptual Review Questions

**Q1. What is the difference between Dynamically Allocated and Fixed Size virtual hard disks?**  
**Ans:** A dynamically allocated VDI file starts small and grows on the host disk only as data is written inside the VM (up to its configured limit), whereas a fixed-size disk reserves the entire capacity on the host immediately.

**Q2. Why is VirtualBox Guest Additions installed after OS setup?**  
**Ans:** Guest Additions installs specialized guest device drivers that enable automatic display resolution resizing, seamless mouse pointer integration, shared folders, and bidirectional host-guest clipboard sharing.

**Q3. What is the role of the Linux kernel?**  
**Ans:** The kernel is the core of the operating system that mediates access between user-space applications and physical/virtual hardware, managing CPU scheduling, memory, filesystems, and I/O devices.

**Q4. Why does make rely on file timestamps?**  
**Ans:** Make compares the modification timestamp (mtime) of each target against its prerequisite files; it only rebuilds targets whose dependencies are newer, saving compilation time in large projects.

**Q5. What happens when you change atime or mtime using touch?**  
**Ans:** Linux automatically updates the ctime (Change timestamp) to the current system time because the file's inode metadata was modified.

**Q6. What is the difference between gcc -c and gcc -o?**  
**Ans:** gcc -c compiles and assembles a source file into an object file (.o) without linking, whereas gcc -o specifies the output filename for the linked executable.

## Execution & Output Screenshots

**Figure 1.1:** Creating a New Virtual Machine (Name and Operating System Selection)

![Figure 1.1](screenshots/figure-1-1.png)

**Figure 1.2:** Allocating Memory (RAM) Size in VirtualBox

![Figure 1.2](screenshots/figure-1-2.png)

**Figure 1.3:** Selecting 'Create a virtual hard disk now'

![Figure 1.3](screenshots/figure-1-3.png)

**Figure 1.4:** Choosing Dynamically Allocated Storage on Physical Hard Disk

![Figure 1.4](screenshots/figure-1-4.png)

**Figure 1.5:** Configuring Virtual Hard Disk File Location and Size

![Figure 1.5](screenshots/figure-1-5.png)

**Figure 1.6:** Configuring Processor Cores and Execution Cap under VM Settings

![Figure 1.6](screenshots/figure-1-6.png)

**Figure 1.7:** Oracle VM VirtualBox Manager Displaying Running Ubuntu Linux Virtual Machine

![Figure 1.7](screenshots/figure-1-7.png)

**Figure 1.8:** Verifying Ubuntu OS Release, Kernel Version, Virtual CPUs, and Guest Additions Module

![Figure 1.8](screenshots/figure-1-8.png)

**Figure 1.9:** Updating Ubuntu APT Package Index (sudo apt update)

![Figure 1.9](screenshots/figure-1-9.png)

**Figure 1.10:** Installing the build-essential Package (gcc, g++, make)

![Figure 1.10](screenshots/figure-1-10.png)

**Figure 1.11:** Verifying GCC Compiler Version Output

![Figure 1.11](screenshots/figure-1-11.png)

**Figure 1.12:** Inspecting Detailed GCC Build Configuration with gcc --version and gcc -v

![Figure 1.12](screenshots/figure-1-12.png)

**Figure 1.13:** Writing C Source Code in GNU Nano Editor (File1.c)

![Figure 1.13](screenshots/figure-1-13.png)

**Figure 1.14:** Compiling File1.c with GCC and Executing ./a.out

![Figure 1.14](screenshots/figure-1-14.png)

**Figure 1.15:** Creating, Compiling, and Running hello.c via vi and GCC

![Figure 1.15](screenshots/figure-1-15.png)

**Figure 1.16:** Stepping Through GCC Compilation Stages (-E, -S, -c, -o) and Checking Exit Status

![Figure 1.16](screenshots/figure-1-16.png)

**Figure 1.17:** Inspecting and Modifying Access & Modify Timestamps of File2.txt using stat and touch

![Figure 1.17](screenshots/figure-1-17.png)

**Figure 1.18:** Checking File Listing Timestamps with ls -lu, ls -l, ls -lc, and stat

![Figure 1.18](screenshots/figure-1-18.png)

**Figure 1.19:** Modifying Timestamps on g4.txt and Performing File/Directory Cleanup

![Figure 1.19](screenshots/figure-1-19.png)

**Figure 1.20:** Creating Modular C Source Files and Header File (main.c, add.c, sub.c, mul.c, calc.h)

![Figure 1.20](screenshots/figure-1-20.png)

**Figure 1.21:** Creating the Makefile and Invoking make

![Figure 1.21](screenshots/figure-1-21.png)

**Figure 1.22:** Complete Makefile Build, Program Execution (./test.exe), and Cleanup (make clean)

![Figure 1.22](screenshots/figure-1-22.png)

**Figure 1.23:** Enabling Compiler Warnings (-Wall) and Debug Symbols (-g) on warn_demo.c

![Figure 1.23](screenshots/figure-1-23.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 1.1**

  ![Figure 1.1](screenshots/fig-01-01.png)

- **Figure 1.2**

  ![Figure 1.2](screenshots/fig-01-02.png)

- **Figure 1.3**

  ![Figure 1.3](screenshots/fig-01-03.png)

- **Figure 1.4**

  ![Figure 1.4](screenshots/fig-01-04.png)

- **Figure 1.5**

  ![Figure 1.5](screenshots/fig-01-05.png)

- **Figure 1.6**

  ![Figure 1.6](screenshots/fig-01-06.png)

- **Figure 1.7**

  ![Figure 1.7](screenshots/fig-01-07.png)

- **Figure 1.8**

  ![Figure 1.8](screenshots/fig-01-08.png)

- **Figure 1.9**

  ![Figure 1.9](screenshots/fig-01-09.png)

- **Figure 1.10**

  ![Figure 1.10](screenshots/fig-01-10.png)

- **Figure 1.11**

  ![Figure 1.11](screenshots/fig-01-11.png)

- **Figure 1.12**

  ![Figure 1.12](screenshots/fig-01-12.png)

- **Figure 1.13**

  ![Figure 1.13](screenshots/fig-01-13.png)

- **Figure 1.14**

  ![Figure 1.14](screenshots/fig-01-14.png)

- **Figure 1.15**

  ![Figure 1.15](screenshots/fig-01-15.png)

- **Figure 1.16**

  ![Figure 1.16](screenshots/fig-01-16.png)

- **Figure 1.17**

  ![Figure 1.17](screenshots/fig-01-17.png)

- **Figure 1.18**

  ![Figure 1.18](screenshots/fig-01-18.png)

- **Figure 1.19**

  ![Figure 1.19](screenshots/fig-01-19.png)

- **Figure 1.20**

  ![Figure 1.20](screenshots/fig-01-20.png)

- **Figure 1.21**

  ![Figure 1.21](screenshots/fig-01-21.png)

- **Figure 1.22**

  ![Figure 1.22](screenshots/fig-01-22.png)

