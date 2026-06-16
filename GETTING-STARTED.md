# 🚀 Getting started (read me first!)

New to all this? You're in the right place. Follow these steps in order. You do **not**
need to know Next.js, and you do **not** need to pay for anything — deploys are free.

## 1. Make your own copy

1. At the top of this repo on GitHub, click **Use this template → Create a new repository**
   (or **Fork** it).
2. Pick the owner your organizer told you to use — your own account is fine.
3. Give it a name (e.g. `team-rocket-app`) and click **Create repository**.

You now have your own copy. Everything below happens in *your* repo.

## 2. Open it and start building your idea with Claude Code

This template is wired for [Claude Code](https://docs.claude.com/en/docs/claude-code/overview).
Open the project in Claude Code and just **describe what you want** — for example:

> "Add a page where users can submit an idea and see a list of submitted ideas."

Helpful things to say to Claude:
- **"start here"** — runs a guided setup that gets you unstuck.
- **"add a [dialog / form / tabs]"** — installs a polished UI component.
- **"ship it"** — reviews your changes for security, then commits and pushes.

To see your app while you build, run it locally (or use **GitHub Codespaces** — click
**Code → Codespaces → Create codespace** for a ready-to-go editor in your browser):

```bash
npm run setup
npm install
npm run dev
```

If Node is already installed and you want to ensure the right version is active, use the same command:

```bash
npm run setup
```

Then open <http://localhost:3000>. The main page you'll edit is
[`src/app/page.tsx`](src/app/page.tsx) — save it and the browser updates instantly.

## 3. Connect to Vercel (one time, ~1 minute)

Vercel gives your app a public URL for free and redeploys it on every push.

1. Preferred: deploy entirely from the terminal. Run:

   ```bash
   npm install -g vercel
   vercel login
   vercel
   ```

   The CLI can create or link the project for you and deploy it without needing the Vercel web UI.
2. If you prefer the web dashboard, go to [vercel.com](https://vercel.com) and sign in with **GitHub** or **Google**, then **Add New… → Project → Import** your repo and click **Deploy**.
3. After about a minute you'll get a live URL like `https://your-repo.vercel.app`. 🎉

You only do this once. There are **no keys to copy** and nothing to configure.

You can deploy entirely from the terminal with the Vercel CLI:

```bash
npm install -g vercel
vercel login
vercel
vercel --prod
```

If you prefer not to install the CLI globally, use the built-in npm scripts:

```bash
npm run vercel:login
npm run vercel:link
npm run vercel:deploy
```

The initial `vercel` command will link this repo to your Vercel account and create the deploy settings automatically.

## 4. Go live (it's automatic from now on)

Every time changes land on your `main` branch, Vercel rebuilds and redeploys automatically:

1. Make changes (or have Claude make them).
2. Commit and push to `main` — Claude's **ship it** does this for you, or:
   ```bash
   git add -A
   git commit -m "my changes"
   git push origin main
   ```
3. Watch it deploy on your [Vercel dashboard](https://vercel.com/dashboard). Your live URL
   updates in place. Pull requests also get their own preview URL.

That's it. Share the URL. 🎉

## Stuck?

- Type **"start here"** to Claude Code for a guided walkthrough.
- Type **"the build is broken"** and Claude will diagnose it.
- A commit getting blocked with a "SECURITY REVIEW REQUIRED" message is **normal** — say
  **"run the security review"** and Claude handles it, then your commit goes through.
- App not updating? Make sure you pushed to `main` and check the deploy log on your Vercel
  dashboard.
