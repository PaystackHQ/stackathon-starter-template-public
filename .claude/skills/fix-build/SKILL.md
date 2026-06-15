---
name: fix-build
description: Use when the build, dev server, or type check is failing — phrased as "the build is broken", "fix these type errors", "it won't compile", "deploy failed". Reproduces the failure, reads the actual error, and fixes the root cause. Do NOT use to suppress errors with `any`, `// @ts-ignore`, or by disabling lint rules unless the user explicitly asks.
---

# Fix the build

Diagnose and fix a failing build, type check, or lint.

## Steps
1. **Reproduce.** Run `npm run build`. Read the full error — note the file, line, and message. For type-only issues, the error appears in the "Running TypeScript" phase.
2. **Find the root cause.** Open the offending file. Common culprits in this stack:
   - Missing `"use client"` on a component using hooks/state/event handlers.
   - Wrong import path (use the `@/` alias).
   - Type mismatch from React 19 / Next 16 API changes — check `node_modules/next/dist/docs/` if an API differs from what you expect.
   - Server component importing a client-only module.
3. **Fix the cause, not the symptom.** Do not paper over errors with `any` or `@ts-ignore`. If you must, ask the user first.
4. **Re-run** `npm run build` until it passes cleanly.
5. If it builds locally but fails on Vercel, open the build log on the Vercel dashboard. Common causes: an env var that exists locally (`.env.local`) but isn't set in Vercel → Project Settings → Environment Variables, or a case-sensitive import path that works on macOS but not on Vercel's Linux build.
