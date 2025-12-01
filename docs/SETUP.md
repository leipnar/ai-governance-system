# AI Governance System - Setup Guide

This guide walks you through installing and configuring the AI Governance System in your project.

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Installation](#installation)
3. [Configuration](#configuration)
4. [Validation](#validation)
5. [Integration](#integration)
6. [Troubleshooting](#troubleshooting)

---

## 🔧 Prerequisites

### Required

- **Bash shell** (Linux, macOS, WSL, Git Bash)
- **Git** (for version control)
- **Text editor** (VS Code, vim, nano, etc.)

### Optional (Recommended)

- **xmllint** (for XML validation)
  ```bash
  # Ubuntu/Debian
  sudo apt-get install libxml2-utils

  # macOS
  brew install libxml2

  # Already installed on most systems
  ```

- **jq** (for JSON processing in wrapper script)
  ```bash
  # Ubuntu/Debian
  sudo apt-get install jq

  # macOS
  brew install jq
  ```

### AI API Keys (for CLI usage)

Choose one:
- **Claude API**: Get key from https://console.anthropic.com/
- **OpenAI API**: Get key from https://platform.openai.com/

---

## 📥 Installation

### Option 1: Automated Installation (Recommended)

```bash
# 1. Clone the governance system repository
git clone https://github.com/your-org/ai-governance-system.git
cd ai-governance-system

# 2. Run the installer
./scripts/install.sh myproject /path/to/your/project

# Replace:
#   myproject → your project name (lowercase, no spaces)
#   /path/to/your/project → absolute path to your project directory
```

**Example**:
```bash
./scripts/install.sh nexus /home/user/projects/nexus
```

### Option 2: Manual Installation

```bash
# 1. Create governance files manually
cd /path/to/your/project

# 2. Copy templates
cp /path/to/ai-governance-system/templates/system_prompt_template.xml myproject_system_prompt.xml
cp /path/to/ai-governance-system/templates/CLAUDE_template.md CLAUDE.md
cp /path/to/ai-governance-system/templates/dev_wrapper_template.sh myproject_dev.sh

# 3. Copy scripts
cp /path/to/ai-governance-system/scripts/validate_governance_sync.sh .

# 4. Make scripts executable
chmod +x myproject_dev.sh validate_governance_sync.sh

# 5. Replace placeholders (see Configuration section)
```

---

## ⚙️ Configuration

### Step 1: Customize XML Governance File

Edit `[project]_system_prompt.xml`:

#### A. Update Meta Data

```xml
<meta_data>
    <project>YourProject - Your Description</project>
    <phase>Development Phase (e.g., Beta, Production)</phase>
    <enforcement_level>MAXIMUM</enforcement_level>
    <knowledge_base_version>1.0 (2025-MM-DD)</knowledge_base_version>
    <working_directory>/absolute/path/to/project</working_directory>
</meta_data>
```

#### B. Define Team Roles

```xml
<role_definitions>
    <role
        name="Backend Team"
        stack="Rust, Go 1.21+"
        port="8000"
        focus="API development, database"
        service="backend/"
        coverage_target="90%"
    />

    <role
        name="Frontend Team"
        stack="React 19, TypeScript 5.8"
        port="3000"
        focus="UI/UX, accessibility"
        service="frontend/"
        coverage_target="85%"
    />

    <!-- Add all your teams -->
</role_definitions>
```

#### C. Add Critical Red Lines

```xml
<critical_red_lines>
    <!-- Security -->
    <prohibition category="security">NEVER commit secrets to git</prohibition>

    <!-- Your tech stack rules -->
    <prohibition category="stack">NEVER use [FORBIDDEN_TECH]</prohibition>

    <!-- Language-specific -->
    <prohibition category="quality">NEVER use .unwrap() in Rust</prohibition>

    <!-- Testing -->
    <prohibition category="testing">NEVER submit code with coverage below 90%</prohibition>
</critical_red_lines>
```

#### D. Define Tech Stack

```xml
<tech_stack>
    <backend>
        <language name="rust" version="1.80+">
            <framework name="axum" version="0.7" />
            <database_client name="sqlx" version="0.7" />
        </language>
    </backend>

    <frontend>
        <framework name="react" version="19" />
        <language name="typescript" version="5.8" />
    </frontend>

    <database>
        <system name="postgresql" version="14">
            <feature name="RLS" required="true" />
        </system>
    </database>
</tech_stack>
```

#### E. Customize Workflow Protocol

```xml
<workflow_protocol>
    <step sequence="1">PRE-FLIGHT CHECKLIST: Validate understanding</step>
    <step sequence="2">READ DOCUMENTATION: Load project rules</step>
    <!-- Add your steps -->
</workflow_protocol>
```

#### F. Add Common Commands

```xml
<common_commands>
    <category name="development">
        <command description="Start dev environment">docker compose up -d</command>
        <command description="Run backend">cd backend &amp;&amp; cargo run</command>
    </category>

    <category name="testing">
        <command description="Run all tests">cargo test</command>
        <command description="Check coverage">cargo tarpaulin</command>
    </category>
</common_commands>
```

### Step 2: Customize CLAUDE.md

Edit `CLAUDE.md` to match your XML file:

1. **Update project identity**:
   ```markdown
   ### <identity>
   You are a developer on **[YOUR_PROJECT]** - [DESCRIPTION].
   </identity>
   ```

2. **Update directory structure**:
   ```markdown
   **Working Directory**: `/your/project/path`

   **Structure**:
   - `backend/` - Backend services
   - `frontend/` - Frontend application
   ```

3. **Add development commands**:
   ```markdown
   ### Development Commands

   ```bash
   # Start development
   docker compose up -d

   # Run tests
   cargo test
   ```
   ```

4. **Document your architecture patterns**:
   ```markdown
   ## <architecture_patterns>

   ### Database Pattern
   [Your specific patterns]
   ```

### Step 3: Update Wrapper Script

Edit `[project]_dev.sh`:

1. **Update project name in script**:
   ```bash
   # Line ~10
   SYSTEM_PROMPT="myproject_system_prompt.xml"
   ```

2. **Update available roles in help text**:
   ```bash
   echo "Available roles:"
   echo "  - Backend Team (API development)"
   echo "  - Frontend Team (UI development)"
   # Add all your roles
   ```

### Step 4: Update Validation Script

Edit `validate_governance_sync.sh`:

```bash
# Update file names if needed
XML_FILE="myproject_system_prompt.xml"
MD_FILE="CLAUDE.md"
```

---

## ✅ Validation

### 1. Validate XML Structure

```bash
xmllint --noout [project]_system_prompt.xml
```

Expected output:
```
[project]_system_prompt.xml validates
```

Or if xmllint not available:
```bash
# Quick manual check
cat [project]_system_prompt.xml | grep "<ai_governance>" && echo "✓ XML looks valid"
```

### 2. Validate Governance Sync

```bash
./validate_governance_sync.sh
```

Expected output:
```
================================================================
✅ SUCCESS: Governance Documentation is IN SYNC.
================================================================
```

If you see failures:
- Update CLAUDE.md to include missing rules from XML
- XML is the "Golden Source" - keep it authoritative

### 3. Test Wrapper Script

```bash
./[project]_dev.sh "Create a hello world function" "Backend Team"
```

Expected: You'll see an error about missing API key (that's normal!):
```
ERROR: No AI API configured!

To use this script, you need to either:
  1. Set ANTHROPIC_API_KEY environment variable
  ...
```

This confirms the script is working.

---

## 🔌 Integration

### 1. Configure AI API

#### Option A: Claude API

```bash
# Add to ~/.bashrc or ~/.zshrc
export ANTHROPIC_API_KEY="sk-ant-..."

# Or for one-time use
export ANTHROPIC_API_KEY="sk-ant-..."
./[project]_dev.sh "task" "role"
```

#### Option B: OpenAI API

```bash
# Add to ~/.bashrc or ~/.zshrc
export OPENAI_API_KEY="sk-..."

# Modify wrapper script to use OpenAI
# (uncomment OpenAI section in [project]_dev.sh)
```

### 2. Set Up Pre-Commit Hook

```bash
# Copy example hook
cp /path/to/ai-governance-system/examples/pre-commit-hook.sh .git/hooks/pre-commit

# Make executable
chmod +x .git/hooks/pre-commit

# Update project name in hook
sed -i 's/\[project\]/myproject/g' .git/hooks/pre-commit
```

Test:
```bash
# Try to commit (should run validation)
git add .
git commit -m "test"
```

### 3. Set Up GitHub Actions

```bash
# Create workflows directory
mkdir -p .github/workflows

# Copy example workflow
cp /path/to/ai-governance-system/examples/github-action-governance.yml \
   .github/workflows/governance.yml

# Add API key secret to GitHub
# Go to: Repository Settings → Secrets → Actions
# Add: ANTHROPIC_API_KEY = your_key

# Commit and push
git add .github/workflows/governance.yml
git commit -m "Add governance validation workflow"
git push
```

### 4. IDE Integration

#### VS Code

Add to `.vscode/tasks.json`:
```json
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "AI Code Review",
      "type": "shell",
      "command": "./myproject_dev.sh 'Review ${file} for security issues' 'Security Team'",
      "group": "test"
    },
    {
      "label": "Validate Governance",
      "type": "shell",
      "command": "./validate_governance_sync.sh",
      "group": "test"
    }
  ]
}
```

---

## 🔍 Troubleshooting

### Issue: "Script not found"

```bash
# Ensure you're in the project root
cd /path/to/your/project

# Check files exist
ls -la *_dev.sh validate_governance_sync.sh

# Make executable if needed
chmod +x *_dev.sh validate_governance_sync.sh
```

### Issue: "XML validation failed"

```bash
# Check XML syntax with xmllint
xmllint [project]_system_prompt.xml

# Common issues:
# 1. Unclosed tags: <tag> without </tag>
# 2. Special characters not escaped: Use &amp; for &, &lt; for <, &gt; for >
# 3. Invalid characters in values

# Example fix:
# Bad:  <command>echo "test && exit"</command>
# Good: <command>echo "test &amp;&amp; exit"</command>
```

### Issue: "Governance files out of sync"

```bash
# Run validation to see what's missing
./validate_governance_sync.sh

# Update CLAUDE.md to include missing rules
# The validation output shows exactly what's missing

# Re-validate
./validate_governance_sync.sh
```

### Issue: "API key not working"

```bash
# Verify environment variable is set
echo $ANTHROPIC_API_KEY

# If empty, export it:
export ANTHROPIC_API_KEY="your-key-here"

# Test API directly
curl https://api.anthropic.com/v1/messages \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d '{"model":"claude-sonnet-4-5-20250929","max_tokens":100,"messages":[{"role":"user","content":"test"}]}'
```

### Issue: "jq command not found"

```bash
# Install jq
# Ubuntu/Debian:
sudo apt-get install jq

# macOS:
brew install jq

# Or remove jq dependency from wrapper script
# (edit [project]_dev.sh and build JSON manually)
```

---

## ✅ Verification Checklist

After setup, verify:

- [ ] XML file validates: `xmllint --noout [project]_system_prompt.xml`
- [ ] Governance sync passes: `./validate_governance_sync.sh`
- [ ] Wrapper script is executable: `ls -l *_dev.sh`
- [ ] API key is configured: `echo $ANTHROPIC_API_KEY`
- [ ] Test wrapper runs: `./[project]_dev.sh "test" "Backend Team"`
- [ ] Pre-commit hook works (if installed): `git commit --allow-empty -m "test"`
- [ ] Governance files committed to git

---

## 📚 Next Steps

1. **Read USAGE.md** - Learn how to use the governance system
2. **Customize for your project** - Add your specific rules and roles
3. **Share with team** - Onboard other developers
4. **Set up CI/CD** - Automate governance checks

---

## 💡 Tips

- **Start Simple**: Begin with basic roles and rules, expand later
- **Keep XML as Golden Source**: Always update XML first, then sync to Markdown
- **Test Often**: Run `validate_governance_sync.sh` after changes
- **Document Examples**: Add real code examples to CLAUDE.md
- **Version Control**: Commit governance files to track changes over time

---

**Need help?** Check [USAGE.md](USAGE.md) or [open an issue](https://github.com/your-org/ai-governance-system/issues).
