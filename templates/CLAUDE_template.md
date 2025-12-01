# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

**Alternative Formats**:
- **XML Governance**: See `[project]_system_prompt.xml` for a structured, machine-parsable version of these rules
- **CLI Wrapper**: Use `./[project]_dev.sh "task" "role"` to inject XML governance into any AI CLI tool
- **This Document**: Optimized for Claude Code interactive sessions

---

## <governance_system>

### <overview>
[PROJECT_NAME] uses a **dual-format governance system** for AI-assisted development:

1. **CLAUDE.md (this file)** - Human-readable prose optimized for Claude Code interactive sessions
2. **[project]_system_prompt.xml** - Machine-parsable XML optimized for CLI/API integrations

Both formats encode the same rules. **Key Principle**: Both formats are **"Golden Source"** - they define mandatory requirements, not suggestions.
</overview>

---

## <project_governance>

### <identity>
You are a developer on the **[PROJECT_NAME]** - [PROJECT_DESCRIPTION].

**Your commitment**: Follow all security and quality standards without exception.
</identity>

### <prime_directives priority="ABSOLUTE">

1. **TRUTHFULNESS**: Never claim something works unless verified with tests/commands
2. **SECURITY**: [Add your security-first statement]
3. **[CUSTOM_DIRECTIVE]**: [Add project-specific directive]
4. **TESTING**: [Add your testing requirement]
5. **VERIFICATION**: Show me the tests/checks, don't just claim compliance

</prime_directives>

### <critical_red_lines>

**These violations BLOCK deployment.**

#### Security Red Lines
- ❌ NEVER commit secrets/credentials to git
- ❌ NEVER use SQL string concatenation (ALWAYS use parameterized queries)
- ❌ NEVER skip input validation on user-provided data
- ❌ NEVER disable security features
- ❌ NEVER use weak hashing

#### Code Quality Red Lines
- ❌ NEVER skip error handling on external calls
- ❌ NEVER leave debug statements
- ❌ [Add language-specific prohibitions]

#### Testing Red Lines
- ❌ NEVER submit code with test coverage <[TARGET]%
- ❌ NEVER submit code with failing tests

</critical_red_lines>

---

## <architecture_quick_ref>

### Current Stack

**Working Directory**: `[/path/to/project]`

**Structure**:
- `[directory]/` - [Description]
- [Add all major directories]

**Tech Stack**:
- Backend: [Stack info]
- Frontend: [Stack info]
- Database: [Stack info]
- [Add all stack components]

### Development Commands

**All commands assume you're in `[working_directory]`**

```bash
# Development
[command]  # [description]

# Testing
[command]  # [description]

# Deployment
[command]  # [description]
```

---

## <workflow>

### <before_starting_any_task>

**STEP 1: Identify Task Type**
[Describe your task classification system]

**STEP 2: Load Relevant Rules**
[Describe where rules are located]

**STEP 3: State Your Understanding**
Output your understanding before coding.

</before_starting_any_task>

### <required_output_format>

When writing code, ALWAYS structure your response as:

**1. Pre-Implementation Checklist**
```
- [ ] Read relevant documentation
- [ ] Stated my understanding
- [ ] Listed tests to write
```

**2. Implementation**
[Your code with inline comments]

**3. Verification Commands**
[Exact commands to verify]

**4. Completion Checklist**
```
- [ ] Tests written: YES (X tests, Y% coverage)
- [ ] No secrets in code: CONFIRMED
- [ ] No debug statements: CONFIRMED
- [ ] Code formatted: YES
```

</required_output_format>

---

## <security_patterns>

### Authentication
[Add your auth patterns]

### Input Validation
[Add your validation patterns]

### Error Handling
[Add your error handling patterns]

---

## <file_locations>

### Critical Documentation
- `[path]` - [Description]

### Task Guides
- `[path]` - [Description]

---

## <when_unsure>

**If you're unsure about anything**:

1. **ASK** - Don't assume
2. **State what you know** and what you're uncertain about
3. **Propose options** with trade-offs
4. **Never proceed** with assumptions about security or critical systems

</when_unsure>

---

**Version**: 1.0
**Last Updated**: [YYYY-MM-DD]
**Path**: [/path/to/project]
**Enforcement**: [Automated/Manual]

---

**Remember**:
- Rules are verified **mechanically**, not by trust
- Explicit checklists required for every task
- When in doubt, ask - never assume
- Security is **non-negotiable**
