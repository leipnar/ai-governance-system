#!/bin/bash

# ==============================================================================
# NEXUS GOVERNANCE SYNC VALIDATOR
# ==============================================================================
# Purpose: Ensures CLAUDE.md (Prose) has not drifted from nexus_system_prompt.xml (Golden Source)
# Usage:   ./validate_governance_sync.sh
# ==============================================================================

# Configuration
XML_FILE="nexus_system_prompt.xml"
MD_FILE="CLAUDE.md"
EXIT_CODE=0

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo "----------------------------------------------------------------"
echo -e "🔍  ${YELLOW}Starting Governance Sync Validation...${NC}"
echo "    Golden Source: $XML_FILE"
echo "    Target Doc:    $MD_FILE"
echo "----------------------------------------------------------------"

# Check if files exist
if [[ ! -f "$XML_FILE" ]] || [[ ! -f "$MD_FILE" ]]; then
    echo -e "${RED}ERROR: One or more required files not found.${NC}"
    exit 1
fi

# Function to check presence of a specific concept
check_concept() {
    local concept_name="$1"
    local search_term="$2"
    local source="$3" # "tag" or "attr"

    echo -n "Checking $concept_name... "

    if grep -iq "$search_term" "$MD_FILE"; then
        echo -e "${GREEN}OK${NC}"
    else
        echo -e "${RED}MISSING${NC}"
        echo "   ❌ '$search_term' defined in XML but not found in CLAUDE.md"
        EXIT_CODE=1
    fi
}

# ==============================================================================
# 1. VALIDATE ROLES
# ==============================================================================
echo -e "\n${YELLOW}[1/4] Validating Role Definitions...${NC}"

# Extract role names from XML attributes using regex (avoiding XML parser dependency for portability)
# Looks for <role name="VALUE"
roles=$(grep -oP '(?<=<role name=")[^"]+' "$XML_FILE" 2>/dev/null || grep -o 'name="[^"]*"' "$XML_FILE" | cut -d'"' -f2)

if [ -z "$roles" ]; then
    echo -e "${YELLOW}Warning: No roles found in XML file${NC}"
else
    while IFS= read -r role; do
        check_concept "Role: $role" "$role"
    done <<< "$roles"
fi

# ==============================================================================
# 2. VALIDATE CRITICAL RED LINES
# ==============================================================================
echo -e "\n${YELLOW}[2/4] Validating Critical Red Lines...${NC}"

# We verify that key keywords from the XML prohibitions exist in the Markdown
# This is a 'semantic' check rather than exact string match, which is brittle.

# Extract text between <prohibition> tags
prohibitions=$(grep -oP '(?<=<prohibition[^>]*>).*?(?=</prohibition>)' "$XML_FILE" 2>/dev/null || \
               sed -n 's/.*<prohibition[^>]*>\(.*\)<\/prohibition>.*/\1/p' "$XML_FILE")

if [ -z "$prohibitions" ]; then
    echo -e "${YELLOW}Warning: No prohibitions found in XML file${NC}"
else
    echo "$prohibitions" | while IFS= read -r rule; do
        [ -z "$rule" ] && continue

        # Extract the first 4 significant words to form a search fingerprint
        fingerprint=$(echo "$rule" | awk '{print $1, $2, $3, $4}')

        # Check if this fingerprint exists in MD (ignoring case)
        if grep -iqF "$fingerprint" "$MD_FILE"; then
             echo -e "Rule '${fingerprint}...' ${GREEN}FOUND${NC}"
        else
             echo -e "Rule '${fingerprint}...' ${RED}MISSING${NC}"
             echo "   ❌ XML Rule: \"$rule\""
             echo "      Status: Not found in CLAUDE.md prose."
             EXIT_CODE=1
        fi
    done
fi

# ==============================================================================
# 3. VALIDATE TECH STACK VERSIONS
# ==============================================================================
echo -e "\n${YELLOW}[3/4] Validating Tech Stack Consistency...${NC}"

# Extract stack versions from role definitions
# e.g., stack="Rust" or stack="Go 1.21+"
stacks=$(grep -oP '(?<=stack=")[^"]+' "$XML_FILE" 2>/dev/null || \
         grep -o 'stack="[^"]*"' "$XML_FILE" | cut -d'"' -f2 | sort | uniq)

if [ -z "$stacks" ]; then
    echo -e "${YELLOW}Warning: No tech stacks found in XML file${NC}"
else
    while IFS= read -r stack; do
        check_concept "Tech Stack: $stack" "$stack"
    done <<< "$stacks"
fi

# ==============================================================================
# 4. VALIDATE WORKFLOW STEPS
# ==============================================================================
echo -e "\n${YELLOW}[4/4] Validating Workflow Protocol...${NC}"

# Check if the "8-step workflow" or workflow protocol concept is present
if grep -iq "workflow" "$MD_FILE" && grep -iq "step" "$MD_FILE"; then
    echo -e "Workflow Protocol Section ${GREEN}FOUND${NC}"
else
    echo -e "Workflow Protocol Section ${RED}MISSING${NC}"
    echo "   ❌ The workflow protocol from XML should be documented in CLAUDE.md"
    EXIT_CODE=1
fi

# ==============================================================================
# 5. VALIDATE PRIME DIRECTIVES
# ==============================================================================
echo -e "\n${BLUE}[BONUS] Validating Prime Directives...${NC}"

# Check for key prime directives
prime_directives=("TRUTHFULNESS" "SECURITY" "ISOLATION" "TESTING" "VERIFICATION")

for directive in "${prime_directives[@]}"; do
    if grep -iq "$directive" "$MD_FILE"; then
        echo -e "Directive: $directive ${GREEN}FOUND${NC}"
    else
        echo -e "Directive: $directive ${YELLOW}NOT FOUND${NC}"
        echo "   ⚠️  Consider adding this prime directive to CLAUDE.md"
    fi
done

# ==============================================================================
# SUMMARY
# ==============================================================================
echo ""
echo "================================================================"
if [ $EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}✅ SUCCESS: Governance Documentation is IN SYNC.${NC}"
    echo ""
    echo "   Both nexus_system_prompt.xml and CLAUDE.md are aligned."
    echo "   Your governance rules are consistent across formats."
else
    echo -e "${RED}❌ FAILURE: Drift detected between XML and Prose.${NC}"
    echo ""
    echo "   Action Required:"
    echo "   - Update CLAUDE.md to reflect the missing rules from $XML_FILE"
    echo "   - OR update $XML_FILE if CLAUDE.md has the correct rules"
    echo "   - Remember: XML is the Golden Source - keep it authoritative"
fi
echo "================================================================"

exit $EXIT_CODE
