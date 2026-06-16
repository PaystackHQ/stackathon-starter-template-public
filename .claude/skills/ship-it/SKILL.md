---
name: ship-it
description: Use when the user wants to commit and deploy their work — phrased as "ship it", "deploy this", "push to prod", "go live". Runs a safe build check, commits the current changes, and pushes to main, which triggers an automatic Vercel deploy. Do NOT use for committing work-in-progress the user does not want deployed.
---

# Ship it

Commit the current work and push to `main` so Vercel auto-deploys it.

## Steps

1. **Verify it builds.** Run `npm run build`. If it fails, stop and fix the errors before shipping — do not push a broken build.
2. **Review the diff.** Run `git status` and `git diff` so you know what is going out.
3. **Commit.** Stage the relevant files (avoid `.env*`, secrets, and large binaries) and write a concise message describing the change. The pre-commit security review may run here — let it.
4. **Push.** `git push origin main`.
5. **Confirm the deploy started.** Inform the user the push succeeded and that Vercel is now redeploying. Point them to their Vercel dashboard (https://vercel.com/dashboard) for the live URL and build log.

## Notes
- Deployment is on **Vercel** and triggers automatically on every push to `main` (and a preview URL for every PR). There is no GitHub Actions deploy workflow and no credentials to configure.
- This requires the repo to be linked in Vercel. If it is not linked yet, run `npx vercel` from the project folder to create/link the project and deploy it without using the web UI. The push still lands on GitHub; it just won't deploy until the repo is connected.
- To deploy without pushing (e.g. a quick preview from the terminal), `npx vercel` links the project and `npx vercel --prod` ships it.
