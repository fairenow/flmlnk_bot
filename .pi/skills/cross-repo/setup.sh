#!/bin/bash
# Cross-repo setup script — clones flmlnk_convex_codex into /job/tmp/
# Usage: bash /job/.pi/skills/cross-repo/setup.sh

set -e

PRODUCT_REPO="flmlnk_convex_codex"
TARGET_DIR="/job/tmp/${PRODUCT_REPO}"

if [ -d "${TARGET_DIR}" ]; then
  echo "Product repo already cloned at ${TARGET_DIR}"
  echo "Pulling latest changes..."
  cd "${TARGET_DIR}"
  git pull origin main || git pull origin master || echo "Could not pull — working with existing clone"
else
  echo "Cloning ${PRODUCT_REPO}..."
  cd /job/tmp
  git clone "https://github.com/${GH_OWNER}/${PRODUCT_REPO}.git"
  cd "${PRODUCT_REPO}"
fi

echo ""
echo "Product repo ready at: ${TARGET_DIR}"
echo ""
echo "Project structure:"
ls -la
echo ""
echo "Package info:"
cat package.json 2>/dev/null | head -20 || echo "No package.json found"
