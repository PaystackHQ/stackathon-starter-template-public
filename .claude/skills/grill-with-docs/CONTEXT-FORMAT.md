# CONTEXT.md format

`CONTEXT.md` is a **glossary** of the domain language for one bounded context. It defines what each term means *here*, so the team and the code use words the same way. It is not a spec, a design doc, or a TODO list — it carries no implementation details.

## Structure

```markdown
# <Context name> — Glossary

> The canonical language for this context. If code or conversation uses one of
> these terms, it means exactly what is written here.

## <Term>

<One or two sentences defining the term precisely, in domain language.>

- **Is not:** <the thing it is most often confused with, and why it differs>
- **Relates to:** [[OtherTerm]], [[AnotherTerm]]
```

## Rules

- **One concept per entry.** If a word means two things, that is the bug — split it into two terms with distinct names.
- **Define, don't describe behavior.** "An *Order* is a customer's confirmed intent to buy one or more items." — not "Orders are stored in Postgres and emit an event on creation."
- **Name the confusion.** The `Is not:` line is the most valuable part — it pins the boundary against the term people conflate it with (Customer vs. User, cancel vs. refund).
- **Link related terms** with `[[Term]]` so the glossary reads as a connected model.
- **Keep it short.** A term that needs a paragraph to define is usually two terms.
- **Capture as you resolve.** Add or edit an entry the moment a term is settled in the session — never batch.

## Example

```markdown
# Ordering — Glossary

## Order

A customer's confirmed intent to purchase one or more Line Items, captured at a
single point in time.

- **Is not:** a Cart. A Cart is mutable and pre-confirmation; an Order is immutable once placed.
- **Relates to:** [[LineItem]], [[Customer]], [[Cancellation]]

## Cancellation

Voiding an entire Order before it has shipped. Always all-or-nothing.

- **Is not:** a Refund (money movement) or a partial return of some Line Items.
- **Relates to:** [[Order]]
```
