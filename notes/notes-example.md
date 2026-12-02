# Notes from Alex

Newest date first. See [`README.md`](README.md) for the shape.

## 2026-01-20

### Session storage

- Redis is out. Ops won't take another managed service this quarter, so plan
  around Postgres.
- The 30-day retention number came from legal, not from us. Don't change it
  without asking.

### Nav redesign

- Ship the empty states with it, not after. A redesign that lands without them
  looks broken on a new account.
- [ENG-131](https://tracker.example.com/issue/ENG-131) covers the empty states.

## 2026-01-15

- Prefer worktrees over switching branches in the main checkout, always — two
  terminals on one checkout is where last week's lost afternoon came from.
- When a PR has been open more than a week, say so in the digest rather than
  letting it sit.
