# Manual GitHub Deployment Guide

The automated push script encountered authentication issues. Follow these steps to manually deploy to GitHub.

---

## 🔑 Step 1: Get Fresh GitHub Personal Access Token

The existing token in 1Password may be expired. Create a new one:

### A. Create Token on GitHub

1. Go to: https://github.com/settings/tokens/new
2. Token name: `ai-governance-system-deploy`
3. Expiration: Choose appropriate duration
4. Select scopes:
   - ✅ `repo` (Full control of private repositories)
   - ✅ `delete_repo` (Delete repositories)
   - ✅ `workflow` (Update GitHub Actions workflows)
5. Click "Generate token"
6. **COPY THE TOKEN** (you won't see it again!)

### B. Update 1Password

1. Open 1Password
2. Find item: "GitHub Personal Access Token"
3. Update the `token` field with your new token
4. Save

---

## 🚀 Step 2: Create GitHub Repository

### Option A: Using Web Interface (Easiest)

1. Go to: https://github.com/new
2. Repository name: `ai-governance-system`
3. Description: `A portable, structured governance framework for AI-assisted software development`
4. Public repository
5. **Do NOT** initialize with README, .gitignore, or license (we have them)
6. Click "Create repository"

### Option B: Using API

```bash
# Sign in to 1Password
eval $(op signin)

# Get token
GITHUB_TOKEN=$(op item get "GitHub Personal Access Token" --fields token)

# Create repository
curl -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d '{
    "name": "ai-governance-system",
    "description": "A portable, structured governance framework for AI-assisted software development",
    "homepage": "https://github.com/Leipnar/ai-governance-system",
    "private": false,
    "has_issues": true,
    "has_projects": false,
    "has_wiki": false
  }'
```

---

## 📤 Step 3: Push to GitHub

### Navigate to Repository

```bash
cd /home/kai-r2/Documents/Projects/ai-governance-system
```

### Option A: Using Token (Recommended)

```bash
# Get token from 1Password
eval $(op signin)
GITHUB_TOKEN=$(op item get "GitHub Personal Access Token" --fields token)

# Add remote with token
git remote add origin https://${GITHUB_TOKEN}@github.com/Leipnar/ai-governance-system.git

# Push
git push -u origin main

# Create and push tag
git tag -a v1.0.0 -m "Initial release: AI Governance System v1.0.0"
git push origin v1.0.0

# Clean up token from config (security)
git remote set-url origin https://github.com/Leipnar/ai-governance-system.git
```

### Option B: Using SSH (If SSH Key Setup)

```bash
# Add remote with SSH
git remote add origin git@github.com:Leipnar/ai-governance-system.git

# Push
git push -u origin main

# Create and push tag
git tag -a v1.0.0 -m "Initial release: AI Governance System v1.0.0"
git push origin v1.0.0
```

### Option C: Using GitHub CLI (If installed)

```bash
# Install gh CLI if not available
# https://cli.github.com/

# Authenticate
gh auth login

# Create repository and push
gh repo create ai-governance-system --public --source=. --push
git push origin v1.0.0
```

---

## ✅ Step 4: Verify Deployment

Visit your repository:
```
https://github.com/Leipnar/ai-governance-system
```

You should see:
- ✅ 16 files
- ✅ 3,751 lines of code
- ✅ README.md displayed
- ✅ MIT License badge
- ✅ v1.0.0 release tag

---

## 🎨 Step 5: Configure Repository

### Add Topics/Tags

1. Go to repository page
2. Click ⚙️ next to "About"
3. Add topics:
   - `ai-assistant`
   - `code-governance`
   - `claude-code`
   - `chatgpt`
   - `gemini`
   - `code-quality`
   - `automation`
   - `devops`
   - `security`
   - `best-practices`
   - `ai`
   - `governance`

### Enable Features

1. **Issues**: Already enabled ✅
2. **Discussions**: Settings → Features → Enable Discussions
3. **Sponsorships**: (Optional) Settings → Features → Sponsorships

### Add Repository Description

Already set via API or web interface ✅

---

## 📝 Step 6: Create Release

1. Go to: https://github.com/Leipnar/ai-governance-system/releases/new
2. Choose tag: `v1.0.0`
3. Release title: `v1.0.0 - Initial Release`
4. Description:

```markdown
# AI Governance System v1.0.0

First stable release! 🎉

## 🎯 Features

- **Dual-format governance** (XML + Markdown)
- **Automated installation** (one command setup)
- **Drift validation** (keep docs in sync)
- **CLI wrapper** for AI integration
- **Example integrations** (pre-commit, GitHub Actions)
- **Comprehensive documentation** (62 KB total)

## 📦 What's Included

- Installation scripts
- Customizable templates
- Complete documentation (README, SETUP, USAGE)
- Integration examples
- MIT License

## 🚀 Quick Start

```bash
git clone https://github.com/Leipnar/ai-governance-system.git
cd ai-governance-system
./scripts/install.sh myproject /path/to/project
```

## 📚 Documentation

- [README](README.md) - Overview and features
- [SETUP](docs/SETUP.md) - Installation guide
- [USAGE](docs/USAGE.md) - Usage guide
- [CONTRIBUTING](CONTRIBUTING.md) - Contribution guidelines

## 🙏 Acknowledgments

Inspired by enterprise-scale multi-tenant SaaS development needs.

---

**Made with ❤️ for better AI-assisted development**
```

5. Click "Publish release"

---

## 🔍 Troubleshooting

### "Bad credentials" Error

- Token expired → Create new token (Step 1)
- Wrong token → Verify you copied the full token
- Insufficient permissions → Token needs `repo` scope

### "Repository already exists" Error

- Check: https://github.com/Leipnar/ai-governance-system
- If exists, either delete it or use different name
- Or skip creation and just push to existing repo

### Push Rejected Error

```bash
# If you see "Updates were rejected"
git pull origin main --rebase
git push origin main
```

### Permission Denied (SSH)

```bash
# Test SSH connection
ssh -T git@github.com

# If fails, use HTTPS method instead
```

---

## ✨ Success!

Once deployed, your repository will be at:
**https://github.com/Leipnar/ai-governance-system**

Next steps:
- Share on social media
- Submit to awesome lists
- Write a blog post
- Create tutorial videos

---

**Need help?** Open an issue on GitHub or check the [main README](README.md).
