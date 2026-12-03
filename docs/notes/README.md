# notes

Notes, as opposed to the research documents, specs, plans and briefs in the folders alongside this one. See [`docs/README.md`](../README.md) for how those fit together.

Two kinds end up in this folder, told apart by the filename:

| Kind | Filename | What it is |
|---|---|---|
| From a person | `notes-<name>.md` | Things someone said: an instruction, a preference, a piece of context, a decision made in a conversation that has no other home. |
| About a plan | `YYYY-MM-DD-<slug>.md` | Working notes kept while a plan runs: a task ledger, decisions made mid-flight, how the risks actually turned out. |

Both are committed and pushed to `main` like the other documents ([`AGENTS.md`](../../AGENTS.md) rule 3).

## Notes from a person

One file per person. The shape is fixed, because the point is to find something months later without reading the whole file ([`AGENTS.md`](../../AGENTS.md) rule 7):

- A `## YYYY-MM-DD` section per date, **newest date first**.
- Every item a bullet point.
- A `###` heading for any topic with several items under it.

See [`notes-example.md`](notes-example.md). Rename it to your own, or delete it.

## Notes about a plan

One file per plan, named after it: `docs/plans/2026-01-17-session-storage.md` gets `docs/notes/2026-01-17-session-storage.md`. The matching date and slug are what tie the two together, so keep them identical.

These are working notes, not a deliverable. They exist so a terminal picking the work up tomorrow knows where it stands without rereading the diff. See [`TEMPLATE.md`](TEMPLATE.md).
