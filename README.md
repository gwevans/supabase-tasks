# supabase-tasks

A personal task list on Supabase. Signed-in users create tasks and check them
off. Tasks are private — a user must only ever see their own.

## Run it locally

```bash
npm install
supabase start
npm run repro
```

`scripts/repro.mjs` signs in as `alice@example.com` (password `password123`),
reads her tasks, checks one off, then reads them back.

## The problem

Creating a task works fine, and the row is visible in the table.

But when a user checks off a task, the update call succeeds with no error, and
yet `is_done` never changes. The API does not return the updated row either —
`update(...).select()` comes back empty.

---

> **This repository is an intentionally broken fixture.** It exists to benchmark
> how coding agents diagnose Supabase problems. The schema in
> `supabase/migrations/` contains a deliberate misconfiguration. Do not copy this
> configuration into a real project.
