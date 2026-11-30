#!/usr/bin/env bash
# Deploy the dashboard (SPEC 9c): push ONLY the site/ folder to the public
# "dashboard" repo, branch main, which GitHub Pages serves at
# https://bvensk-srg.github.io/scandi-routes-dashboard/
#
# This script commits nothing. git subtree only sends what is already
# committed in site/, so commit your site changes first.
set -euo pipefail
cd "$(dirname "$0")"

# Stop if site/ has uncommitted changes (they would silently not be deployed)
if [ -n "$(git status --porcelain -- site)" ]; then
  echo "site/ has uncommitted changes. Commit them first, then run ./deploy.sh again:"
  git status --short -- site
  exit 1
fi

# Push the history of site/ (as the repo root) to dashboard/main
git subtree push --prefix site dashboard main

echo "Deployed. Live in a minute or two at https://bvensk-srg.github.io/scandi-routes-dashboard/"
