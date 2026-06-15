---
name: mock-database
description: Use when the user needs to store or persist data — phrased as "I need a database", "save submissions", "store users/todos/posts", "persist this", "add a backend for data". Scaffolds a zero-setup JSON-file mock so they can build immediately, while being explicit about its limitations and how to graduate to a real database. Do NOT use when the user explicitly wants a real/production database now — in that case set up Neon/Supabase + an ORM instead.
---

# Mock database (JSON file first)

Hackathon teams need to store data *now*, not spend 30 minutes wiring a database. This skill
sets up a JSON-file-backed store so they can build features immediately — but you must be
**transparent** about the tradeoffs and point them at the real upgrade path.

## Step 0 — Tell the user what you're doing (don't skip this)

Before writing code, say something like:

> "I'll set up a quick JSON-file mock so you can build right away with zero setup. Two honest
> caveats:
> 1. It only truly persists in **local dev**. On Vercel, the serverless filesystem is
>    read-only/ephemeral, so writes won't stick — data effectively **resets on every
>    deploy** (and may not even survive between requests).
> 2. It's single-process and not built for real traffic (no concurrency safety, no querying,
>    no migrations).
>
> That's perfect for prototyping and demos. When you're ready for production, the right move
> is a real database — I recommend **Neon Postgres** (or Supabase) via the Vercel Marketplace
> with **Drizzle**. Say 'set up a real database' and I'll migrate this over."

Get a quick nod, then proceed.

## Step 1 — Scaffold a swappable data layer

Create `src/lib/mock-db.ts` exposing a tiny, async, collection-based API so the call sites
look the same after a real DB swap:

- `getAll<T>(collection)`, `getById<T>(collection, id)`, `create<T>(collection, item)`,
  `update<T>(collection, id, patch)`, `remove(collection, id)`.
- Storage: read/write `data/<collection>.json` (create `data/` if missing). Generate ids
  with `crypto.randomUUID()`.
- **Server-only.** Use it from route handlers (`src/app/api/.../route.ts`) and server
  components/actions, never from a `"use client"` file. Add `import "server-only";` at the top.
- **Be honest at runtime on Vercel:** wrap writes in try/catch. If a write fails (read-only
  FS) or `process.env.VERCEL` is set, fall back to an in-memory store for the life of the
  instance and `console.warn` once that data will not persist. This keeps demos working
  without pretending it's durable.
- Put a header comment at the top of the file:
  `// ⚠️ Mock store — persists only in local dev. Not for production. See README "Going to production".`

## Step 2 — Seed and gitignore sensibly

- If the feature benefits from sample data, write a small `data/<collection>.json` seed and
  commit it (so the deployed demo shows *something* even though new writes won't persist).
- If the data is throwaway, add `data/` to `.gitignore` instead. Ask the user which they want.

## Step 3 — Wire it into the feature

Build the requested feature (form, list, etc.) against `mock-db.ts`. Keep the data shape in a
TypeScript `type` so the eventual ORM models map cleanly.

## Step 4 — Leave the upgrade path in writing

Add a short "Going to production (real database)" section to the README if one isn't there,
noting: provision Neon/Supabase from the Vercel dashboard (**Storage → Create**), it injects
`DATABASE_URL`, then swap `mock-db.ts` internals for Drizzle/Prisma queries — call sites stay
the same. Mention `vercel env pull .env.local` for local access.

## Guardrails
- Never imply the JSON mock is production-ready or durable on Vercel. The transparency in
  Step 0 is the whole point of this skill.
- Keep the mock minimal — don't build a fake ORM. It's a stepping stone, not the destination.
