# Skills

This repository distributes root `AGENTS.md`, the skills in [skills/](./skills), and external skill packages listed in [deps.txt](./deps.txt) to consuming repositories.

## Install with GitHub CLI

Install the skills with `gh skill install`, then keep them current with `gh skill update`:

```sh
gh skill install anaclumos/skills --all
gh skill update --all
```

Pass `--agent` and `--scope` to `gh skill install` to choose the agent and install location. The repository has no release tags, so both commands track the latest `master` commit. `gh skill update --all` skips skills without source metadata, such as those copied by `sync.sh` or by hand. Install them once with `gh skill install` so updates can find them.

## Sync into a repository

Add these entries to the consuming repository's `.gitignore`:

```gitignore
/AGENTS.md
/.agents/skills/
```

Run [sync.sh](./sync.sh) with `git` and `npx` (Node.js 22.20 or newer) available to overwrite `AGENTS.md` and `.agents/skills/` with the latest `master` commit and every package in [deps.txt](./deps.txt):

```sh
curl -fsSL https://raw.githubusercontent.com/anaclumos/skills/master/sync.sh | sh
```

## Dependencies

List external skill packages one per line in [deps.txt](./deps.txt) using any remote Git source format supported by `npx skills add --json` (such as `owner/repo`, `owner/repo#ref`, `owner/repo@skill`, or a Git URL). Relative local paths and well-known HTTP skill URLs are not supported. The script skips blank lines and lines starting with `#`. Skills in `skills/` override external skills with the same name.

## Automatic sync

Run that command from every hook that prepares or updates a working tree:

- Package manager `postinstall` (such as `scripts.postinstall` in `package.json`)
- Git `post-checkout` (runs on `git clone`, checkout, and `git worktree add`) and `post-merge` hooks
- Worktree creation and workspace bootstrap scripts
