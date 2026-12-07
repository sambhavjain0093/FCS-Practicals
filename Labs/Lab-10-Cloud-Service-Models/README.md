# Program 10: Cloud Computing Service Models: IaaS, PaaS, SaaS

> **Course:** Fundamentals of Computer Science (26CSE0107) &nbsp;|&nbsp; **Student:** Sambhav Jain (2610990093) &nbsp;|&nbsp; **Group:** G9  
> **Submitted to:** Dr. Sunil Gupta, Associate Professor &nbsp;|&nbsp; **Practical file page:** 55 &nbsp;|&nbsp; **Course Outcome(s):** CO5


[![Details](https://img.shields.io/badge/Details-full%20write--up-1f6feb?style=for-the-badge)](Lab-10_Summary.txt) [![Screenshots](https://img.shields.io/badge/Screenshots-2%20images-8250df?style=for-the-badge)](#execution--output-screenshots) [![Run](https://img.shields.io/badge/Run-how%20to-2ea44f?style=for-the-badge)](#how-to-run) [![Viva](https://img.shields.io/badge/Viva-questions-bf8700?style=for-the-badge)](#viva-voce--conceptual-review-questions) [![Master](https://img.shields.io/badge/Master-README-6e7781?style=for-the-badge)](../../README.md)

**Full title:** Cloud Computing Service Models: IaaS, PaaS, and SaaS

## Aim / Objective

To understand the fundamental concepts and shared-responsibility boundaries of Cloud Computing service models - Infrastructure as a Service (IaaS), Platform as a Service (PaaS), and Software as a Service (SaaS) - and perform a hands-on cloud practical on Google Cloud Platform.

## Specific Learning Outcomes

- Differentiate the Service Models: Explain IaaS, PaaS, and SaaS and the shared-responsibility boundary between provider and customer.
- Use IaaS: Create an Ubuntu e2-micro VM on Google Compute Engine and run basic Linux commands over browser SSH.
- Observe PaaS: Inspect a managed Google App Engine environment and note that no OS or server administration is required.
- Use SaaS: Create, auto-save, and share a cloud document in Google Docs without any local installation.

## Contents of this folder

| File / Folder | Description |
|---|---|
| [`Lab-10_Summary.txt`](Lab-10_Summary.txt) | **Complete write-up**: aim, theory, requirements, procedure, tables, observations, result and viva questions |
| [`cloud_vm_commands.sh`](cloud_vm_commands.sh) | IaaS commands on the VM + PaaS (gcloud app describe) observation |
| [`screenshots/`](screenshots/) | 2 execution screenshots (Figures 10.1 - 10.2) |

## How to run

```bash
cd "Labs/Lab-10-Cloud-Service-Models"
# Run on the browser-SSH terminal of your Google Compute Engine VM
bash cloud_vm_commands.sh
```

## Result

An Ubuntu Linux virtual machine (cloud-lab) was successfully provisioned and accessed over the Internet via browser SSH, demonstrating IaaS. Managed application deployment via Google App Engine demonstrated PaaS, and online document editing via Google Docs demonstrated SaaS.

## Viva-Voce / Conceptual Review Questions

**Q1. Which cloud service model gives the user the highest level of OS and network control?**  
**Ans:** IaaS (Infrastructure as a Service) gives full root/administrative control over the virtualized operating system, firewall rules, and installed software.

**Q2. Why do startups often choose PaaS over IaaS for web applications?**  
**Ans:** PaaS eliminates server provisioning, OS security patching, load balancer configuration, and manual scaling, allowing developers to focus purely on writing application code.

**Q3. Give one example each of IaaS, PaaS, and SaaS from Google Cloud / Google Workspace.**  
**Ans:** IaaS: Google Compute Engine; PaaS: Google App Engine; SaaS: Google Docs / Gmail.

## Execution & Output Screenshots

**Figure 10.1:** Verifying Running Compute Engine VM (IaaS) and App Engine Status (PaaS) in Google Cloud Shell

![Figure 10.1](screenshots/figure-10-1.png)

**Figure 10.2:** Executing Linux Commands Inside Google Cloud Ubuntu VM via Browser SSH (IaaS Practical)

![Figure 10.2](screenshots/figure-10-2.png)

---
<sub>Back to the [master README](../../README.md) &nbsp;|&nbsp; Source: practical file of Sambhav Jain (2610990093), Chitkara University, Punjab.</sub>

## Output Screenshots

- **Figure 10.1**

  ![Figure 10.1](screenshots/fig-10-01.png)

- **Figure 10.2**

  ![Figure 10.2](screenshots/fig-10-02.png)

