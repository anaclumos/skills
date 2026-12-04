# Host, CI, Cloud, and Shell Gotchas

## Linux, systemd, macOS, and networking

- From `systemd` 262, `systemctl --user stop a b` queues one transaction and stops *nothing* if either unit is not loaded; stop one unit per call.
- `EnvironmentFile=` rejects `export ` prefixes and logs rejected lines verbatim, secrets included; store bare `KEY=value` lines only.
- User systemd units lack `~/.bun/bin` and `mise` shims on `PATH`; reference absolute binary paths.
- Run heavy jobs (screen capture) and long-lived daemons (browser daemons) in their own `systemd-run --user` unit with `MemoryMax` so they survive session scope restarts, and judge exit status from logs or a `.exit` file because collected units report `Result=success` regardless of exit code. Jobs that must survive reboot belong in `~/.config/systemd/user` with `Restart=on-failure`, enabled under `default.target`, with lingering on.
- A Bun child writing to a systemd `Accept=yes` socket leaves the descriptor non-blocking, causing subsequent `cat` reads to fail with `Resource temporarily unavailable`; capture child output via command substitution and print from the wrapper.
- Fork failures with `EAGAIN` indicate the cgroup hit `pids.max`, not OOM or a code bug.
- `earlyoom` ranks victims by `oom_score` (heavily skewed by `oom_score_adj`), killing child workers while larger processes grow; run with `--sort-by-rss`.
- An untrusted `mise.toml` breaks every shim in its checkout until listed in `MISE_IGNORED_CONFIG_PATHS`.
- macOS Screen Sharing `launchctl bootstrap` can return `Bootstrap failed: 5: Input/output error` even when loaded; verify by checking whether port 5900 is listening.
- Querying a DNS name before creating its record caches `NXDOMAIN` locally for the zone's SOA TTL; verify newly created records against authoritative name servers or a public resolver.
- Never restart or replace `tailscaled` over a Tailscale SSH session.

## Containers, VMs, and CI runners

- Docker Compose publishes ports on `0.0.0.0`, and `up --wait` returns before a service without a `healthcheck` is actually listening.
- MinIO's Docker Hub images are gone; verify any S3-compatible CI substitute actually enforces `If-None-Match: *` (several accept and silently ignore it).
- Caches saved under `gh-readonly-queue` refs are never restorable; configure merge-group jobs to restore caches read-only.
- Shared CI runner IPs hit Docker Hub `toomanyrequests` on unauthenticated pulls; mirror base images through GHCR.
- Inspect host CPU steal share before calling a slow CI run a code regression.
- GitHub's standard `-arm` Linux runners work in private repositories; build `arm64` images natively instead of emulating under QEMU.
- Run Tart VM runner guests with `--no-graphics` (`--vnc-experimental` crashes), and run QEMU TCG desktop guests with `-cpu Nehalem` (`-cpu max` crashes Mesa llvmpipe).

## Cloud: AWS, Kubernetes, and Temporal

