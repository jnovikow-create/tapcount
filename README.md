# TapCount Goals — GitHub Pages

Static site for App Store Connect **Support** and **Privacy Policy** URLs.

## Live URLs (after publish)

| Field | URL |
|--------|-----|
| Home | https://jnovikow-create.github.io/tapcount/ |
| **Support URL** | https://jnovikow-create.github.io/tapcount/support.html |
| **Privacy Policy URL** | https://jnovikow-create.github.io/tapcount/privacy.html |

## Publish

```bash
cd /Users/jnovikow/TapCount/github-pages
chmod +x publish.sh
./publish.sh
```

Requires:

1. GitHub repo `jnovikow-create/tapcount` (public)
2. Settings → Pages → Deploy from branch **main** / root (or docs)
3. Auth for `git push` (SSH or HTTPS credential)

If the repo does not exist yet:

```bash
# On GitHub.com: New repository → name: tapcount → Public → create (no README)
cd /Users/jnovikow/TapCount/github-pages
./publish.sh
```

Then enable Pages on the `main` branch.
