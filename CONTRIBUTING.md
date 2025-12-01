# Contributing to AI Governance System

Thank you for your interest in contributing to the AI Governance System! This document provides guidelines for contributions.

---

## 🤝 How to Contribute

### Reporting Issues

1. Check if the issue already exists in [GitHub Issues](https://github.com/your-org/ai-governance-system/issues)
2. If not, create a new issue with:
   - Clear title
   - Detailed description
   - Steps to reproduce (if applicable)
   - Expected vs actual behavior
   - Environment details (OS, shell, AI backend)

### Suggesting Enhancements

1. Open an issue with the `enhancement` label
2. Describe:
   - The problem you're solving
   - Your proposed solution
   - Alternative approaches considered
   - Any compatibility concerns

### Submitting Pull Requests

1. **Fork the repository**
   ```bash
   git clone https://github.com/your-username/ai-governance-system.git
   cd ai-governance-system
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the coding standards below
   - Add tests if applicable
   - Update documentation

4. **Test your changes**
   ```bash
   # Test installation
   ./scripts/install.sh test-project ../test-project

   # Test validation
   cd ../test-project && ./validate_governance_sync.sh

   # Test wrapper (if you have API key)
   export ANTHROPIC_API_KEY="..."
   ./test-project_dev.sh "test task" "Backend Team"
   ```

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: Add your feature description"
   ```

   Use conventional commits:
   - `feat:` New feature
   - `fix:` Bug fix
   - `docs:` Documentation only
   - `style:` Formatting, missing semicolons, etc.
   - `refactor:` Code change that neither fixes a bug nor adds a feature
   - `test:` Adding tests
   - `chore:` Updating build tasks, package manager configs, etc.

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create a Pull Request**
   - Go to the original repository
   - Click "New Pull Request"
   - Select your branch
   - Fill in the PR template
   - Link any related issues

---

## 📝 Coding Standards

### Bash Scripts

- Use `#!/bin/bash` shebang
- Set `set -e` for error handling
- Use meaningful variable names (UPPER_CASE for globals, lower_case for locals)
- Add comments for complex logic
- Use functions for reusable code
- Include usage examples in comments

```bash
#!/bin/bash
set -e

# Global configuration
PROJECT_NAME="example"

# Function description
do_something() {
    local input="$1"
    echo "Processing: $input"
}
```

### XML

- Use proper indentation (2 spaces)
- Always close tags
- Escape special characters (`&amp;`, `&lt;`, `&gt;`)
- Validate with `xmllint --noout file.xml`
- Use meaningful attribute names

```xml
<example>
    <nested_tag attribute="value">
        Content here
    </nested_tag>
</example>
```

### Markdown

- Use ATX-style headers (`#`, `##`, `###`)
- Include table of contents for long documents
- Use code fences with language tags
- Keep line length reasonable (100 chars recommended)
- Use tables for structured data

---

## 🧪 Testing

### Manual Testing Checklist

Before submitting a PR, verify:

- [ ] Installation script works on fresh project
- [ ] XML template is valid
- [ ] Markdown template is valid
- [ ] Wrapper script is executable
- [ ] Validation script catches drift
- [ ] Example hooks work
- [ ] Example GitHub Action validates
- [ ] Documentation is accurate
- [ ] No broken links in docs

### Testing on Different Platforms

Test your changes on:
- Linux (Ubuntu/Debian)
- macOS
- Windows (WSL/Git Bash)

---

## 📚 Documentation

### When to Update Documentation

Update docs when you:
- Add new features
- Change existing behavior
- Fix bugs that affect usage
- Add new templates
- Add new examples

### Documentation Files

- `README.md` - Overview, quick start, features
- `docs/SETUP.md` - Installation and configuration
- `docs/USAGE.md` - Usage guide with examples
- `docs/ARCHITECTURE.md` - System design (if applicable)
- Template files - Include inline comments
- Script files - Include usage comments

---

## 🎨 Style Guide

### File Naming

- Use lowercase with hyphens: `feature-name.sh`
- Templates end with `_template`: `system_prompt_template.xml`
- Examples are descriptive: `github-action-governance.yml`

### Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <subject>

<body>

<footer>
```

Examples:
```
feat(installer): Add support for custom project paths

The installer now accepts an optional second parameter for specifying
a custom project directory instead of current directory.

Closes #123
```

```
fix(validation): Handle missing XML file gracefully

Previously the script would crash if XML file was not found.
Now it shows a user-friendly error message.
```

---

## 🐛 Debugging

### Enable Verbose Mode

Add to scripts:
```bash
set -x  # Enable debug output
```

### Check Script Output

```bash
bash -x your_script.sh  # Run with trace
```

### Validate XML

```bash
xmllint --debug your_file.xml
```

---

## 🏷️ Pull Request Process

1. **PR must pass checks**:
   - No lint errors
   - Documentation updated
   - Manual testing completed

2. **PR Review**:
   - At least one approval required
   - Address all review comments
   - Keep PR focused (one feature/fix per PR)

3. **Merging**:
   - Squash commits for clean history
   - Use descriptive merge commit message
   - Delete branch after merge

---

## 🌟 Recognition

Contributors will be:
- Listed in CONTRIBUTORS.md
- Mentioned in release notes
- Credited in documentation (if applicable)

---

## 📜 Code of Conduct

### Our Pledge

We pledge to make participation in our project a harassment-free experience for everyone, regardless of age, body size, disability, ethnicity, gender identity and expression, level of experience, nationality, personal appearance, race, religion, or sexual identity and orientation.

### Our Standards

**Examples of behavior that contributes to creating a positive environment:**
- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

**Examples of unacceptable behavior:**
- Trolling, insulting/derogatory comments, and personal or political attacks
- Public or private harassment
- Publishing others' private information without explicit permission
- Other conduct which could reasonably be considered inappropriate in a professional setting

### Enforcement

Instances of abusive, harassing, or otherwise unacceptable behavior may be reported by contacting the project team. All complaints will be reviewed and investigated and will result in a response that is deemed necessary and appropriate to the circumstances.

---

## ❓ Questions?

- **General questions**: [GitHub Discussions](https://github.com/your-org/ai-governance-system/discussions)
- **Bug reports**: [GitHub Issues](https://github.com/your-org/ai-governance-system/issues)
- **Security issues**: Email security@your-org.com (do not file public issues)

---

Thank you for contributing to making AI-assisted development more reliable and secure! 🎉
