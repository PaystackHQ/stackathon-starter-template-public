# Organizer notes

Deployment is on **Vercel**, which hosts Next.js natively. Setup for you is minimal.

## 1. Make this repo a template

**Settings → General → Template repository → ✅** so participants can click **Use this
template**. (Forking also works.) Participants can create their copy in their **own GitHub
account** — no org membership is required for deploys to work.

## 2. Tell participants how to deploy

Point them at [GETTING-STARTED.md](GETTING-STARTED.md). The short version: sign in to
[vercel.com](https://vercel.com) with GitHub, **Import** the repo, click **Deploy**. Every
push to `main` redeploys; every PR gets a preview URL. It's free on Vercel's Hobby plan.

## Choosing a billing/ownership model

**Recommended — each team on their own free Hobby account.** Zero cost to you, zero admin,
lowest friction. Caveats: Vercel's Hobby plan is intended for non-commercial use and has
usage limits (fine for a weekend event), and you get no central dashboard over all teams.

**Optional — a Vercel Team you own.** Centralized projects, billing, and visibility across
all teams. Trade-off: Vercel Pro/Team **bills per member seat**, which adds up quickly for a
large cohort. Only worth it if you specifically need central control. To use it: create a
Team at vercel.com, invite participants, and have them import their repo *under the team*
instead of their personal scope.

## Notes

- Nothing in the repo needs Vercel-specific config — Next.js is auto-detected. (You *can*
  add a `vercel.json` later for redirects/headers, but it's not required.)
- If a team needs environment variables (API keys, etc.), those are set per-project in
  **Vercel → Project Settings → Environment Variables**, never committed.
- The pre-commit security review and all Claude Code skills are independent of the deploy
  target and need no changes.
