#!/bin/bash
REPOS=(
  ~/Developer/dan-short/ezhomesteading/backend
  ~/Developer/dan-short/ezhomesteading/native
  ~/Developer/dan-short/ezhomesteading/web
)

for repo in "${REPOS[@]}"; do
  echo "Pulling updates in $repo"
  cd "$repo"
  git add .
  git commit -m "merging"
  git stash
  git checkout main
  git config pull.rebase false  
  git checkout short-staging
  git merge origin main
done