- Static `AWS_*` variables and pod web-identity env vars override `AWS_PROFILE`; unset them and prove active identity with `aws sts get-caller-identity`.
- Kubernetes server-side dry run is strictly the `dryRun=All` query parameter; flags placed elsewhere delete for real.
- `kubectl get secrets -o jsonpath` downloads every Secret payload; list names only via the `PartialObjectMetadataList` `Accept` header.
- KServe `InferenceService` can show `READY True` with 0 replicas; check ready pod count for real capacity.
- EKS `kubectl port-forward` drops after roughly 350 seconds; reconnect on long runs and classify isolated mid-stream drops as transport.
- Gate new Temporal activity input fields until every worker runs the new build, because older workers drop unknown fields.
- **CloudFormation:** `aws cloudformation wait stack-rollback-complete` waits for `UPDATE_ROLLBACK_COMPLETE`; after a failed create, poll `describe-stacks` for `ROLLBACK_COMPLETE`. `--template-body` rejects payloads over 51,200 bytes; upload to S3 and deploy via `--template-url`. Diff live `get-template` against the candidate template by resource before describing stack changes. Template rule `Fn::Contains` compares strings (`Ref` converts `Number` parameters to strings, so quote list values) and broken rules fail only at change-set *execution*, never creation.
- **AWS service integrations:** `Ref` on `AWS::S3Vectors::VectorBucket` returns its ARN (extract name via `!Select [1, !Split ["/", !Ref Bucket]]`). `AWS::ECS::ExpressGatewayService`'s `Endpoint` starts with `https://`; extract the host via `!Select [2, !Split ["/", ...]]` for Step Functions `http:invoke`. ECS Express custom domains require an ACM cert on the Express ALB HTTPS listener, a host-header listener rule, and a Route 53 alias outside the service resource. Validate substituted ASL definitions with `aws stepfunctions validate-state-machine-definition` before stack creation. Distributed Map HTTP tasks execute as `stateMachine:<name>/<map run label>` and need `states:InvokeHTTPEndpoint` on `stateMachine:<name>/*`; their S3 `ListObjectsV2` reader emits `Etag` (not `ETag`) and epoch-second `LastModified`, requiring projection before SDK-typed APIs. Bedrock `StartAsyncInvoke` requires `bedrock:InvokeModel` on `async-invoke/*` as well as the model/profile ARN. EventBridge Pipes filters reject `{"suffix": {"equals-ignore-case": ...}}` despite docs; list lowercase and uppercase plain `suffix` patterns. S3 `ListBuckets` returns `BucketRegion` only when paginated (`MaxBuckets` set). AWS SDK JS Pricing `GetProducts` returns lazy JSON string objects; call `String()` before `JSON.parse`. AWS CLI prints Step Functions `startDate` in local timezone; compare its first 19 characters against local `date +%FT%T`, not `date -u`.

## Audit observability gotchas

- While a Sentry organization's error quota is exceeded, Sentry drops every new error and opens no issues; only `stats_v2` outcome counts expose ongoing error volume.
- Failed TanStack Start server functions appear in Sentry, not Vercel logs.
- Vercel Web Analytics counts Googlebot smartphone renders; count human visitors with `vercel metrics vercel.analytics.page_view.count --aggregation unique/visitorId`, excluding Google's network.
- Upstash daily billing includes a flat daily share of paid limit raises (such as `db_max_request_size` above 10 MB) that no usage counter reports.

## Shell, zsh, and agent-environment gotchas

- Under `timeout`, `xargs`, or `sudo`, `command grep` exits 127; invoke `/usr/bin/grep`. Use `grep -a -F` when probing files that may contain binary bytes.
- In `zsh`: avoid zsh-only expansion flags; write `"${c}:refs/heads/x"` (not `"$c:refs/..."`, which triggers the `:r` modifier); never store a multi-word command prefix in a scalar variable (zsh does not word-split unquoted vars); never name a script variable `path` (tied to `PATH`); quote globs meant for programs (`--include='*.tsx'`); use `set -o pipefail` (zsh uses lowercase `pipestatus`, leaving `PIPESTATUS` empty).
- `${VAR:-default}` terminates at the first unquoted `}`; keep JSON defaults in plain variables.
- `sort | head` under `pipefail` exits 141 (`SIGPIPE`) when `head` closes early; use `sed -n '1,15p'` when the pipeline must succeed.
- Pass `< /dev/null` to stdin-reading commands (`ssh`, etc.) inside `while read` loops so they do not consume loop input.
- Do not append `&` inside a background-execution tool call (it returns exit 0 immediately).
- Programmatic file-edit tools can convert four-digit `\u` escapes into literal characters, trim trailing spaces/tabs (dropping empty trailing TSV columns), and strip space-only blank context lines in patch files; verify diffs with `cmp` or `git apply --check`.
- `vercel` CLI commands can hang on expired logins or nested plugin probes; run `vercel whoami` under a short timeout first.
