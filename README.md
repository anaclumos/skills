# Skills

This repository distributes root `AGENTS.md` and `.agents/skills/` to consuming repositories.

## Setup

Add these entries to the consuming repository's `.gitignore`:

```gitignore
/AGENTS.md
/.agents/skills/
```

Run [sync.sh](./sync.sh) to overwrite `AGENTS.md` and `.agents/skills/` with the latest `master` commit:

```sh
curl -fsSL https://raw.githubusercontent.com/anaclumos/skills/master/sync.sh | sh
```

## Automatic sync

Run that command from every hook that prepares or updates a working tree:

- Package manager `postinstall` (such as `scripts.postinstall` in `package.json`)
- Git `post-checkout` (runs on `git clone`, checkout, and `git worktree add`) and `post-merge` hooks
- Worktree creation and workspace bootstrap scripts
