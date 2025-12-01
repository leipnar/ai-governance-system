#!/bin/bash

################################################################################
# Push AI Governance System to GitHub using 1Password CLI
################################################################################
# This script:
# 1. Signs in to 1Password CLI (requires user interaction)
# 2. Retrieves GitHub Personal Access Token
# 3. Creates GitHub repository
# 4. Pushes code to GitHub
#
# Prerequisites:
# - 1Password CLI installed (op)
# - GitHub Personal Access Token stored in 1Password
# - Git repository initialized locally
################################################################################

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "╔══════════════════════════════════════════════════════════════════════════════╗"
echo "║              AI Governance System - GitHub Deployment Script                 ║"
echo "╚══════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Configuration
REPO_NAME="ai-governance-system"
REPO_DESC="A portable, structured governance framework for AI-assisted software development"
GITHUB_USERNAME="${GITHUB_USERNAME:-}" # Set this or it will be prompted

# ==============================================================================
# 1. Check Prerequisites
# ==============================================================================

echo -e "${BLUE}[1/6] Checking prerequisites...${NC}"

# Check if op is installed
if ! command -v op &> /dev/null; then
    echo -e "${RED}ERROR: 1Password CLI (op) is not installed${NC}"
    echo "Install from: https://developer.1password.com/docs/cli/get-started/"
    exit 1
fi
echo -e "  ${GREEN}✓ 1Password CLI found${NC}"

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}ERROR: git is not installed${NC}"
    exit 1
fi
echo -e "  ${GREEN}✓ Git found${NC}"

# Check if in git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${RED}ERROR: Not in a git repository${NC}"
    echo "Run this script from the ai-governance-system directory"
    exit 1
fi
echo -e "  ${GREEN}✓ Git repository detected${NC}"

# ==============================================================================
# 2. Sign in to 1Password
# ==============================================================================

echo ""
echo -e "${BLUE}[2/6] Signing in to 1Password...${NC}"

# Check if already signed in
if op whoami &> /dev/null; then
    echo -e "  ${GREEN}✓ Already signed in to 1Password${NC}"
else
    echo -e "  ${YELLOW}⚠ Not signed in. Please sign in when prompted...${NC}"
    if ! eval $(op signin); then
        echo -e "${RED}ERROR: Failed to sign in to 1Password${NC}"
        exit 1
    fi
    echo -e "  ${GREEN}✓ Signed in successfully${NC}"
fi

# ==============================================================================
# 3. Retrieve GitHub Token from 1Password
# ==============================================================================

echo ""
echo -e "${BLUE}[3/6] Retrieving GitHub credentials from 1Password...${NC}"

# Try to get GitHub token
# Adjust the item name and field as needed based on your 1Password setup
GITHUB_TOKEN=""

# Method 1: Try common field names
for item_name in "GitHub" "GitHub Token" "GitHub Personal Access Token" "github"; do
    echo "  Searching for item: $item_name..."
    if GITHUB_TOKEN=$(op item get "$item_name" --fields password 2>/dev/null); then
        echo -e "  ${GREEN}✓ Found GitHub token in '$item_name'${NC}"
        break
    fi
done

# If still not found, list items and let user choose
if [ -z "$GITHUB_TOKEN" ]; then
    echo -e "  ${YELLOW}Could not auto-detect GitHub token.${NC}"
    echo ""
    echo "Available items in 1Password:"
    op item list --format json | jq -r '.[] | "\(.title) (\(.category))"' | nl
    echo ""
    read -p "Enter the exact name of your GitHub token item: " ITEM_NAME

    GITHUB_TOKEN=$(op item get "$ITEM_NAME" --fields password 2>/dev/null || \
                   op item get "$ITEM_NAME" --fields token 2>/dev/null || \
                   op item get "$ITEM_NAME" --fields credential 2>/dev/null)

    if [ -z "$GITHUB_TOKEN" ]; then
        echo -e "${RED}ERROR: Could not retrieve GitHub token${NC}"
        echo "Make sure the item exists and has a password/token field"
        exit 1
    fi
    echo -e "  ${GREEN}✓ Retrieved GitHub token${NC}"
fi

# Get GitHub username if not set
if [ -z "$GITHUB_USERNAME" ]; then
    read -p "Enter your GitHub username: " GITHUB_USERNAME
