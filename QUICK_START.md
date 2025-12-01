# AI Governance System - Quick Start

## 🚀 Deploy to GitHub

This repository includes an automated deployment script that uses 1Password CLI to securely handle GitHub credentials.

### Prerequisites

1. **1Password CLI** installed
   ```bash
   # Check installation
   op --version
   ```

2. **GitHub Personal Access Token** stored in 1Password
   - Create token at: https://github.com/settings/tokens
   - Required scopes: `repo`, `delete_repo` (for repository creation)
   - Store in 1Password with item name like "GitHub" or "GitHub Token"

3. **Git repository** initialized (✅ already done)

### Deploy Now

```bash
# Navigate to repository
cd /home/kai-r2/Documents/Projects/ai-governance-system

# Run deployment script
./push-to-github.sh
```

The script will:
1. ✅ Sign in to 1Password (interactive)
2. ✅ Retrieve your GitHub token
3. ✅ Create GitHub repository
4. ✅ Push all code to GitHub
5. ✅ Create v1.0.0 release tag

### Manual Deployment (Alternative)

If you prefer to push manually:

```bash
# 1. Create repository on GitHub first
#    https://github.com/new
#    Repository name: ai-governance-system

# 2. Get token from 1Password
eval $(op signin)
GITHUB_TOKEN=$(op item get "GitHub" --fields password)

# 3. Add remote and push
git remote add origin https://YOUR_USERNAME@github.com/YOUR_USERNAME/ai-governance-system.git
git push -u origin main

# 4. Create release tag
git tag -a v1.0.0 -m "Initial release"
git push origin v1.0.0
```

---

## 📦 What's Being Deployed

```
ai-governance-system/
├── README.md (10 KB) - Main documentation
├── LICENSE (MIT)
├── CONTRIBUTING.md - Contribution guidelines
├── DEPLOYMENT_GUIDE.md - Detailed deployment guide
├── push-to-github.sh - This deployment script
│
├── docs/
│   ├── SETUP.md (15 KB) - Installation guide
│   └── USAGE.md (18 KB) - Usage guide
│
├── scripts/
│   ├── install.sh - Automated installer
│   └── validate_governance_sync.sh - Validator
│
├── templates/
│   ├── system_prompt_template.xml
│   ├── CLAUDE_template.md
│   └── dev_wrapper_template.sh
│
└── examples/
    ├── pre-commit-hook.sh
    └── github-action-governance.yml
```

**Total**: 14 files, 3,876 lines, ready for production

---

## ✅ Post-Deployment Checklist

After pushing to GitHub:

- [ ] Visit repository: `https://github.com/YOUR_USERNAME/ai-governance-system`
- [ ] Add repository description
- [ ] Add topics/tags: `ai`, `governance`, `claude`, `code-quality`, `automation`
- [ ] Enable Issues
- [ ] Enable Discussions (optional)
- [ ] Create release from v1.0.0 tag
- [ ] Add README badges
- [ ] Share on social media

---

## 📞 Need Help?

- **1Password CLI docs**: https://developer.1password.com/docs/cli/
- **GitHub API docs**: https://docs.github.com/en/rest
- **Repository README**: See README.md for full documentation

---

**Ready to deploy?** Run `./push-to-github.sh` now! 🚀
