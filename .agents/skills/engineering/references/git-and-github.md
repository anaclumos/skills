# Git, GitHub, and Shipping Gotchas

## GitHub API (`gh api`)

- Prefer REST via `gh api` over `gh pr` and `gh issue`, which consume the shared GraphQL budget.
- Check read calls by exit status or exact value, never empty stdout.
- `gh pr list --json files` can return stale data; fetch current pull request files via `gh api repos/<repo>/pulls/<n>/files --paginate`.
- `gh api` writes error bodies to stdout and exits 1; read the HTTP status from stderr.
- `gh api --jq` does not accept `--arg`; pipe stdout into `jq --arg`.
- `--paginate --jq` evaluates per page; combine pages with `--paginate --slurp` piped to `jq`.
- `--jq .body` appends a trailing newline; compare against `<(cat <file>; echo)`.
- `-f draft=false` sends the truthy string `"false"` and opens a draft PR that REST cannot mark ready; pass typed `-F draft=false`.
- `gh api rate_limit` can show remaining quota while writes fail 403 on a secondary limit; inspect `X-Ratelimit-Remaining` via `gh api -i`, and on 403 wait for reset before retrying.
- Outside a checkout, pass `--repo` to `gh pr view` and `gh pr checks`, and never submit an empty body file (it wipes the body).
- `orgs/<org>/personal-access-tokens` requires a GitHub App token; user tokens receive 404.
- Create a GitHub App and its private key without downloading files via the manifest flow: POST a `manifest` form to `https://github.com/settings/apps/new` while signed in, confirm, then exchange the redirect `code` via unauthenticated `POST /app-manifests/{code}/conversions` for the App ID, slug, and PEM.
- Making a public repository private or deleting it leaves forks serving leaked commits; rewrite history while public. Edited issue and PR bodies keep prior revisions public until "Delete revision from history" is clicked on github.com.

## GitHub Actions

- Jobs refused for billing fail in seconds with zero steps; only the job annotations explain why.
- Invalid workflow YAML (such as an unquoted `": "` inside a plain `run:` scalar) silently starts no run and reports no failure.
- Job-level `env:` referencing `runner` silently invalidates the workflow, and steps omitting `shell: bash` run without `pipefail`.
- Hosted `ubuntu-slim` runners hard-kill every job at 15 minutes regardless of `timeout-minutes`.
- Renaming a job's `name:` renames its check context; update ruleset required checks in the same change.
- `gh workflow run <file> --ref <branch>` runs the branch copy only when the default branch's copy already declares `workflow_dispatch`.
- Passing `-F return_run_details=true` to the dispatch API returns the new run ID immediately (run titles are unavailable while queued).
- Filtered workflow-run listings silently cap at 1,000 runs.
- Push failure `GH013` indicates a ruleset rejection, typically a branch naming pattern.
- `gh api actions/jobs/<id>/logs` prints nothing and exits 1 without `--allow-escape-sequences`, which also lets you read a finished job's log while sibling jobs in the same run are still executing.

## Pushes and shared checkouts

- A push exiting 137 or a merge `PUT` / PR `POST` returning 5xx or empty output may still have succeeded; verify via `git ls-remote`, `merged_at`, or `pulls?head=` before retrying.
- GitHub starts no `pull_request` run on a head that conflicts with the default branch; pre-check with `git merge-tree --write-tree origin/<default> HEAD`.
- Diff against `origin/<default>` after `git fetch`, and exclude private tool refs from `git log --all` with `--exclude='refs/<namespace>/*'` before `--all`.
- When CI runs on `ready_for_review` with cancel-in-progress concurrency, marking a draft ready cancels the in-flight run on the same head; mark ready before the final push.
- If a push repeatedly fails with `fatal error in commit_refs_rules`, construct the commit via the Git Data API (blobs, tree, commit) and fast-forward the branch ref.
- A PR stuck on an old head with no CI after the branch moved resyncs when closed and reopened.
- To ship clean hunks from a dirty shared checkout without touching uncommitted work: load `origin/<default>` into a temporary `GIT_INDEX_FILE`, apply your diff with `git apply --cached -3` (resolving conflicts in a scratch copy), then run `write-tree`, `commit-tree`, and push to a new branch. Local pre-push hooks inspect the working tree rather than the synthetic commit, so format working-tree edits instead of passing `--no-verify`.

## Base merges, stacks, and Merge Queue

- After every base merge, grep for 7- and 8-character conflict markers and verify edited declarations appear once; merging after a parent squash can duplicate code with no conflict markers.
- Before pushing a stacked branch, verify cross-branch signature changes and same-module symbol collisions (clean merges break builds without conflicts) and regenerate generated files wherever two input-changing branches meet.
- GitHub ignores `.gitattributes` merge drivers; verify mergeability with `git --attr-source=4b825dc642cb6eb9a060e54bf8d69288fbee4904 merge-tree`.
- In a base merge, `git checkout --ours <path>` discards the base branch's clean edits to that file.
- Resolve `bun.lock` conflicts from the feature branch's own lockfile plus `bun install`, never from the base branch's lockfile.
- Squash against `git merge-base HEAD origin/<default>`, since `git reset --soft origin/<default>` on a stale branch stages reverts.
- Retarget stacked PRs to the default branch before deleting their base branch, because deleting the base auto-closes stacked PRs and closed PRs cannot be retargeted.
- Base squash-merged trains on the default branch or already-landed commits, never an open branch awaiting squash. When updating a stacked branch after its base squash-merges onto the default branch, rebase onto `origin/<default>` (`git rebase --onto origin/<default> <old-base>`) or rely on Merge Queue per `AGENTS.md` §4 rather than pushing back-merges or using `merge -s ours` (which silently discards newer upstream commits).
- Fast-forward shared checkouts with `git fetch --no-write-fetch-head && git merge --ff-only @{upstream}` to avoid parallel `FETCH_HEAD` races.
- Evaluate head readiness across both check runs (`commits/<sha>/check-runs?filter=latest`) and commit statuses (`commits/<sha>/status`, required for producers such as Vercel that report via commit statuses rather than check runs). Match every required check against its configured app or workflow source rather than trusting the highest run ID by display name alone, treat `conclusion: null` as still running, and treat duplicate ambiguous check names as unresolved.
- Read the merge SHA from `git rev-parse origin/<branch>` after fetching (the API head lags pushes and returns 409). A squash merge returning 405 `Base branch was modified` typically succeeds on one retry with the same SHA.
- Explicitly pass `commit_title` and `commit_message` on squash merges so `COMMIT_MESSAGES` repositories do not concatenate raw commit bodies and trailers.
- Use GraphQL `enqueuePullRequest` / `dequeuePullRequest` for Merge Queue; queued branches reject pushes until dequeued.
- When removing a required CI job, keep a same-name stub with `if: false` until the ruleset drops it, or merge groups wait out the timeout.
- Dependabot rewrites PR bodies on rebase (restore custom sections) and deletes group heads on regroup (check `git ls-remote --exit-code` before pushing).

## Deploy verification

- Because concurrency cancels superseded production runs, verify a deploy on the newest successful production run whose head contains the merge commit.
- Verify Cloudflare Workers deploys via the merge commit's GitHub Deployment reaching `success` in `GET /repos/<repo>/deployments?sha=<sha>` (a newer merge may already have replaced the live version).
- Verify Vercel deploys with a cache-busting fetch matching a marker emitted only by the new code, reading the serving deployment from `GET /v13/deployments/<domain>` (never `targets.production`). Vercel reports via commit statuses (`startswith("Vercel")`), not check runs.
