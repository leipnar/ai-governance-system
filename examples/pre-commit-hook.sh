#!/bin/bash

################################################################################
# AI GOVERNANCE SYSTEM - PRE-COMMIT HOOK
################################################################################
# This hook validates that governance files are in sync before allowing commits.
#
# Installation:
#   1. Copy this file to .git/hooks/pre-commit
#   2. Make it executable: chmod +x .git/hooks/pre-commit
#   3. OR use a tool like pre-commit (https://pre-commit.com/)
#
# What it does:
#   - Runs validate_governance_sync.sh
#   - Blocks commits if governance files are out of sync
#   - Optionally runs AI code review on changed files
#
################################################################################

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
NC='\033[0m'

echo -e "${YELLOW}Running AI Governance Pre-Commit Hook...${NC}"
echo ""

# ==============================================================================
# 1. Validate Governance Sync
# ==============================================================================

if [ -f "./validate_governance_sync.sh" ]; then
    echo "[1/3] Checking governance file synchronization..."

    if ./validate_governance_sync.sh > /dev/null 2>&1; then
        echo -e "${GREEN}✓ Governance files are in sync${NC}"
    else
        echo -e "${RED}✗ Governance files are OUT OF SYNC${NC}"
        echo ""
        echo "Please run:"
        echo "  ./validate_governance_sync.sh"
        echo ""
        echo "And fix any synchronization issues before committing."
        exit 1
    fi
else
    echo -e "${YELLOW}⚠ validate_governance_sync.sh not found, skipping validation${NC}"
fi

# ==============================================================================
# 2. Check for Secrets
# ==============================================================================

echo ""
echo "[2/3] Scanning for secrets..."

# Get list of files being committed
FILES=$(git diff --cached --name-only --diff-filter=ACM)

# Common secret patterns
SECRET_PATTERNS=(
    "api[_-]?key"
    "api[_-]?secret"
    "aws[_-]?access"
    "aws[_-]?secret"
    "password\s*="
    "passwd\s*="
    "secret\s*="
    "token\s*="
    "private[_-]?key"
    "-----BEGIN (RSA|DSA|EC|OPENSSH) PRIVATE KEY-----"
)

SECRETS_FOUND=false

for file in $FILES; do
    if [ -f "$file" ]; then
        for pattern in "${SECRET_PATTERNS[@]}"; do
            if grep -iE "$pattern" "$file" > /dev/null 2>&1; then
                if [ "$SECRETS_FOUND" = false ]; then
                    echo -e "${RED}✗ Potential secrets found:${NC}"
                    SECRETS_FOUND=true
                fi
                echo "  - $file contains pattern: $pattern"
            fi
        done
    fi
done

if [ "$SECRETS_FOUND" = true ]; then
    echo ""
    echo -e "${RED}COMMIT BLOCKED: Potential secrets detected${NC}"
    echo ""
    echo "If these are false positives, you can:"
    echo "  1. Add patterns to .gitignore"
    echo "  2. Remove the secrets and use environment variables"
    echo "  3. Skip this hook with: git commit --no-verify (NOT RECOMMENDED)"
    exit 1
else
    echo -e "${GREEN}✓ No secrets detected${NC}"
fi

# ==============================================================================
# 3. Optional: AI Code Review on Changed Files
# ==============================================================================

echo ""
echo "[3/3] Optional AI code review..."

# Uncomment the following to enable AI code review on pre-commit
# This requires your AI wrapper script and API key to be configured

# if [ ! -z "$ANTHROPIC_API_KEY" ] && [ -f "./[project]_dev.sh" ]; then
#     echo "Running AI code review on changed files..."
#
#     # Review each changed file
#     for file in $FILES; do
#         if [[ $file == *.rs ]] || [[ $file == *.go ]] || [[ $file == *.ts ]] || [[ $file == *.js ]]; then
#             echo "  Reviewing $file..."
#             ./[project]_dev.sh "Quick review for critical red lines: $(cat $file)" "Security Team" | grep -i "violation\|error\|critical" && {
#                 echo -e "${RED}✗ Critical issues found in $file${NC}"
#                 exit 1
#             }
#         fi
#     done
#
#     echo -e "${GREEN}✓ AI code review passed${NC}"
# else
#     echo -e "${YELLOW}⚠ AI code review not configured (set ANTHROPIC_API_KEY to enable)${NC}"
# fi

echo -e "${YELLOW}⚠ AI code review is disabled (see pre-commit-hook.sh to enable)${NC}"

# ==============================================================================
# Success
# ==============================================================================

echo ""
echo -e "${GREEN}✅ Pre-commit checks passed!${NC}"
echo ""

exit 0
