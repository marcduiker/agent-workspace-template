# docs

Where work is written down. [`AGENTS.md`](../AGENTS.md) rule 6 says work moves
through four stages in order, and three of them produce a document here.

| Stage | Folder | Answers | Ends with |
|---|---|---|---|
| Research | [`research/`](research/) | What is actually true? | Findings. Not a plan. |
| Spec | [`superpowers/specs/`](superpowers/specs/) | What are we building, and why? | Agreement on scope. |
| Plan | [`superpowers/plans/`](superpowers/plans/) | How, task by task? | A list someone can execute. |
| Implementation | the target repo | — | A merged PR. |

Two more folders hold things that don't fit the four stages:

| Folder | What goes in it |
|---|---|
| [`superpowers/notes/`](superpowers/notes/) | Working notes kept while a plan runs: a task ledger, a risk list, decisions made mid-flight. |
| [`briefs/`](briefs/) | Write-ups for other people — a status update, a recommendation, something to paste into chat or a wiki. |

## Naming

`YYYY-MM-DD-short-slug.md`, with `-design` appended for specs:

```
docs/research/2026-01-15-session-storage-options.md
docs/superpowers/specs/2026-01-16-session-storage-design.md
docs/superpowers/plans/2026-01-17-session-storage.md
docs/superpowers/notes/2026-01-18-session-storage-ledger.md
```

The date is the day the document was written, and it stays put when the
document is edited later. It is what makes a folder of fifty documents
navigable, so don't skip it.

## Rules that matter

- **One stage per document.** A research document ends with its findings. If it
  starts proposing tasks, it has become a plan and belongs in `plans/` under a
  new date.
- **Link the issue at the top.** Every spec and plan names its tracker issue, or
  says `none yet` and why.
- **Link backwards.** A plan names its spec; a spec names the research it came
  from. The chain is how the next terminal reconstructs the reasoning.
- **Commit straight to `main`.** No branches, no PRs for these files
  ([`AGENTS.md`](../AGENTS.md) rule 3) — and commit only the files you wrote.
- **Dates are absolute.** Write `2026-01-15`, never "yesterday" or "last week".
  These files are read months later.

Each folder has a `TEMPLATE.md` with the shape its documents take. Adjust them
to taste, or delete them if you'd rather not impose a shape.
