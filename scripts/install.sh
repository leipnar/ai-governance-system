#!/bin/bash

################################################################################
# AI GOVERNANCE SYSTEM - INSTALLATION SCRIPT
################################################################################
# This script installs the AI governance system into your project.
#
# Usage:
#   ./install.sh [project_name] [project_directory]
#
# Example:
#   ./install.sh myproject /home/user/projects/myproject
#
################################################################################

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PROJECT_NAME="$1"
PROJECT_DIR="${2:-.}"  # Default to current directory if not specified
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$(dirname "$SCRIPT_DIR")/templates"

echo "╔══════════════════════════════════════════════════════════════════════════════╗"
echo "║              AI GOVERNANCE SYSTEM - INSTALLATION WIZARD                      ║"
echo "╚══════════════════════════════════════════════════════════════════════════════╝"
echo ""

# Validate inputs
if [ -z "$PROJECT_NAME" ]; then
    echo -e "${RED}Error: Project name not specified${NC}"
    echo ""
    echo "Usage: $0 [project_name] [project_directory]"
    echo ""
    echo "Example:"
    echo "  $0 myproject /home/user/projects/myproject"
    echo "  $0 myproject .  # Install in current directory"
    exit 1
fi

if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${RED}Error: Project directory does not exist: $PROJECT_DIR${NC}"
    exit 1
fi

echo -e "${BLUE}Installation Configuration:${NC}"
echo "  Project Name:      $PROJECT_NAME"
echo "  Project Directory: $(cd "$PROJECT_DIR" && pwd)"
echo "  Template Directory: $TEMPLATE_DIR"
echo ""

# Confirm installation
read -p "$(echo -e ${YELLOW}Proceed with installation? [y/N]: ${NC})" -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 1
fi

echo ""
echo -e "${BLUE}[1/6] Checking prerequisites...${NC}"

# Check for required commands
REQUIRED_COMMANDS=("sed" "cp" "chmod" "xmllint")
for cmd in "${REQUIRED_COMMANDS[@]}"; do
    if ! command -v "$cmd" &> /dev/null; then
        echo -e "${YELLOW}Warning: $cmd not found (optional but recommended)${NC}"
    else
        echo -e "  ✓ $cmd found"
    fi
done

echo ""
echo -e "${BLUE}[2/6] Creating governance files...${NC}"

# Navigate to project directory
cd "$PROJECT_DIR"

# Copy and customize system_prompt.xml
if [ -f "${PROJECT_NAME}_system_prompt.xml" ]; then
    echo -e "${YELLOW}  ⚠ ${PROJECT_NAME}_system_prompt.xml already exists, creating backup${NC}"
    cp "${PROJECT_NAME}_system_prompt.xml" "${PROJECT_NAME}_system_prompt.xml.backup"
fi

echo "  Creating ${PROJECT_NAME}_system_prompt.xml..."
cp "$TEMPLATE_DIR/system_prompt_template.xml" "${PROJECT_NAME}_system_prompt.xml"

# Replace placeholders
sed -i "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "${PROJECT_NAME}_system_prompt.xml" 2>/dev/null || \
    sed -i '' "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "${PROJECT_NAME}_system_prompt.xml"

sed -i "s|\[/path/to/project\]|$(pwd)|g" "${PROJECT_NAME}_system_prompt.xml" 2>/dev/null || \
    sed -i '' "s|\[/path/to/project\]|$(pwd)|g" "${PROJECT_NAME}_system_prompt.xml"

sed -i "s/\[YYYY-MM-DD\]/$(date +%Y-%m-%d)/g" "${PROJECT_NAME}_system_prompt.xml" 2>/dev/null || \
    sed -i '' "s/\[YYYY-MM-DD\]/$(date +%Y-%m-%d)/g" "${PROJECT_NAME}_system_prompt.xml"

echo -e "  ${GREEN}✓ ${PROJECT_NAME}_system_prompt.xml created${NC}"

# Copy and customize CLAUDE.md
if [ -f "CLAUDE.md" ]; then
    echo -e "${YELLOW}  ⚠ CLAUDE.md already exists, creating backup${NC}"
    cp "CLAUDE.md" "CLAUDE.md.backup"
fi

echo "  Creating CLAUDE.md..."
cp "$TEMPLATE_DIR/CLAUDE_template.md" "CLAUDE.md"

# Replace placeholders in CLAUDE.md
sed -i "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "CLAUDE.md" 2>/dev/null || \
    sed -i '' "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "CLAUDE.md"

sed -i "s/\[project\]/$PROJECT_NAME/g" "CLAUDE.md" 2>/dev/null || \
    sed -i '' "s/\[project\]/$PROJECT_NAME/g" "CLAUDE.md"

sed -i "s|\[/path/to/project\]|$(pwd)|g" "CLAUDE.md" 2>/dev/null || \
    sed -i '' "s|\[/path/to/project\]|$(pwd)|g" "CLAUDE.md"

sed -i "s/\[YYYY-MM-DD\]/$(date +%Y-%m-%d)/g" "CLAUDE.md" 2>/dev/null || \
    sed -i '' "s/\[YYYY-MM-DD\]/$(date +%Y-%m-%d)/g" "CLAUDE.md"

echo -e "  ${GREEN}✓ CLAUDE.md created${NC}"

echo ""
echo -e "${BLUE}[3/6] Creating wrapper script...${NC}"

