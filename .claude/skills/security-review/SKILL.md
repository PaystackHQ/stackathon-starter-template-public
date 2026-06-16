---
name: security-review
description: Security review of the staged changes before a commit. Use when about to commit, when the pre-commit hook blocks a commit asking for review, or when the user says "security review", "check this for vulnerabilities", "is this safe to commit". Reviews the staged diff for secrets, injection, auth gaps, and other vulnerabilities, then records approval so the commit can proceed.
---

# Security review (pre-commit)

Review the **staged** changes for security problems before they are committed. This skill is enforced by the `PreToolUse` hook in `.claude/settings.json`, which blocks `git commit` until a clean review has been recorded for the exact staged content.

## Steps

1. **Get the staged diff.** Run `git diff --cached`. If nothing is staged, inform the user there is nothing to review and stop.
2. **Review every change** against the checklist below. Read the actual code, not just the diff context — open files where the diff is ambiguous.
3. **Report findings** grouped by severity (Critical / High / Medium / Low). For each: file:line, what's wrong, and the concrete fix.
4. **Fix or escalate.**
   - Critical/High findings: fix them (or ask the user to), then re-stage and re-review. Do **not** approve with unresolved Critical/High issues.
   - Medium/Low: surface them; the user decides whether to fix now.
5. **Record approval** once the review passes (no unresolved Critical/High). Write the hash of the staged content to the marker the hook checks:
   ```bash
   git diff --cached --binary | { command -v shasum >/dev/null && shasum -a 256 || sha256sum; } | awk '{print $1}' > .claude/.security-review-ok
   ```
6. **Then commit.** The hook will now allow the commit. If you stage more changes afterward, the hash changes and the review must run again.

## Checklist

- **Secrets & credentials** — no hardcoded API keys, tokens, passwords, private keys, or connection strings. Check that `.env*` is gitignored and not staged. Flag anything that looks like a real secret.
- **Injection** — SQL/NoSQL injection, OS command injection, XSS (unescaped user input rendered to the DOM, `dangerouslySetInnerHTML`), template injection. User input must be parameterized/escaped.
- **AuthN / AuthZ** — protected routes and API handlers actually check identity and permissions; no missing checks, no client-only gating of sensitive actions.
- **SSRF & path traversal** — user-controlled URLs/paths are validated/allowlisted before fetch or filesystem access.
- **Unsafe deserialization / eval** — no `eval`, `Function()`, unsanitized `JSON`→exec, or untrusted input into dynamic imports.
- **Sensitive data exposure** — no secrets/PII in logs, error messages, or responses; server-only secrets never imported into client components (no `"use client"` file reading process.env secrets).
- **Dependencies** — new deps are reasonable and not obviously malicious/typosquatted.
- **CORS / headers / cookies** — no wildcard CORS on authenticated endpoints; cookies set `httpOnly`/`secure`/`sameSite` where appropriate.

## Notes
- Scope is the **staged diff**, not the whole repo — keep it fast and focused on what's about to ship.
- Never bypass the gate by writing the marker without actually reviewing. The marker means "a real review passed for this exact content."
