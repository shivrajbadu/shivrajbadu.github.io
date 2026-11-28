#!/usr/bin/env bash
set -e # Abort script if any command fails

run_deploy() {
  # 1. Ensure we are on main and push posts
  git checkout main
  git push origin main

  # 2. Build the site
  echo "==> Building Jekyll site..."
  bundle exec jekyll build

  # 3. Switch to gh-pages branch
  echo "==> Switching to gh-pages..."
  git checkout gh-pages

  # 4. Sync _site/ content to root
  echo "==> Syncing content..."
  rsync -a _site/ .

  # 5. Clean up _site/
  rm -rf _site/

  # 6. Commit and push gh-pages
  echo "==> Committing and pushing to gh-pages..."
  git add .
  git commit -m "Update site content"
  git push origin gh-pages

  # 7. Return to main
  echo "==> Returning to main..."
  git checkout main

  echo " Done! Successfully deployed to gh-pages and switched back to main."
}

# Run the function (entirely loaded in memory)
run_deploy