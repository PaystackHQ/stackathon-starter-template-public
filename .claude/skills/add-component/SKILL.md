---
name: add-component
description: Use when the user wants a UI component that shadcn/ui provides — phrased as "add a dialog", "I need a dropdown", "put a data table here", "add tabs". Installs the component via the shadcn CLI into src/components/ui and wires it into the requested spot. Do NOT use for fully custom components shadcn does not offer — build those by hand instead.
---

# Add a shadcn component

Install and use a component from the shadcn/ui registry.

## Steps
1. Identify the registry name for what the user wants (e.g. `dialog`, `dropdown-menu`, `tabs`, `table`, `select`, `form`, `tooltip`, `sheet`).
2. Install it: `npx shadcn@latest add <name> -y`. You can pass several names at once.
3. Import it from `@/components/ui/<name>` and use it where the user asked.
4. If you are unsure of the exact component name, check the registry: `npx shadcn@latest add` lists available options, or browse https://ui.shadcn.com/docs/components.
5. Confirm the build still compiles.

## Notes
- Components install as editable source in `src/components/ui/` — modify them freely.
- Some components (like `form`) pull in extra deps (react-hook-form, zod); the CLI handles that.
