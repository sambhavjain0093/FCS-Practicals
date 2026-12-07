#!/usr/bin/env bash
# ------------------------------------------------------------------
# Program 7 - Fundamental Git operations
# Fundamentals of Computer Science (26CSE0107) - Chitkara University
# Author : Sambhav Jain | Roll No: 2610990093 | Group: G9
# Commands reproduced from the practical file. Run step by step (some commands are interactive).
# ------------------------------------------------------------------

# 1. Global configuration
git config --global user.name "Sambhav Jain"
git config --global user.email "sambhavjain0093@users.noreply.github.com"
git config --global init.defaultBranch main
git config --list

# 2. Repository initialization & first commit
mkdir ~/git_demo && cd ~/git_demo
git init
echo "# Git Fundamentals Demo" > README.md
echo "console.log('Hello Git');" > app.js
git status
git add .
git commit -m "Initial commit: Add README.md and app.js"

# 3. Iterative modification, diff & history inspection
echo "This lab covers basic Git operations." >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"
git log --oneline
git log --stat
git log --graph --oneline --decorate --all
