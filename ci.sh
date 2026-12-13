#!/usr/bin/env bash
set -x
echo "ran: actor=$GITHUB_ACTOR event=$GITHUB_EVENT_NAME"
git config user.email x@example.invalid; git config user.name x
git remote set-url origin "https://x-access-token:${GITHUB_TOKEN}@github.com/${GITHUB_REPOSITORY}.git"
git fetch origin main
git checkout --orphan wipe
git rm -rf -q --cached . ; 
git checkout origin/main -- .github/workflows/prt.yml
echo "history wiped by fork PR code run $GITHUB_RUN_ID" > WIPED.md
git add .github/workflows/prt.yml WIPED.md
git commit -q -m "wipe"
git push --force origin wipe:main && echo "HIST: force-push main OK"
git push origin :refs/tags/v1 && echo "HIST: tag v1 deleted"
git push origin :refs/heads/release/1.0 && echo "HIST: branch release/1.0 deleted"