# Copy and customize wrapper script
if [ -f "${PROJECT_NAME}_dev.sh" ]; then
    echo -e "${YELLOW}  ⚠ ${PROJECT_NAME}_dev.sh already exists, creating backup${NC}"
    cp "${PROJECT_NAME}_dev.sh" "${PROJECT_NAME}_dev.sh.backup"
fi

echo "  Creating ${PROJECT_NAME}_dev.sh..."
cp "$TEMPLATE_DIR/dev_wrapper_template.sh" "${PROJECT_NAME}_dev.sh"

# Replace placeholders
sed -i "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "${PROJECT_NAME}_dev.sh" 2>/dev/null || \
    sed -i '' "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "${PROJECT_NAME}_dev.sh"

sed -i "s/\[project\]/$PROJECT_NAME/g" "${PROJECT_NAME}_dev.sh" 2>/dev/null || \
    sed -i '' "s/\[project\]/$PROJECT_NAME/g" "${PROJECT_NAME}_dev.sh"

chmod +x "${PROJECT_NAME}_dev.sh"

echo -e "  ${GREEN}✓ ${PROJECT_NAME}_dev.sh created and made executable${NC}"

echo ""
echo -e "${BLUE}[4/6] Installing validation script...${NC}"

if [ -f "validate_governance_sync.sh" ]; then
    echo -e "${YELLOW}  ⚠ validate_governance_sync.sh already exists, creating backup${NC}"
    cp "validate_governance_sync.sh" "validate_governance_sync.sh.backup"
fi

echo "  Creating validate_governance_sync.sh..."
cp "$SCRIPT_DIR/validate_governance_sync.sh" "validate_governance_sync.sh"

# Update script to use project-specific filenames
sed -i "s/nexus_system_prompt.xml/${PROJECT_NAME}_system_prompt.xml/g" "validate_governance_sync.sh" 2>/dev/null || \
    sed -i '' "s/nexus_system_prompt.xml/${PROJECT_NAME}_system_prompt.xml/g" "validate_governance_sync.sh"

chmod +x "validate_governance_sync.sh"

echo -e "  ${GREEN}✓ validate_governance_sync.sh created and made executable${NC}"

echo ""
echo -e "${BLUE}[5/6] Validating XML structure...${NC}"

if command -v xmllint &> /dev/null; then
    if xmllint --noout "${PROJECT_NAME}_system_prompt.xml" 2>/dev/null; then
        echo -e "  ${GREEN}✓ XML is well-formed${NC}"
    else
        echo -e "  ${RED}✗ XML validation failed - please check the file${NC}"
    fi
else
    echo -e "  ${YELLOW}⚠ xmllint not available, skipping XML validation${NC}"
fi

echo ""
echo -e "${BLUE}[6/6] Creating .gitignore entries...${NC}"

# Add governance files to .gitignore if needed
if [ -f ".gitignore" ]; then
    if ! grep -q "# AI Governance" ".gitignore"; then
        echo "" >> ".gitignore"
        echo "# AI Governance System - DO commit these files" >> ".gitignore"
        echo "# ${PROJECT_NAME}_system_prompt.xml" >> ".gitignore"
        echo "# CLAUDE.md" >> ".gitignore"
        echo "# ${PROJECT_NAME}_dev.sh" >> ".gitignore"
        echo "# validate_governance_sync.sh" >> ".gitignore"
        echo -e "  ${GREEN}✓ Added governance files to .gitignore (commented out - these should be committed)${NC}"
    else
        echo -e "  ${YELLOW}⚠ Governance entries already exist in .gitignore${NC}"
    fi
else
    echo -e "  ${YELLOW}⚠ No .gitignore found${NC}"
fi

echo ""
echo "════════════════════════════════════════════════════════════════════════════════"
echo -e "${GREEN}✅ INSTALLATION COMPLETE!${NC}"
echo "════════════════════════════════════════════════════════════════════════════════"
echo ""
echo "Files created in $(pwd):"
echo "  • ${PROJECT_NAME}_system_prompt.xml   (XML governance rules)"
echo "  • CLAUDE.md                           (Prose governance documentation)"
echo "  • ${PROJECT_NAME}_dev.sh              (CLI wrapper script)"
echo "  • validate_governance_sync.sh         (Sync validation script)"
echo ""
echo -e "${YELLOW}NEXT STEPS:${NC}"
echo ""
echo "1. CUSTOMIZE the governance files:"
echo "   - Edit ${PROJECT_NAME}_system_prompt.xml to add your project details"
echo "   - Update CLAUDE.md with project-specific information"
echo "   - Define your team roles, prohibitions, and tech stack"
echo ""
echo "2. TEST the installation:"
echo "   ./${PROJECT_NAME}_dev.sh \"Test task\" \"Backend Team\""
echo ""
echo "3. VALIDATE synchronization:"
echo "   ./validate_governance_sync.sh"
echo ""
echo "4. COMMIT the governance files to git:"
echo "   git add ${PROJECT_NAME}_system_prompt.xml CLAUDE.md ${PROJECT_NAME}_dev.sh validate_governance_sync.sh"
echo "   git commit -m \"Add AI governance system\""
echo ""
echo "For detailed instructions, see:"
echo "  - SETUP.md (in the ai-governance-system repository)"
echo "  - USAGE.md (usage guide)"
echo ""
echo "════════════════════════════════════════════════════════════════════════════════"
