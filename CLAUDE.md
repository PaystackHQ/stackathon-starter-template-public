@AGENTS.md

# Stackathon Starter

A vibe-coding hackathon starter. Optimized for moving fast: clone, prompt Claude Code, push to deploy.

## Stack
- **Next.js 16** (App Router) + **React 19** + **TypeScript**
- **Tailwind CSS v4** + **shadcn/ui** (components in `src/components/ui/`)
- **Vercel** deploy — zero-config, auto-deploys on push to `main`
- Node **22.x** (pinned in `package.json` `engines`; use `nvm use 22` locally)

## Commands
- `npm run dev` — start the dev server (http://localhost:3000)
- `npm run build` — production build + type check (run this before shipping)
- `npm run start` — run the production build locally (Vercel handles prod serving itself)
- `npm run lint` — ESLint

## Layout
- `src/app/` — routes. Each route is a folder with `page.tsx`. Root layout is `src/app/layout.tsx`.
- `src/app/api/<name>/route.ts` — API route handlers.
- `src/components/` — your reusable components.
- `src/components/ui/` — shadcn primitives (editable source — change them freely).
- `src/lib/utils.ts` — the `cn()` class-merge helper.
- Import alias: `@/` → `src/`.

## Conventions
- Default to **server components**. Add `"use client"` only when a component needs hooks, state, effects, or browser APIs.
- Reach for an existing shadcn component before hand-rolling UI. Add more with `npx shadcn@latest add <name>`.
- Style with Tailwind utilities. The toast is wired via `sonner` (`<Toaster />` in the root layout) — call `toast()` from `sonner`.
- Keep it scrappy but working. This is a hackathon — prefer a shipped feature over a perfect abstraction, but never ship a broken build.

## Skills
Prewired skills live in `.claude/skills/`:
- **ship-it** — build-check, commit, push to `main` (Vercel auto-deploys).
- **new-feature** — scaffold a route + components following repo conventions.
- **add-component** — install a shadcn component and wire it in.
- **fix-build** — diagnose and fix a failing build / type error at the root cause.
- **security-review** — review the staged diff for vulnerabilities before committing.
- **mock-database** — stand up a JSON-file mock store for fast prototyping (transparent about its limits), with a path to a real DB.
- **start-here** — guided first-run walkthrough for beginners (run the app, orient, deploy).
- **grill-with-docs** — stress-test a plan against the project's domain model and docs.

## Commit security gate
A `PreToolUse` hook (`.claude/settings.json` → `.claude/hooks/security-precommit.sh`) **blocks `git commit`** until the staged changes have passed a security review. When blocked, run the **security-review** skill; on a clean pass it records approval to `.claude/.security-review-ok` (gitignored) and the commit proceeds. Restaging new changes invalidates the approval and forces a re-review. Claude Code will ask you to approve the project hook the first time.

## Deploying
Deployment is on **Vercel** (zero-config — no `Procfile`/`Dockerfile`/secrets). Each repo is
imported once into Vercel (sign in with GitHub or Google → Import → Deploy); after that every push to
`main` auto-deploys and every PR gets a preview URL. There is no GitHub Actions deploy
workflow. App env vars live in Vercel → Project Settings → Environment Variables. A CLI path
exists too: `npx vercel` can create/link the project and `npx vercel --prod` ships it from the terminal/Claude Code.
Participants: see `GETTING-STARTED.md`. Organizers: see `MAINTAINER-SETUP.md`.

## Gotcha
This is Next.js **16**, not the version in your training data. If an API behaves unexpectedly, read the relevant guide in `node_modules/next/dist/docs/` before assuming older behavior.
