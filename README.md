# अद्वैतग्रन्थाः — Homebrew Tap

Official Homebrew Cask tap for **[Advaita GranthaaH (अद्वैतग्रन्थाः)](https://advaita-granthaah.github.io/)** — 100% offline Sanskrit Advaita Vedanta study and reading app (`macOS` Universal: Apple Silicon & Intel).

## Install / संस्थापनम्

```bash
brew install --cask GranthaSangraha/tap/advaita-granthaah
```

> **Note on Gatekeeper:** The macOS app is not Apple-notarized. After installing, if macOS Gatekeeper blocks opening it, run once:
> ```bash
> xattr -cr "/Applications/Advaita GranthaaH.app"
> ```
> *(Or allow via **System Settings → Privacy & Security → Open Anyway**.)*

## Upgrade / नूतनीकरणम्

```bash
brew update && brew upgrade --cask advaita-granthaah
```

Every GitHub release in [GranthaSangraha/Advaita-GranthaaH](https://github.com/GranthaSangraha/Advaita-GranthaaH) updates `Casks/advaita-granthaah.rb` with the new version and SHA-256 checksum.

## Uninstall / निष्कासनम्

```bash
brew uninstall --cask advaita-granthaah
# Optional: also remove local preferences and bookmarks
brew uninstall --zap --cask advaita-granthaah
```
