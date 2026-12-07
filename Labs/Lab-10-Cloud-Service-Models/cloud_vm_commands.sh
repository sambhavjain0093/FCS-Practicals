#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 10 - Commands executed on the Compute Engine VM (IaaS)
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

# Run these inside the browser SSH terminal of the VM "cloud-lab" (Ubuntu 22.04, e2-micro)
pwd
ls
mkdir cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt
ls -l

# PaaS observation (run in Google Cloud Shell)
# gcloud app describe
