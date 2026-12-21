#!/bin/zsh
# Copy the latest dashboard into this GitHub Pages repo and push it.
# Run after every edit of ../BIJ-market-dashboard.html (the Monday task does this too).
set -e
cd "$(dirname "$0")"
cp ../BIJ-market-dashboard.html index.html
if git diff --quiet -- index.html; then
  echo "index.html unchanged — nothing to publish"
  exit 0
fi
git add index.html
git commit -q -m "Market dashboard update $(date +%Y-%m-%d)"
git push -q origin main
echo "Published to GitHub Pages (allow ~1 minute for the site to rebuild)"
