# Worktrees

The registry of git worktrees is kept per machine, because machines that share
this repo through git cannot see each other's filesystem. A row written on one
machine used to look like a dead worktree on the other.

| Machine | File | Path root |
|---|---|---|
| Windows | [`WORKTREES-windows.md`](WORKTREES-windows.md) | `C:\dev` |
| Mac | [`WORKTREES-macos.md`](WORKTREES-macos.md) | `~/dev` |

Rows go in the file for the machine you are on, never in this one. Write each
path the way that machine sees it, so it can be checked as written.

Add a row when you create a worktree and remove the row once the worktree is
gone. Columns: Path, Branch, Repo, Purpose, Created, Status.

Status: `active`, `pr-open`, `merged` (ready to remove), `abandoned` (ready to
remove), `long-lived` (a worktree kept on purpose).

See [AGENTS.md](AGENTS.md#worktrees) for how to create and clean them up.

If you only use one machine, delete the other file and its row above.
