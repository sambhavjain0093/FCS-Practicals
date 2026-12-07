#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 9 - GitHub repository creation & synchronisation
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# Step 1 (manual): create an EMPTY repo named github-sync-demo on github.com and copy its HTTPS URL.
# ------------------------------------------------------------------

# Step 2: Initialize local repository and push to GitHub
mkdir ~/github-sync-demo && cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add . && git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/sambhavjain0093/github-sync-demo.git
git remote -v
git push -u origin main

# Step 3: Clone into a secondary workspace, modify, and push
cd ~
git clone https://github.com/sambhavjain0093/github-sync-demo.git cloned_project
cd ~/cloned_project
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

# Step 4: Synchronize updates back to primary workspace
cd ~/github-sync-demo
git pull origin main
cat README.md
git log --oneline
git fetch origin && git remote show origin

# Extra checks used in the screenshots
git status -sb
