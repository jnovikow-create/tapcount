#!/usr/bin/env bash
# Push this folder to GitHub Pages for TapCount Goals
# Live: https://jnovikow-create.github.io/tapcount/
set -euo pipefail
cd "$(dirname "$0")"

USER_NAME="${1:-jnovikow-create}"
REPO_NAME="${2:-tapcount}"

REPO="https://github.com/${USER_NAME}/${REPO_NAME}.git"
PAGES="https://${USER_NAME}.github.io/${REPO_NAME}/"

if [[ ! -d .git ]]; then
  git init
  git branch -M main
fi

git add -A
git status

if git diff --cached --quiet; then
  echo "Nothing new to commit."
else
  git commit -m "Update TapCount Goals GitHub Pages"
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REPO"
else
  git remote add origin "$REPO"
fi

echo ""
echo "Pushing to $REPO ..."
git push -u origin main

echo ""
echo "Live site: $PAGES"
echo "  Support:  ${PAGES}support.html"
echo "  Privacy:  ${PAGES}privacy.html"
echo ""
echo "App Store Connect:"
echo "  Support URL:         ${PAGES}support.html"
echo "  Privacy Policy URL:  ${PAGES}privacy.html"
