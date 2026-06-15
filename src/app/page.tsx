import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";

const features = [
  {
    title: "Next.js 16 + React 19",
    description: "App Router, TypeScript, and server components ready out of the box.",
  },
  {
    title: "Tailwind v4 + shadcn/ui",
    description: "Drop-in accessible components. Add more with `npx shadcn@latest add`.",
  },
  {
    title: "Claude Code prewired",
    description: "CLAUDE.md and a set of generic dev skills under .claude/skills.",
  },
  {
    title: "Zero-config Vercel deploy",
    description: "Import once, then every push to main ships a live URL. No secrets, no setup.",
  },
];

export default function Home() {
  return (
    <main className="flex flex-1 flex-col items-center justify-center gap-12 px-6 py-20">
      <section className="flex max-w-2xl flex-col items-center gap-6 text-center">
        <Badge variant="secondary" className="rounded-full px-4 py-1">
          Vibe-coding hackathon starter
        </Badge>
        <h1 className="text-balance text-4xl font-bold tracking-tight sm:text-6xl">
          Ship your idea before the coffee gets cold.
        </h1>
        <p className="text-balance text-lg text-muted-foreground">
          A batteries-included Next.js template wired for Claude Code and
          automatic Vercel deploys. Clone it, prompt it, push it.
        </p>
        <div className="flex flex-wrap items-center justify-center gap-3">
          <Button
            size="lg"
            render={
              <a href="https://docs.claude.com/en/docs/claude-code/overview">
                Build with Claude Code
              </a>
            }
          />
          <Button
            size="lg"
            variant="outline"
            render={<a href="https://nextjs.org/docs">Next.js docs</a>}
          />
        </div>
      </section>

      <section className="grid w-full max-w-4xl gap-4 sm:grid-cols-2">
        {features.map((feature) => (
          <Card key={feature.title}>
            <CardHeader>
              <CardTitle>{feature.title}</CardTitle>
              <CardDescription>{feature.description}</CardDescription>
            </CardHeader>
          </Card>
        ))}
      </section>

      <section className="w-full max-w-2xl">
        <Card>
          <CardHeader>
            <CardTitle>Get started</CardTitle>
            <CardDescription>Edit this file and watch it update live.</CardDescription>
          </CardHeader>
          <CardContent>
            <pre className="overflow-x-auto rounded-md bg-muted p-4 font-mono text-sm">
              <code>{`# 1. Start the dev server
npm run dev

# 2. Open src/app/page.tsx and start vibing
# 3. Ask Claude Code to build your feature
# 4. git push origin main  ->  auto-deploys to Vercel`}</code>
            </pre>
          </CardContent>
        </Card>
      </section>
    </main>
  );
}
