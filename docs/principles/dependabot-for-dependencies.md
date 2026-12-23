# Dependabot watches every dependency file

When a project gets dependencies, it gets `.github/dependabot.yml`. A dependency nobody watches stays on the version it was added with, and its security fixes go unnoticed. Issue [#23](https://github.com/petyaferreira/hodommarch/issues/23) adds the file.

## Rules

- Every folder with a committed `package.json` has an entry. Moving or removing the file updates the entry.
- Commit the lockfile (`pnpm-lock.yaml`).
- Install third-party libraries from npm, never from a CDN, where nothing tells us about new versions.

## Repo settings

`dependabot.yml` only drives the weekly updates. Alerts and security fixes are repo settings and may be off in a new repo. Petya switches them on, from the repo folder:

```bash
gh api -X PUT "repos/{owner}/{repo}/vulnerability-alerts"
gh api -X PUT "repos/{owner}/{repo}/automated-security-fixes"
```

Or by hand: Settings, Advanced Security, Dependabot alerts and Dependabot security updates.
