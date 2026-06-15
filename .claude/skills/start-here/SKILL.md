---
name: start-here
description: Guided first-run onboarding for beginners who just created their repo from this hackathon template. Use when the user says "start here", "help me get started", "I'm new", "how do I begin", "set this up", or seems unsure what to do first. Gets the dev server running, orients them to the project, and explains how building and deploying work.
---

# Start here

The user is likely a beginner who just made their copy of the hackathon template. Be warm,
concise, and concrete. Do one thing at a time and confirm it worked before moving on. Avoid
jargon; when you must use a term, explain it in a half-sentence.

## Flow

1. **Check the toolchain.** Run `node -v`. If it's not 18+ (ideally 22), tell them to use
   Node 22 — if `nvm` is available, `nvm use 22`; otherwise point them to nodejs.org or
   suggest GitHub Codespaces (no install needed).
2. **Install dependencies.** Run `npm install` if `node_modules` is missing.
3. **Start the dev server.** Run `npm run dev` (in the background) and tell them to open
   <http://localhost:3000>. Confirm they can see the starter landing page.
4. **Orient them.** In one short paragraph: the page they see is `src/app/page.tsx`; saving
   it updates the browser live; reusable buttons/cards/etc. live in `src/components/ui/`.
5. **Show them how to build.** Invite them to describe a feature in plain English and tell
   them you'll build it. Mention the helper skills: `add-component`, `new-feature`,
   `fix-build`, and `ship-it`.
6. **Explain deploying.** Deployment is on Vercel and it's free. One time, they import the
   repo at vercel.com (Sign in with GitHub → Import → Deploy) — see GETTING-STARTED.md step 3.
   After that, every push to `main` auto-deploys and the live URL is on their Vercel
   dashboard. The `ship-it` skill does the commit + push for them.
7. **Set expectations on the security gate.** The first commit may be blocked with a
   "SECURITY REVIEW REQUIRED" message — that's intentional. When it happens, run the
   `security-review` skill; it's quick and then the commit proceeds.

## Guardrails
- Auto-deploy works from any GitHub account — it just needs the one-time Vercel import. If
  the app isn't deploying, the most likely cause is the repo was never imported into Vercel
  (GETTING-STARTED.md step 3), not where it lives.
- Don't dump all seven steps at once. Walk through them, checking in as you go.
- If something errors, explain what happened in plain language and fix it with them.
