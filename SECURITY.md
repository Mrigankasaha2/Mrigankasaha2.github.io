# Security

This is a static site with no backend, no forms, no cookies and no third-party scripts, fonts or trackers.

Hardening in place:

- **Content Security Policy** (`default-src 'none'`, scripts and styles only from this site, no inline code).
- **No dependencies** shipped to the browser. The only tool used in CI (`html-validate`) is pinned to an exact version.
- **GitHub Actions pinned to commit SHAs**, least-privilege `permissions`, and `persist-credentials: false` on checkout. Dependabot keeps the actions up to date.
- **Pre-deploy checks** (`scripts/check-site.sh`) block phone numbers, secrets, unsafe DOM APIs, inline handlers and unsafe `target="_blank"` links.
- Email address is assembled at runtime to reduce scraping; **no phone number is published**.

To report a problem, please contact the owner through LinkedIn.
