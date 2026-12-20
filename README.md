# Mriganka Shekhar Saha | Portfolio

Personal portfolio site for Mriganka Shekhar Saha, Senior .NET & Azure Engineer in Melbourne.

**Live site:** https://mrigankasaha2.github.io/

Built with plain HTML, CSS and JavaScript: no framework, no build step and no runtime dependencies. It works on mobile, tablet and desktop.

## Structure

```
index.html              Page content
assets/css/styles.css   Styles (responsive, dark theme)
assets/js/main.js       Mobile menu, scroll reveal, email link
scripts/check-site.sh   Pre-deploy safety checks
.github/workflows/      CI/CD to GitHub Pages
```

## Run locally

```bash
python3 -m http.server 8080
# open http://localhost:8080
```

## CI/CD

Every push to `main` runs `.github/workflows/deploy.yml`:

1. **Check**: safety checks (no phone numbers, secrets or unsafe JS) and HTML validation.
2. **Deploy**: publishes the site to GitHub Pages.

Pull requests run the checks only. See [SECURITY.md](SECURITY.md) for the hardening details.
