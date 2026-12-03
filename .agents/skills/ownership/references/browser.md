# Browser Automation Gotchas

## Session hygiene and privacy

- Block images, media, and fonts unless a step must inspect them visually.
- Open sessions one at a time and hold at most four concurrently. Name the session on every call, keep launch flags unchanged, and run every call for a session from the same working directory (changing checkout launch flags relaunches the browser). Never run `close --all`.
- On Browserbase, pass `--cdp <connectUrl>` on every `agent-browser` call (omitting it launches local Chrome even with a live daemon). Live view links come from `debuggerFullscreenUrl` in `GET /v1/sessions/<id>/debug` and die with the session; keep the session alive until CAPTCHA resolution finishes. Stealth uses `verified` (not deprecated `advancedStealth`) and requires the Scale plan (lower plans return 403).
- Before typing an email address on any page carrying a Google tag, abort requests to `doubleclick.net` and to `google.com` (or its subdomains) whose path starts with `/pagead/`, `/ccm/`, `/rmkt/`, or `/gmp/conversion` or equals `/g/collect`; generic ad-block flags miss them and the tag can hash and exfiltrate the email to Google Ads.

## Credentials on screen

- Accessibility snapshots print filled input values and some test-mode API keys (such as Stripe's) verbatim; inspect sensitive pages through a masking JS `eval`, and never run `cookies` or `cookies get`.
- Tab lists and `get url` expose bearer tokens in portal URLs (such as Stripe portals); read those tabs via page text only.
- `set headers` sends headers to every origin; pass auth or deployment-bypass headers only via `open --headers`.
- Fill passwords and one-time codes via `fill` (never `type`, which echoes) delivered over stdin via JSON batch with command omission so secret values never enter shell command lines.

## Sign-ins and DOM probes

- **Google passkey prompts:** Click "Try another way" via `eval` and select Authenticator via `div[data-challengetype="6"]` scrolled into view.
- **Mailbox OTPs:** Extract verification codes into a file or variable and type them unseen; never print inbox previews or raw codes.
- **GitHub Mobile 2FA:** Accepting the password immediately triggers a GitHub Mobile push when GitHub Mobile is the preferred factor; announce that push as a side effect beforehand, enter the TOTP code, and leave the push unanswered.
- **Static text:** Interactive snapshots (`snapshot -i`) drop static text; read `document.body.innerText` before concluding text is missing.
- **File uploads:** Remote browser `upload` commands can miss file inputs; attach a `File` via `DataTransfer` inside `eval`.
- **Custom date inputs (e.g. GitHub token expiry):** `fill` and typing can be ignored; set the value through the native `HTMLInputElement` value setter and dispatch `input` and `change` events.
- **Analytics and headless CSS:** `posthog-js` suppresses events when `navigator.webdriver` is `true` (redefine before first navigation or read the dashboard). Headless Chrome reports `hover: none` and `pointer: none`, and scripted focus after a pointer click does not match `:focus-visible`; press `Tab` before checking focus styles.
