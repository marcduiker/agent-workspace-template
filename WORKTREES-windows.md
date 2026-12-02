# Worktrees (Windows)

The worktree registry for the Windows machine. Paths are absolute, rooted at
`C:\dev`, so every row can be checked as written. See
[`WORKTREES.md`](WORKTREES.md) for the conventions and
[AGENTS.md](AGENTS.md#worktrees) for how to create and clean up a worktree.

The rows below are examples. Delete them and keep the header.

| Path | Branch | Repo | Purpose | Created | Status |
|---|---|---|---|---|---|
| `C:\dev\acme\web-worktrees\eng-123` | `eng-123-nav-redesign` | acme/web | [ENG-123](https://tracker.example.com/issue/ENG-123) nav redesign, [PR #42](https://github.com/acme/web/pull/42) | 2026-01-15 | pr-open |
| `C:\dev\acme\api-worktrees\eng-128` | `eng-128-rate-limits` | acme/api | [ENG-128](https://tracker.example.com/issue/ENG-128) per-tenant rate limits | 2026-01-18 | active |
| `C:\dev\acme\docs-worktrees\pr-77-merge` | `pr-77-merge-main` | acme/docs (fork `your-handle/acme-docs`) | Resolve merge conflicts on [PR #77](https://github.com/acme/docs/pull/77); no issue yet | 2026-01-20 | pr-open |