fi

echo -e "  ${GREEN}✓ GitHub credentials retrieved${NC}"
echo -e "  Username: ${GITHUB_USERNAME}"

# ==============================================================================
# 4. Create GitHub Repository
# ==============================================================================

echo ""
echo -e "${BLUE}[4/6] Creating GitHub repository...${NC}"

# Check if repository already exists
REPO_CHECK=$(curl -s -H "Authorization: token $GITHUB_TOKEN" \
    "https://api.github.com/repos/${GITHUB_USERNAME}/${REPO_NAME}" | jq -r .name 2>/dev/null)

if [ "$REPO_CHECK" == "$REPO_NAME" ]; then
    echo -e "  ${YELLOW}⚠ Repository already exists${NC}"
    echo ""
    read -p "Repository ${GITHUB_USERNAME}/${REPO_NAME} already exists. Continue anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Aborted."
        exit 1
    fi
else
    # Create the repository
    echo "  Creating repository: ${GITHUB_USERNAME}/${REPO_NAME}"

    CREATE_RESPONSE=$(curl -s -X POST \
        -H "Authorization: token $GITHUB_TOKEN" \
        -H "Accept: application/vnd.github.v3+json" \
        "https://api.github.com/user/repos" \
        -d "{
            \"name\": \"${REPO_NAME}\",
            \"description\": \"${REPO_DESC}\",
            \"homepage\": \"https://github.com/${GITHUB_USERNAME}/${REPO_NAME}\",
            \"private\": false,
            \"has_issues\": true,
            \"has_projects\": false,
            \"has_wiki\": false
        }")

    if echo "$CREATE_RESPONSE" | jq -e .id > /dev/null 2>&1; then
        echo -e "  ${GREEN}✓ Repository created successfully${NC}"
        echo -e "  URL: https://github.com/${GITHUB_USERNAME}/${REPO_NAME}"
    else
        echo -e "${RED}ERROR: Failed to create repository${NC}"
        echo "$CREATE_RESPONSE" | jq .message
        exit 1
    fi
fi

# ==============================================================================
# 5. Add Remote and Push
# ==============================================================================

echo ""
echo -e "${BLUE}[5/6] Pushing to GitHub...${NC}"

# Add remote if not exists
if git remote get-url origin &> /dev/null; then
    echo "  Updating existing remote..."
    git remote set-url origin "https://${GITHUB_TOKEN}@github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"
else
    echo "  Adding remote..."
    git remote add origin "https://${GITHUB_TOKEN}@github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"
fi
echo -e "  ${GREEN}✓ Remote configured${NC}"

# Push to GitHub
echo "  Pushing to main branch..."
if git push -u origin main; then
    echo -e "  ${GREEN}✓ Successfully pushed to GitHub${NC}"
else
    echo -e "${RED}ERROR: Failed to push to GitHub${NC}"
    exit 1
fi

# ==============================================================================
# 6. Create Release Tag
# ==============================================================================

echo ""
echo -e "${BLUE}[6/6] Creating release tag...${NC}"

# Create and push tag
git tag -a v1.0.0 -m "Initial release: AI Governance System v1.0.0" 2>/dev/null || echo "Tag already exists"
git push origin v1.0.0 2>/dev/null || echo "Tag already pushed"
echo -e "  ${GREEN}✓ Release tag created${NC}"

# ==============================================================================
# Success!
# ==============================================================================

echo ""
echo "════════════════════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✅ SUCCESS! Repository deployed to GitHub${NC}"
echo "════════════════════════════════════════════════════════════════════════════════"
echo ""
echo -e "Repository URL: ${BLUE}https://github.com/${GITHUB_USERNAME}/${REPO_NAME}${NC}"
echo ""
echo "Next steps:"
echo "  1. Visit your repository on GitHub"
echo "  2. Add topics/tags for discoverability"
echo "  3. Enable GitHub Discussions (optional)"
echo "  4. Create a release from the v1.0.0 tag"
echo "  5. Share your repository!"
echo ""
echo "════════════════════════════════════════════════════════════════════════════════"

# Clean up token from git config
git remote set-url origin "https://github.com/${GITHUB_USERNAME}/${REPO_NAME}.git"
echo -e "${GREEN}✓ Cleaned up credentials from git config${NC}"
echo ""
