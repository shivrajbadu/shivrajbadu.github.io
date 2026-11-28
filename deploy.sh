#!/usr/bin/env bash
set -e

run_deploy() {
  # 1. Ensure we are on main
  git checkout main

  # 2. Check if there are changes to commit in main
  if git status --porcelain | grep -q .; then
    # Get commit message from script argument or ask interactively
    COMMIT_MSG="$1"
    if [ -z "$COMMIT_MSG" ]; then
      read -r -p "Enter commit message for main: " COMMIT_MSG
    fi

    if [ -z "$COMMIT_MSG" ]; then
      echo " Error: Commit message cannot be empty."
      exit 1
    fi

    # Stage and commit md files/changes on main
    echo "==> Staging and committing to main..."
    git add .
    git commit -m "$COMMIT_MSG"
    echo "==> Pushing to origin main..."
    git push origin main
  else
    echo "==> No new changes to commit on main."
    COMMIT_MSG="Site rebuild"
  fi

  # 3. Build the Jekyll site
  echo "==> Building Jekyll site..."
  bundle exec jekyll build

  # 4. Switch to gh-pages and pull latest updates
  echo "==> Switching to gh-pages..."
  git checkout gh-pages
  git pull origin gh-pages --rebase

  # 5. Sync _site/ content to root and clean up
  echo "==> Syncing build content to gh-pages..."
  rsync -a _site/ .
  rm -rf _site/

  # 6. Commit and push to gh-pages with a relevant message
  echo "==> Committing and pushing to gh-pages..."
  git add .
  if git diff-index --quiet HEAD --; then
    echo "No content changes detected on gh-pages."
  else
    git commit -m "Deploy: $COMMIT_MSG"
    git push origin gh-pages
  fi

  # 7. Return to main
  echo "==> Returning to main..."
  git checkout main

  echo " Successfully committed to main and deployed to gh-pages!"
}

run_deploy "$@"
