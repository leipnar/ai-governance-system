#!/bin/bash

################################################################################
# [PROJECT_NAME] AI Developer Wrapper Script
#
# This script injects the XML governance rules into AI interactions to ensure
# strict compliance with [PROJECT_NAME] development standards.
#
# Usage:
#   ./[project]_dev.sh "Your task description" [role]
#
# Examples:
#   ./[project]_dev.sh "Create a [feature]" "[Team Name]"
#   ./[project]_dev.sh "Review [file] for security issues" "[Team Name]"
#
################################################################################

set -e

# Parse arguments
TASK="$1"
ROLE="${2:-Senior Developer}"  # Default role if not specified
SYSTEM_PROMPT="[project]_system_prompt.xml"

# Validate inputs
if [ -z "$TASK" ]; then
    echo "Error: No task specified"
    echo "Usage: $0 \"Your task description\" [role]"
    echo ""
    echo "Available roles:"
    echo "  - [Role 1] ([Description])"
    echo "  - [Role 2] ([Description])"
    echo "  - [Add all your roles here]"
    exit 1
fi

if [ ! -f "$SYSTEM_PROMPT" ]; then
    echo "Error: System prompt file not found: $SYSTEM_PROMPT"
    echo "Expected location: $(pwd)/$SYSTEM_PROMPT"
    exit 1
fi

# Construct the full prompt with governance rules
FULL_PROMPT="<system_instruction>
You are an AI Developer working on the [PROJECT_NAME] project.
You have been assigned the role of: $ROLE

Read the governance file below. STRICT ADHERENCE IS MANDATORY.
Any violation of the <critical_red_lines> will result in automatic rejection.

The governance rules are in XML format for machine parsing. Pay special attention to:
- <prime_directives> - Core principles you must follow
- <critical_red_lines> - Absolute prohibitions
- <workflow_protocol> - Steps you must follow for every task
- <output_format> - Required structure for your responses

</system_instruction>

$(cat "$SYSTEM_PROMPT")

<current_task>
Role: $ROLE
Task: $TASK

Working Directory: $(pwd)
Current Git Branch: $(git branch --show-current 2>/dev/null || echo "N/A")
</current_task>
"

# Display task info
echo "╔══════════════════════════════════════════════════════════════════════════════╗"
echo "║                      [PROJECT_NAME] AI DEVELOPER SYSTEM                       ║"
echo "╚══════════════════════════════════════════════════════════════════════════════╝"
echo ""
echo "Role:    $ROLE"
echo "Task:    $TASK"
echo "Working: $(pwd)"
echo "Branch:  $(git branch --show-current 2>/dev/null || echo 'N/A')"
echo ""
echo "Governance: $SYSTEM_PROMPT loaded ✓"
echo ""
echo "────────────────────────────────────────────────────────────────────────────────"
echo ""

# Choose your AI engine
# Uncomment the one you want to use

# Option A: Claude API (requires ANTHROPIC_API_KEY env var)
if command -v curl &> /dev/null && [ ! -z "$ANTHROPIC_API_KEY" ]; then
    echo "Sending request to Claude API..."
    echo ""

    # Create JSON payload
    PAYLOAD=$(jq -n \
        --arg prompt "$FULL_PROMPT" \
        '{
            model: "claude-sonnet-4-5-20250929",
            max_tokens: 8000,
            messages: [
                {
                    role: "user",
                    content: $prompt
                }
            ]
        }')

    # Make API call
    curl -s https://api.anthropic.com/v1/messages \
        -H "Content-Type: application/json" \
        -H "x-api-key: $ANTHROPIC_API_KEY" \
        -H "anthropic-version: 2023-06-01" \
        -d "$PAYLOAD" | jq -r '.content[0].text'

# Option B: OpenAI API (requires OPENAI_API_KEY env var)
elif command -v curl &> /dev/null && [ ! -z "$OPENAI_API_KEY" ]; then
    echo "Sending request to OpenAI API..."
    echo ""

    PAYLOAD=$(jq -n \
        --arg prompt "$FULL_PROMPT" \
        '{
            model: "gpt-4",
            messages: [
                {
                    role: "system",
                    content: "You are an enterprise AI developer assistant."
                },
                {
                    role: "user",
                    content: $prompt
                }
            ]
        }')

    curl -s https://api.openai.com/v1/chat/completions \
        -H "Content-Type: application/json" \
        -H "Authorization: Bearer $OPENAI_API_KEY" \
        -d "$PAYLOAD" | jq -r '.choices[0].message.content'

else
    echo "ERROR: No AI API configured!"
    echo ""
    echo "To use this script, you need to either:"
    echo "  1. Set ANTHROPIC_API_KEY environment variable for Claude"
    echo "  2. Set OPENAI_API_KEY environment variable for GPT"
    echo "  3. Pipe the output to your preferred AI tool:"
    echo ""
    echo "     $0 \"$TASK\" \"$ROLE\" | your-ai-cli"
    echo ""
    echo "For now, the prompt has been prepared. Here's the full prompt:"
    echo ""
    echo "────────────────────────────────────────────────────────────────────────────────"
    echo "$FULL_PROMPT"
fi
