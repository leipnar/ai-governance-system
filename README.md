# AI Governance System

**A portable, structured governance framework for AI-assisted software development**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](https://github.com/your-org/ai-governance-system)

---

## 🎯 Overview

The **AI Governance System** is a dual-format (XML + Prose) framework that ensures consistent, secure, and high-quality code generation from AI assistants like Claude Code, ChatGPT, Gemini, and others.

### Why This System?

Traditional AI coding assistants can:
- Hallucinate code that doesn't follow your standards
- Skip security checks or testing
- Ignore project-specific requirements
- Generate code with wrong tech stacks
- Produce inconsistent output formats

**This system solves these problems** by providing:
✅ **Machine-parsable rules** (XML) that AI models prioritize
✅ **Human-readable documentation** (Markdown) for developers
✅ **Automated validation** to catch drift between formats
✅ **CLI wrapper** for batch operations and CI/CD integration
✅ **Customizable templates** for any project or tech stack

---

## 🚀 Quick Start

### Installation

```bash
# 1. Clone this repository
git clone https://github.com/your-org/ai-governance-system.git
cd ai-governance-system

# 2. Run the installer in your project directory
./scripts/install.sh myproject /path/to/your/project

# 3. Customize the generated files
cd /path/to/your/project
# Edit myproject_system_prompt.xml and CLAUDE.md
```

### Verify Installation

```bash
# Validate governance files are in sync
./validate_governance_sync.sh

# Test the wrapper script
./myproject_dev.sh "Create a hello world function" "Backend Team"
```

---

## 📁 What You Get

After installation, your project will have:

| File | Purpose |
|------|---------|
| `[project]_system_prompt.xml` | Machine-parsable governance rules (Golden Source) |
| `CLAUDE.md` | Human-readable governance documentation |
| `[project]_dev.sh` | CLI wrapper to inject governance into AI tools |
| `validate_governance_sync.sh` | Script to validate both files stay in sync |

---

## 🎨 Features

### 1. Dual-Format Governance

```
┌─────────────────────────────────────┐
│  XML Format (Machine-Parsable)     │
│  ================================== │
│  • Structured tags & attributes    │
│  • AI models prioritize this       │
│  • Enforces strict rules           │
│  • Used by CLI/API integrations    │
└─────────────────────────────────────┘
                 ⬇
        Golden Source
                 ⬇
┌─────────────────────────────────────┐
│  Markdown Format (Human-Readable)  │
│  ================================== │
│  • Detailed explanations           │
│  • Examples & context              │
│  • Better for learning             │
│  • Used by Claude Code             │
└─────────────────────────────────────┘
```

### 2. Role-Based AI Assistance

Define team roles with specific responsibilities:
- Backend Team (Rust, Go, etc.)
- Frontend Team (React, Vue, etc.)
- Security Team (Auth, encryption, RLS)
- DevOps Team (Infrastructure, CI/CD)
- Custom roles for your project

### 3. Critical Red Lines

Automatic rejection of:
- ❌ Committed secrets (API keys, passwords)
- ❌ SQL injection vulnerabilities
- ❌ Missing input validation
- ❌ Test coverage below threshold
- ❌ Language-specific anti-patterns
- ❌ Wrong tech stack choices

### 4. Enforced Workflow Protocol

AI must follow your development process:
1. Pre-flight checklist
2. Read relevant documentation
3. State understanding
4. Plan the implementation
5. Write code + tests
6. Provide verification commands
7. Complete checklist

### 5. Automated Validation

```bash
./validate_governance_sync.sh
```

Checks:
- ✓ XML is well-formed
- ✓ All roles defined in XML exist in Markdown
- ✓ All critical red lines are documented
- ✓ Tech stack versions match
- ✓ Workflow protocol is present

---

## 💡 Use Cases

### Interactive Development (Claude Code)

```bash
# Claude Code automatically reads CLAUDE.md
# No setup required - just start coding!
```

### CLI/API Integration

```bash
# Use the wrapper script for batch operations
./myproject_dev.sh "Create user authentication endpoint" "Backend Team"

# Review code for security issues
./myproject_dev.sh "Review auth.rs for security violations" "Security Team"

# Generate boilerplate code
./myproject_dev.sh "Create CRUD endpoints for products table" "Backend Team"
```

### Pre-Commit Hooks

```bash
# Copy example hook
cp examples/pre-commit-hook.sh .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit

# Now every commit will:
# 1. Validate governance sync
# 2. Scan for secrets
# 3. (Optional) Run AI code review
```

### CI/CD Integration

```bash
# Copy GitHub Actions workflow
cp examples/github-action-governance.yml .github/workflows/governance.yml

# Every PR will:
# 1. Validate governance compliance
# 2. Scan for secrets
# 3. Validate XML structure
# 4. (Optional) AI code review
# 5. Comment on PR with results
```

---

## 📚 Documentation

- **[SETUP.md](docs/SETUP.md)** - Detailed installation and configuration guide
- **[USAGE.md](docs/USAGE.md)** - Usage guide with examples
- **[ARCHITECTURE.md](docs/ARCHITECTURE.md)** - System architecture and design
- **[CUSTOMIZATION.md](docs/CUSTOMIZATION.md)** - How to customize for your project

---

## 🔧 Configuration

### Customize for Your Project

1. **Edit XML file** (`[project]_system_prompt.xml`):
   - Update `<meta_data>` with project info
   - Define `<role_definitions>` for your teams
   - Add `<critical_red_lines>` for your standards
   - Specify `<tech_stack>` versions
   - Customize `<workflow_protocol>`

2. **Edit Markdown file** (`CLAUDE.md`):
   - Add project-specific sections
   - Include code examples
   - Document architecture patterns
   - Add troubleshooting guides

3. **Validate sync**:
   ```bash
   ./validate_governance_sync.sh
   ```

### Configure AI Backend

```bash
# For Claude API
export ANTHROPIC_API_KEY="your-api-key"

# For OpenAI API
export OPENAI_API_KEY="your-api-key"

# Test it
./[project]_dev.sh "test task" "Backend Team"
```

---

## 🎓 Examples

### Example 1: Create Database Migration

```bash
./myproject_dev.sh \
  "Create PostgreSQL migration for user_preferences table with email, sms, and push notification toggles" \
  "Backend Team"
```

**AI Output** (guaranteed to include):
- ✅ Pre-implementation checklist
- ✅ RLS (Row-Level Security) enabled
- ✅ Tenant isolation policy
- ✅ Rollback migration
- ✅ Test commands to verify

### Example 2: Security Code Review

```bash
./myproject_dev.sh \
  "Review src/auth.rs for: unwrap() calls, hardcoded secrets, SQL injection, missing validation" \
  "Security Team"
```

**AI Output** (guaranteed format):
- Security checklist
- Line-by-line analysis
- Specific violations found
- Recommended fixes
- Test commands

### Example 3: Interactive Development

Just open Claude Code in your project:

```
You: "Add rate limiting to the API"

Claude:
## Task Understanding

Task Type: NEW_ENDPOINT
Reading: [project rules]

Applicable Rules:
1. Must validate all input
2. Must include tests
3. Must document configuration
...

[Proceeds with implementation following your exact standards]
```

---

## 🤝 Integration with Tools

### VS Code

Add to `.vscode/tasks.json`:
```json
{
  "label": "AI Code Review",
  "type": "shell",
  "command": "./myproject_dev.sh 'Review ${file}' 'Security Team'"
}
```

### Pre-commit Framework

Add to `.pre-commit-config.yaml`:
```yaml
- repo: local
  hooks:
    - id: validate-governance
      name: Validate AI Governance
      entry: ./validate_governance_sync.sh
      language: system
      pass_filenames: false
```

### GitHub Actions

See `examples/github-action-governance.yml` for complete workflow.

---

## 📊 Benefits

| Without Governance | With Governance |
|-------------------|-----------------|
| ❌ Inconsistent AI output | ✅ Structured, predictable output |
| ❌ Security issues slip through | ✅ Automatic security checks |
| ❌ Wrong tech stack used | ✅ Enforced stack constraints |
| ❌ Missing tests | ✅ Tests required in output |
| ❌ No verification commands | ✅ Exact test commands provided |
| ❌ Prose rules ignored | ✅ Machine-parsable rules prioritized |
| ❌ Documentation drift | ✅ Automated sync validation |

---

## 🗺️ Roadmap

- [ ] Web UI for governance file editing
- [ ] VSCode extension
- [ ] JetBrains plugin
- [ ] More AI backend integrations (Gemini, Mistral, etc.)
- [ ] Governance rule marketplace/templates
- [ ] Metrics dashboard (compliance rates, violations)
- [ ] Multi-repo governance synchronization

---

## 🤝 Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

### Development Setup

```bash
git clone https://github.com/your-org/ai-governance-system.git
cd ai-governance-system

# Test installation
./scripts/install.sh testproject ../test-project

# Run tests
./scripts/test.sh
```

---

## 📄 License

MIT License - see [LICENSE](LICENSE) for details.

---

## 🙏 Acknowledgments

- Inspired by the Nexus AI Support Platform governance needs
- Built for multi-tenant SaaS security requirements
- Designed for enterprise-scale development teams

---

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/your-org/ai-governance-system/issues)
- **Discussions**: [GitHub Discussions](https://github.com/your-org/ai-governance-system/discussions)
- **Documentation**: [Full Docs](https://your-org.github.io/ai-governance-system/)

---

## ⭐ Star This Project

If this project helped you, please consider starring it on GitHub!

---

**Made with ❤️ by developers who care about code quality**
