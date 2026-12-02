# docs

Where work is written down. [`AGENTS.md`](../AGENTS.md) rule 6 says work moves through four stages in order, and three of them produce a document here.

| Stage | Folder | Answers | Ends with |
|---|---|---|---|
| Research | [`research/`](research/) | What is actually true? | Findings. Not a plan. |
| Spec | [`specs/`](specs/) | What are we building, and why? | Agreement on scope. |
| Plan | [`plans/`](plans/) | How, task by task? | A list someone can execute. |
| Implementation | the target repo | — | A merged PR. |

One more folder holds something that doesn't fit the four stages:

| Folder | What goes in it |
|---|---|
| [`briefs/`](briefs/) | Write-ups for other people — a status update, a recommendation, something to paste into chat or a wiki. |

Working notes kept while a plan runs — a task ledger, a risk list, decisions made mid-flight — are not documents in this sense and live in [`notes/`](../notes/) at the root, alongside notes from a person.

## Naming

`YYYY-MM-DD-short-slug.md`, with `-design` appended for specs:

```
docs/research/2026-01-15-session-storage-options.md
docs/specs/2026-01-16-session-storage-design.md
docs/plans/2026-01-17-session-storage.md
notes/2026-01-17-session-storage.md
```

A plan's notes repeat the plan's date and slug exactly, so the pair is obvious in a listing.

The date is the day the document was written, and it stays put when the document is edited later. It is what makes a folder of fifty documents navigable, so don't skip it.

## Rules that matter

- **One stage per document.** A research document ends with its findings. If it starts proposing tasks, it has become a plan and belongs in `plans/` under a new date.
- **Link the issue at the top.** Every spec and plan names its tracker issue, or says `none yet` and why.
- **Link backwards.** A plan names its spec; a spec names the research it came from. The chain is how the next terminal reconstructs the reasoning.
- **Commit straight to `main`.** No branches, no PRs for these files ([`AGENTS.md`](../AGENTS.md) rule 3) — and commit only the files you wrote.
- **Dates are absolute.** Write `2026-01-15`, never "yesterday" or "last week". These files are read months later.

Each folder has a `TEMPLATE.md` with the shape its documents take. Adjust them to taste, or delete them if you'd rather not impose a shape.
