#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 7 - Branching & fast-forward merge extension
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands compiled from the documented procedure/figures of the practical file.
# ------------------------------------------------------------------

cd ~/git_demo
git checkout -b feature-branch            # create and switch to a feature branch
echo "Feature work" >> README.md
git add README.md
git commit -m "feat: Add feature note"
git checkout main
git merge feature-branch                  # fast-forward merge into main
git log --graph --oneline --decorate --all
