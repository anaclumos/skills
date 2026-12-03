# Testing Gotchas

## Playwright

- Pin `workers` in CI and run end-to-end suites against the production build.
- Disable video recording, configure traces with `{ mode: 'retain-on-failure', screenshots: false }`, and omit `--disable-gpu`.
- `toBeVisible()` treats `opacity: 0` elements as visible; assert visitor visibility with `checkVisibility({ opacityProperty: true })`.
- React streaming can leave hidden SSR copies in the DOM; scope text assertions inside a landmark and read visible text only.
- `posthog-js` drops all events under a `HeadlessChrome` user agent or `navigator.webdriver === true`; override both in specs asserting analytics.

## Vitest, Bun, and Wrangler

- Pass a distinct `--fsModuleCachePath` to concurrent Vitest invocations, since a shared cache crashes with `ENOTEMPTY`.
- Set `optimizeDeps: { force: true }` in Vitest Browser Mode projects to avoid mid-run Vite re-optimization failures.
- `bun test` silently ignores unknown flags and `bunfig.toml` `[test] timeout`; always pass `--timeout` on the command line.
- `mock.module` leaks across files within a single `bun test` invocation; run suites that mock modules with `--isolate`.
- `bun test` and `bun check` change output formatting when `CLAUDECODE` or `AGENT` is set; assert summary lines and exit codes rather than raw layout.
- `randomUUIDv7()` is not guaranteed monotonic within the same millisecond; sort minted IDs when asserting order.
- Wrangler's `createTestHarness` routes outbound Worker fetches through Node's `fetch`, which auto-follows redirects; intercept and pass 3xx responses through explicitly when testing Worker redirect handling.

## Processes, timezones, and logs

- Reproduce load-only timeout stalls deterministically in CI by sending `SIGSTOP` to the awaited process (or process group) past the budget and then `SIGCONT`; noisy CPU neighbors starve nothing while cores sit idle.
- Prove a binary was never launched by placing a marker-writing trap script first on `PATH`, never by sampling process lists.
- Test local-date boundary bugs under `TZ=Pacific/Honolulu` before 10:00 UTC and `TZ=Pacific/Kiritimati` after 10:00 UTC.
- Make a polled test's inverted copy assert a value the system can never settle to (such as `toStrictEqual(['never'])`).
- A single `journalctl` invocation can skip a rotating journal file mid-read and still exit 0; poll the journal until a deadline.
