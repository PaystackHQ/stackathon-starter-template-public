---
name: new-feature
description: Use when the user wants to scaffold a new feature, page, or section of the app — phrased as "add a page for X", "build a Y screen", "create a feature that does Z". Creates the route, components, and any needed types following this project's App Router + shadcn conventions, then verifies it renders. Do NOT use for tiny one-line tweaks to existing files.
---

# New feature

Scaffold a new feature end to end in this Next.js App Router project.

## Conventions in this repo
- Routes live under `src/app/<route>/page.tsx`. Use a folder per route segment.
- Reusable UI lives in `src/components/`. shadcn primitives are in `src/components/ui/`.
- Use the `@/` import alias (maps to `src/`).
- Prefer server components; add `"use client"` only when the component needs hooks, state, or browser APIs.
- Style with Tailwind utility classes. Use existing shadcn components (Button, Card, Input, Label, Badge, Sonner toast) before hand-rolling.

## Steps
1. Clarify the feature scope in one line if it is ambiguous.
2. Create the route folder and `page.tsx`. Compose it from shadcn components where possible.
3. Extract any reusable piece into `src/components/`.
4. If the feature needs server data or actions, add an API route at `src/app/api/<name>/route.ts` or a server action — keep it minimal.
5. Run `npm run build` (or rely on the running dev server) to confirm it compiles and renders.
6. Inform the user of the new route path so they can open it.

## Notes
- This is Next.js 16 / React 19. If an API surprises you, check `node_modules/next/dist/docs/` rather than assuming older behavior.
