#!/usr/bin/env bash
# ------------------------------------------------------------------
# OPTIONAL - gcloud CLI equivalent of the console steps (not part of the original lab)
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# The lab itself used the Google Cloud Console. This is only a convenience reference.
# ------------------------------------------------------------------

gcloud compute instances create cloud-lab-vm \
  --zone=us-central1-a \
  --machine-type=e2-micro \
  --image-family=ubuntu-2204-lts --image-project=ubuntu-os-cloud \
  --boot-disk-size=10GB --boot-disk-type=pd-standard
