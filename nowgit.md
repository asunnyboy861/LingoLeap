# Git Repositories

## Main App (iOS Application)

| Item | Value |
|------|-------|
| **Repository Name** | LingoLeap |
| **Git URL** | git@github.com:asunnyboy861/LingoLeap.git |
| **Repo URL** | https://github.com/asunnyboy861/LingoLeap |
| **Visibility** | Public |
| **Primary Language** | Swift |
| **GitHub Pages** | ✅ **ENABLED** (from `/docs` folder) |

## Policy Pages (Deployed from Main Repository /docs)

| Page | URL | Status |
|------|-----|--------|
| Landing Page | https://asunnyboy861.github.io/LingoLeap/ | ✅ Active |
| Support | https://asunnyboy861.github.io/LingoLeap/support.html | ✅ Active |
| Privacy Policy | https://asunnyboy861.github.io/LingoLeap/privacy.html | ✅ Active |
| Terms of Use | https://asunnyboy861.github.io/LingoLeap/terms.html | ✅ Active |

## Repository Structure

```
LingoLeap/
├── LingoLeap/                    # iOS App Source Code
│   ├── LingoLeap.xcodeproj/      # Xcode Project
│   ├── LingoLeap/                # Swift Source Files
│   │   ├── Views/
│   │   ├── Models/
│   │   ├── Services/
│   │   ├── Utilities/
│   │   └── Resources/Decks/
│   └── ...
├── docs/                          # Policy Pages (GitHub Pages source)
│   ├── index.html
│   ├── support.html
│   ├── privacy.html
│   └── terms.html
├── .github/workflows/
│   └── deploy.yml
├── us.md
├── keytext.md
├── capabilities.md
├── icon.md
├── price.md
└── nowgit.md
```
