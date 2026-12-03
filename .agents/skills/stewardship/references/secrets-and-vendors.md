# Encrypted Env Tiers and Vendor Credential Gotchas

## Encrypted env tiers (`dotenvx`)

- Repository `.env.<tier>.enc` files are the sole tier source of truth; change them only through `dotenvx set` / `del`, commit, and redeploy.
- Invoke `bunx @dotenvx/dotenvx@<version>` where uninstalled; the unscoped `dotenvx` npm package is a different tool.
- Always decrypt with `--strict` and never pass `--overload` on deployed targets.
- In application code, load tiers with `parseSync` from `@dotenvx/primitives` (regular `parse` prints private-key prefixes on decryption failure), throw explicitly on the first returned error (`DECRYPTION_FAILED` is reported without throwing), and store literal `$` as `\$` to prevent `$VAR` expansion.
- Store no query strings inside URL env vars; pass connection options in code or separate variables.
- Set `DOTENVX_NO_ARMOR=true` in CI and tier jobs so signed-in CLIs do not report command and key names to dotenvx Armor.
- Because the `dotenvx set` CLI refuses stdin, call the library's `set()` in-process (one key per process) or encrypt new values in a temporary CI workflow using only the tier's public key.
- Create `.env.<tier>` before copying to `.env.<tier>.enc` so the generated key avoids an `_ENC` suffix, confirm `.env.keys` by exit status (dotenvx 2.x may store keys in the OS keychain), and never keep an unencrypted root `.env` under Bun (Bun auto-loads it).
- Vercel project variables override encrypted tier keys; update the encrypted tier, remove the overriding Vercel project variable, and verify a fresh deployment actually runs on the replacement encrypted-tier credential before revoking the old key upstream.
- Run repository scripts against production only via manually dispatched CI workflows.

## Sandbox credential lending

- To let an isolated sandbox (such as Vercel Sandbox) call an authenticated API without exposing the credential inside the guest, inject a random per-command placeholder into the sandbox environment and swap it for the real token in a network/firewall header transform, then reset the policy afterward (deleting the sandbox if the reset fails).

## Commands and endpoints that print raw secrets

Always read these through a strict field filter:

- Inngest `GET /v2/keys/*`
- Vercel `GET /v1/drains`, `vercel project protection --json`, and `vercel curl -v`
- ClickHouse `system.view_refreshes.exception`

## Vendor credential gotchas

- **OpenRouter:** Pass `workspace_id` when creating keys or they land in the shared Default Workspace. Strict BYOK requires `is_byok_only` on each credential plus a provider allowlist guardrail (otherwise OpenRouter falls back to credits). Account-wide Zero Data Retention refuses Claude on the `anthropic` provider. Accounts that have never purchased credits remain on the Free tier (`is_free_tier: true`) and return 402 even on BYOK-only keys. Observability Broadcast starts disabled on new workspaces; enable `is_observability_broadcast_enabled` via workspace update with a management key. Deleting a workspace leaves its BYOK credentials readable under its ID; delete credentials first. Key listings lag deletes; verify deletion via `GET /api/v1/keys/<hash>`. Agent auth errors are frequently exhausted key spend limits; inspect `GET /api/v1/key` before re-authenticating, and check remaining budget as the lower of `GET /api/v1/key` and `GET /api/v1/credits`.
- **Vercel:** Run `vercel curl` only inside a linked checkout that already has a protection-bypass secret; it mints one when absent and, with `--yes` in an unlinked directory, creates a new project.
- **GitHub:** Revoking or reporting a single `gho_` token revokes *every* GitHub CLI token for that account across every host.
- **Anthropic:** Setting a custom `ANTHROPIC_BASE_URL` without `ANTHROPIC_AUTH_TOKEN` sends the stored Claude login token to that host.
- **Stripe CLI:** Operates in the mode of `STRIPE_API_KEY` regardless of `--live`; a live key causes `stripe pay` to move real money.
- **npm:** Never submit the npm 2FA backup code; it freezes publishing for 72 hours.
- **Cloudflare:** Verify and revoke account tokens under `/accounts/<id>/tokens` (`/user/tokens` rejects them). `wrangler deploy --secrets-file` never deletes removed Worker secrets; prune stale ones explicitly.
- **AWS SSO:** Recover an expired refresh token via `aws sso login --use-device-code`.
- **Backblaze B2:** The console's Write Only key preset also grants `deleteFiles`. List keys only with `b2_list_keys` v4 or the `b2` 5.x CLI (v2 and v3 omit newer keys and make live keys look deleted).
- **PostHog:** Mint and delete personal API keys in the signed-in dashboard (the API refuses both when authenticated with a personal key).
- **Notion:** Only the token creator (Developer portal) or an org admin (admin API) can revoke a Notion personal access token.
- **X Activity API:** `like.create` subscriptions require the app owner's OAuth 1.0a token despite docs, and apps lacking an OAuth 2.0 client secret sign webhooks with their consumer secret.
