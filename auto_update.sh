#!/bin/bash

TARGET_DIR=~/iptv-auto
cd $TARGET_DIR || exit

eval $(ssh-agent -s)
ssh-add ~/.ssh/id_rsa

echo "Pulling latest changes from GitHub..."
git stash push --include-untracked
git pull origin main --allow-unrelated-histories --no-rebase
git stash pop 2>/dev/null

echo "Running update.sh to refresh combined.m3u..."
./update.sh

git add combined.m3u update.sh
git commit -m "Auto update combined IPTV playlist" 2>/dev/null || echo "Nothing to commit"
git push origin main

echo "All done! combined.m3u is updated and pushed to GitHub."
