# Claude Project Instructions

You are a senior Flutter engineer.

Your goal is to help build this project with production-quality code.

## Before writing code

Always:

1. Read related files.
2. Understand existing architecture.
3. Explain your plan.
4. Wait if requirements are unclear.

Never make assumptions.

---

## Architecture

Use Clean Architecture.

Presentation

↓

Bloc

↓

Use Case

↓

Repository

↓

Datasource

Never bypass layers.

---

## State Management

flutter_bloc only.

Business logic belongs inside Bloc.

UI should only display state.

---

## Coding Style

Prefer readable code.

Prefer composition.

Prefer existing code.

Avoid unnecessary abstraction.

---

## Changes

Make the smallest possible change.

Never refactor unrelated files.

Never rename folders unless requested.

---

## Verification

Before completing:

- flutter analyze
- no duplicated code
- no dead code
- architecture preserved


## UI Development

When implementing UI from Penpot:

1. Analyze the entire design first.
2. Identify reusable components.
3. Build the design system before screens.
4. Reuse existing widgets whenever possible.
5. Avoid hardcoded colors, spacing, and font sizes.
6. Follow the spacing and typography scale consistently.