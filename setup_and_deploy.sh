#!/usr/bin/env bash
# ============================================================================
# setup_and_deploy.sh - Automated Static Website Deployment via GitHub Pages
# ============================================================================
# Zero-cost infrastructure relying entirely on GitHub Actions and Pages.
# No AWS required.
# ----------------------------------------------------------------------------

set -euo pipefail

# ============================================================================
# CONFIGURABLE VARIABLES
# ============================================================================
GITHUB_USERNAME="abhishek-dev302"
REPO_NAME="devops-auto-deploy-pages"
REPO_FULL="${GITHUB_USERNAME}/${REPO_NAME}"
REPO_URL="https://github.com/${REPO_FULL}.git"
PAGES_URL="https://${GITHUB_USERNAME}.github.io/${REPO_NAME}/"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

info() { echo -e "${CYAN}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
fail() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

echo "=========================================================================="
echo " Starting DevOps Automation: GitHub Pages + GitHub Actions"
echo "=========================================================================="

# ============================================================================
# PRE-FLIGHT CHECKS
# ============================================================================
info "Running pre-flight checks..."
command -v git >/dev/null 2>&1 || fail "Git is not installed."
success "Pre-flight checks passed."

# ============================================================================
# GITHUB AUTOMATION: INIT & COMMIT
# ============================================================================
info "Initializing local Git repository..."
rm -rf .git
git init --quiet
git branch -M main

info "Creating initial commit..."
git add .
git commit -m "feat: automated deployment with GitHub Pages natively" --quiet

echo "=========================================================================="
success "LOCAL REPOSITORY PREPARED!"
echo "=========================================================================="
echo -e "Because the GitHub CLI is not installed, you just need to link your repo manually."
echo -e "1. Go to https://github.com/new and create an empty repository named: ${CYAN}${REPO_NAME}${NC}"
echo -e "2. Copy the remote URL and run:"
echo -e "   ${YELLOW}git remote add origin https://github.com/${REPO_FULL}.git${NC}"
echo -e "   ${YELLOW}git push -u origin main${NC}"
echo "=========================================================================="
echo "Once pushed, GitHub Actions will automatically deploy your site!"
