# AI Governance System - Usage Guide

This guide shows you how to use the AI Governance System in your daily development workflow.

---

## 📋 Table of Contents

1. [Interactive Development (Claude Code)](#interactive-development-claude-code)
2. [CLI Development (Wrapper Script)](#cli-development-wrapper-script)
3. [Common Workflows](#common-workflows)
4. [Best Practices](#best-practices)
5. [Advanced Usage](#advanced-usage)
6. [Troubleshooting](#troubleshooting)

---

## 💻 Interactive Development (Claude Code)

### Overview

When using [Claude Code](https://claude.ai/code), the governance system works automatically through the `CLAUDE.md` file.

### How It Works

1. **Claude Code automatically reads `CLAUDE.md`** when you start a session
2. All governance rules are loaded into context
3. Claude follows the rules for every response
4. No extra setup needed!

### Example Session

```
You: "Create a new API endpoint for user registration"

Claude:
## Task Understanding

**Task Type**: NEW_ENDPOINT
**Reading**: [Loads your project rules]

**Applicable Rules**:
1. Must validate all input with proper library
2. Must include unit tests
3. Must handle errors properly
4. Must document the endpoint

**My Approach**:
1. Create endpoint handler function
2. Add input validation schema
3. Implement business logic
4. Write unit tests
5. Add API documentation

**Tests I Will Write**:
1. test_valid_registration()
2. test_invalid_email()
3. test_duplicate_user()

Proceeding with implementation...

[Provides complete implementation with tests]

## Verification Commands
```bash
cargo test test_registration
curl -X POST http://localhost:8000/api/register -d '{...}'
```

## Completion Checklist
- [x] Input validation: YES (using validator crate)
- [x] Error handling: YES (proper Result<T, E>)
- [x] Tests written: YES (3 tests, 95% coverage)
- [x] No secrets: CONFIRMED
- [x] API documented: YES
```

### Tips for Claude Code

1. **Be Specific**: The more context you provide, the better
   ```
   ❌ "Add authentication"
   ✅ "Add JWT authentication to the /api/users endpoint with RS256 algorithm"
   ```

2. **Reference Roles**: Mention team roles for context
   ```
   "As the Backend Team, add rate limiting to our API"
   ```

3. **Ask for Reviews**: Request code reviews against governance
   ```
   "Review this code against our security red lines"
   ```

4. **Verify Rules**: Confirm Claude has loaded your rules
   ```
   "What are our critical red lines for database operations?"
   ```

---

## 🖥️ CLI Development (Wrapper Script)

### Overview

The CLI wrapper (`[project]_dev.sh`) injects XML governance rules into any AI interaction for batch operations and automation.

### Basic Usage

```bash
./[project]_dev.sh "TASK_DESCRIPTION" "ROLE_NAME"
```

**Parameters**:
- `TASK_DESCRIPTION`: What you want the AI to do (quoted string)
- `ROLE_NAME`: Which team role to use (optional, defaults to "Senior Developer")

### Setup API Key

```bash
# For Claude API
export ANTHROPIC_API_KEY="sk-ant-..."

# For OpenAI API
export OPENAI_API_KEY="sk-..."
```

### Examples

#### 1. Create New Feature

```bash
./myproject_dev.sh \
  "Create a user preferences table with columns: email_notifications (bool), theme (enum: light/dark), language (varchar)" \
  "Backend Team"
```

**Output**:
- Pre-implementation checklist
- SQL migration with RLS enabled
- Rollback migration
- Test plan
- Verification commands

#### 2. Code Review

```bash
./myproject_dev.sh \
  "Review src/api/auth.rs for security issues: check for unwrap(), hardcoded secrets, SQL injection, missing validation" \
  "Security Team"
```

**Output**:
- Security compliance checklist
- Line-by-line analysis
- Specific violations found
- Severity ratings
- Recommended fixes

#### 3. Generate Tests

```bash
./myproject_dev.sh \
  "Generate unit tests for the user registration function in src/api/users.rs. Cover: valid input, invalid email, duplicate user, missing fields" \
  "Backend Team"
```

**Output**:
- Complete test suite
- Test data fixtures
- Edge cases covered
- Commands to run tests

#### 4. Refactoring

```bash
./myproject_dev.sh \
  "Refactor src/services/email.rs to use async/await instead of blocking calls. Maintain same API." \
  "Backend Team"
```

**Output**:
- Refactoring plan
- Updated code
- Migration guide
- Tests to verify behavior unchanged

#### 5. Documentation

```bash
./myproject_dev.sh \
  "Generate API documentation for all endpoints in src/api/ using OpenAPI 3.0 format" \
  "Backend Team"
```

**Output**:
- Complete OpenAPI spec
- Example requests/responses
- Error codes documented
- Authentication described

---

## 🔄 Common Workflows

### Workflow 1: Feature Development

```bash
# 1. Plan the feature
./myproject_dev.sh \
  "Plan implementation for: User can save favorite articles. Include: database schema, API endpoints, frontend components" \
  "Backend Team"

# 2. Create database migration
./myproject_dev.sh \
  "Create PostgreSQL migration for user_favorites table: user_id (FK), article_id (FK), created_at (timestamp)" \
  "Backend Team"

# 3. Implement backend API
./myproject_dev.sh \
  "Create REST API endpoints for favorites: POST /favorites (add), DELETE /favorites/:id (remove), GET /favorites (list)" \
  "Backend Team"

# 4. Review for security
./myproject_dev.sh \
  "Security review of favorites API implementation in src/api/favorites.rs" \
  "Security Team"

# 5. Generate frontend code
./myproject_dev.sh \
  "Create React component for managing favorites: FavoriteButton (add/remove), FavoritesList (display)" \
  "Frontend Team"
```

### Workflow 2: Bug Fix

```bash
# 1. Investigate bug
./myproject_dev.sh \
  "Analyze bug: Users report 500 error when updating profile. Review src/api/profile.rs and logs/errors.log" \
  "Backend Team"

# 2. Create fix
./myproject_dev.sh \
  "Fix the profile update bug. Error is: 'database connection timeout'. Add retry logic with exponential backoff." \
  "Backend Team"

# 3. Add regression tests
./myproject_dev.sh \
  "Create regression tests for profile update to prevent this bug from recurring" \
  "Backend Team"

# 4. Validate fix
# Run the tests and verify
```

### Workflow 3: Security Audit

```bash
# 1. Audit authentication
./myproject_dev.sh \
  "Security audit of src/auth/ directory. Check: JWT implementation, password hashing, session management" \
  "Security Team"

# 2. Audit database access
./myproject_dev.sh \
  "Review all database queries in src/db/ for SQL injection vulnerabilities" \
  "Security Team"

# 3. Audit API endpoints
./myproject_dev.sh \
  "Check all API endpoints in src/api/ for: missing authentication, missing input validation, CSRF protection" \
  "Security Team"

# 4. Generate security report
./myproject_dev.sh \
  "Summarize all security findings and create action items with priority levels" \
  "Security Team"
```

### Workflow 4: Documentation Update

```bash
# 1. Update architecture docs
./myproject_dev.sh \
  "Update ARCHITECTURE.md to reflect new microservices structure: auth-service, user-service, api-gateway" \
  "DevOps Team"

# 2. Generate API docs
./myproject_dev.sh \
  "Generate complete API reference documentation for all endpoints in src/api/" \
  "Backend Team"

# 3. Create onboarding guide
./myproject_dev.sh \
  "Create ONBOARDING.md for new developers: setup, architecture overview, first tasks, testing, deployment" \
  "DevOps Team"
```

---

## 🎯 Best Practices

### 1. Be Specific with Tasks

❌ **Too Vague**:
```bash
./myproject_dev.sh "add logging" "Backend Team"
```

✅ **Specific**:
```bash
./myproject_dev.sh \
  "Add structured logging to all API endpoints in src/api/ using tracing crate. Include: request_id, user_id, endpoint, duration, status_code" \
  "Backend Team"
```

### 2. Use Appropriate Roles

Choose the role that matches the task:

| Task Type | Use Role |
|-----------|----------|
| API development | Backend Team |
| UI components | Frontend Team |
| Security review | Security Team |
| Database migrations | Backend Team |
| Infrastructure | DevOps Team |
| Code refactoring | Backend/Frontend Team |

### 3. Provide Context

Include relevant information in your task description:

```bash
# Include file paths
./myproject_dev.sh "Review src/api/users.rs" "Security Team"

# Include error messages
./myproject_dev.sh "Fix error: 'connection pool exhausted' in database.rs" "Backend Team"

# Include requirements
./myproject_dev.sh "Add pagination to /api/users endpoint. Use cursor-based pagination, max 100 items per page" "Backend Team"
```

### 4. Chain Multiple Requests

For complex tasks:

```bash
# Save each output to a file
./myproject_dev.sh "Plan database schema for blog" "Backend Team" > plan.md

# Review the plan
cat plan.md

# Generate migration
./myproject_dev.sh "Create migration based on plan in plan.md" "Backend Team" > migration.sql

# Review and apply
cat migration.sql
psql -f migration.sql
```

### 5. Validate Output

Always verify AI-generated code:

```bash
# Run tests
cargo test

# Check formatting
cargo fmt --check

# Run linter
cargo clippy

# Validate against governance
./validate_governance_sync.sh
```

---

## 🚀 Advanced Usage

### Piping to Other Tools

```bash
# Save to file
./myproject_dev.sh "task" "role" > output.md

# Pipe to formatter
./myproject_dev.sh "generate json schema" "Backend Team" | jq .

# Pipe to editor
./myproject_dev.sh "create component" "Frontend Team" | vim -
```

### Batch Processing

```bash
#!/bin/bash
# review_all_rust_files.sh

for file in src/**/*.rs; do
  echo "Reviewing $file..."
  ./myproject_dev.sh "Security review of $file" "Security Team" > "reviews/$(basename $file).md"
done
```

### Custom Roles

Add custom roles to your XML:

```xml
<role
  name="ML Engineer"
  stack="Python 3.11, PyTorch"
  focus="ML models, training pipelines"
  service="ml/"
  coverage_target="85%"
/>
```

Then use:
```bash
./myproject_dev.sh "Optimize model training performance" "ML Engineer"
```

### Integration with Other CLIs

```bash
# With git hooks
echo "./validate_governance_sync.sh" >> .git/hooks/pre-commit

# With make
# Makefile
review:
	./myproject_dev.sh "Review changed files" "Security Team"

# With cron (scheduled audits)
0 2 * * * cd /path/to/project && ./myproject_dev.sh "Weekly security audit" "Security Team" >> audit_log.txt
```

---

## 🔍 Troubleshooting

### "No AI API configured"

**Problem**: Wrapper script can't find API key

**Solution**:
```bash
# Set API key
export ANTHROPIC_API_KEY="your-key-here"

# Or edit wrapper script to use different backend
# See [project]_dev.sh lines 50-80
```

### "Permission denied"

**Problem**: Script not executable

**Solution**:
```bash
chmod +x myproject_dev.sh
```

### "System prompt file not found"

**Problem**: Wrong directory or file renamed

**Solution**:
```bash
# Verify you're in project root
ls -la *_system_prompt.xml

# Update script if file renamed
sed -i 's/old_name/new_name/g' myproject_dev.sh
```

### "Output is generic/doesn't follow rules"

**Problem**: Governance not being enforced

**Solutions**:
1. Validate XML is well-formed: `xmllint [project]_system_prompt.xml`
2. Check file is loaded: Add `echo` in wrapper script to confirm
3. Be more specific in task description
4. Specify role explicitly

### "Governance validation fails"

**Problem**: XML and Markdown out of sync

**Solution**:
```bash
# Run validation to see what's missing
./validate_governance_sync.sh

# Update CLAUDE.md with missing rules
# Re-run validation
```

---

## 📊 Usage Metrics

Track your governance system usage:

```bash
# Count AI interactions
grep -c "NEXUS AI DEVELOPER SYSTEM" ~/.bash_history

# Most used roles
grep "myproject_dev.sh" ~/.bash_history | awk '{print $3}' | sort | uniq -c

# Success rate (if logging enabled)
grep "SUCCESS" governance_log.txt | wc -l
```

---

## 💡 Tips & Tricks

1. **Create Aliases**:
   ```bash
   alias review='./myproject_dev.sh "Review for security" "Security Team"'
   alias gentest='./myproject_dev.sh "Generate tests for" "Backend Team"'
   ```

2. **Use Shell Functions**:
   ```bash
   function ai-review() {
     ./myproject_dev.sh "Review $1 for security issues" "Security Team"
   }

   # Usage: ai-review src/api/auth.rs
   ```

3. **Tab Completion** (Bash):
   ```bash
   # Add to ~/.bashrc
   complete -W "Backend-Team Frontend-Team Security-Team DevOps-Team" myproject_dev.sh
   ```

4. **Quick Commands**:
   ```bash
   # Add to project root: Makefile
   ai-review:
   	./myproject_dev.sh "Review changed files: $(git diff --name-only)" "Security Team"

   ai-test:
   	./myproject_dev.sh "Generate tests for $(git diff --name-only)" "Backend Team"
   ```

---

## 📚 Next Steps

- **Customize**: Tailor the governance rules to your project
- **Integrate**: Set up pre-commit hooks and CI/CD
- **Share**: Onboard your team to the governance system
- **Iterate**: Continuously improve your rules based on feedback

---

**Need help?** Check the [main README](../README.md) or [open an issue](https://github.com/your-org/ai-governance-system/issues).
