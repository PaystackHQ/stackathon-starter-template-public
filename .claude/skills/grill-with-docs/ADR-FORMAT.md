# ADR format

An **Architecture Decision Record** captures a single significant decision: what was decided, why, and what it costs. One decision per file. ADRs are immutable once accepted — if a decision changes, write a new ADR that supersedes the old one rather than editing it.

## File naming

`docs/adr/NNNN-short-kebab-title.md`, zero-padded and sequential:

```
docs/adr/0001-event-sourced-orders.md
docs/adr/0002-postgres-for-write-model.md
```

## Template

```markdown
# NNNN. <Short decision title>

- **Status:** Proposed | Accepted | Superseded by [NNNN](NNNN-....md)
- **Date:** YYYY-MM-DD

## Context

The forces at play: the problem, the constraints, and what makes this decision
non-obvious. State the facts a future reader needs to understand why a choice
was even required. No solution yet.

## Decision

What we decided, in active voice: "We will ...". Be specific and concrete.

## Consequences

What becomes easier and what becomes harder as a result. Name the trade-off
honestly — the cost we accepted, not just the benefit. Include follow-on work
or new constraints this imposes.

## Alternatives considered

- **<Option A>** — why we rejected it.
- **<Option B>** — why we rejected it.
```

## When to write one

Only when all three hold (per the skill):

1. **Hard to reverse** — meaningful cost to change later.
2. **Surprising without context** — a future reader will ask "why this way?"
3. **A real trade-off** — genuine alternatives existed and one was chosen for specific reasons.

If any is missing, don't write an ADR.

## Example

```markdown
# 0001. Event-source the Ordering write model

- **Status:** Accepted
- **Date:** 2026-06-04

## Context

Orders move through many state transitions (placed, paid, partially shipped,
cancelled) and finance needs a precise audit trail of every change. A
last-write-wins row would lose that history.

## Decision

We will event-source the Order aggregate: state is derived by replaying an
append-only stream of domain events. The current row is a projection.

## Consequences

- Full audit history for free; temporal queries become possible.
- Higher complexity: every change is an event, projections must be rebuilt on
  schema changes, and developers must think in events.
- Eventual consistency between the write model and read projections.

## Alternatives considered

- **CRUD with an audit table** — simpler, but the audit trail drifts from the
  source of truth and can't reconstruct intermediate states reliably.
- **Temporal tables in Postgres** — less code, but ties history to the DB engine
  and doesn't capture intent (the *why* of each change).
```
