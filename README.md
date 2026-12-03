# agent-workspace-template

A template for an **orchestration repo**: the one place several coding-agent terminals start their work and track it, while the code they change lives in other repos.

If you run more than one agent session at a time, you have probably hit the problems this solves. Two terminals edit the same checkout and clobber each other. One writes a plan the next can't find. A worktree from three weeks ago is still on disk and nobody remembers why. The fix is not a smarter agent, it is a written convention both terminals read on startup, plus a place on disk that belongs to the convention rather than to any one task.

That is what this repo is. It holds no application code.

## How it works

[`AGENTS.md`](AGENTS.md) is the contract. Every agent session reads it before doing anything, because [`CLAUDE.md`](CLAUDE.md) pulls it in. It says:

- **Never edit another repo's main checkout** — create a git worktree instead, because another terminal may be using that checkout right now.
- **Register every worktree** in a per-machine registry, so stale ones can be found and cleaned up later.
- **Work moves research → spec → plan → implementation**, and each stage is a committed markdown file. A research task ends with findings; it does not silently become an implementation.
- **Planning documents commit straight to `main` here**, never to the repo being changed and never through a PR.
- **Every plan maps to an issue** in your tracker.

The structure follows from those rules:

| Path | What goes in it |
|---|---|
| [`AGENTS.md`](AGENTS.md) | The conventions. The file that matters most. |
| [`CLAUDE.md`](CLAUDE.md) | Loads `AGENTS.md` and `REPOS.md` for Claude Code. |
| [`REPOS.md`](REPOS.md) | Every repo you work in and its local clone path. |
| [`WORKTREES.md`](WORKTREES.md) | How the worktree registry works. |
| [`WORKTREES-macos.md`](WORKTREES-macos.md), [`WORKTREES-windows.md`](WORKTREES-windows.md) | The registries themselves, one per machine. |
| [`docs/research/`](docs/research/) | Findings. The first stage. |
| [`docs/specs/`](docs/specs/) | What to build and why. The second stage. |
| [`docs/plans/`](docs/plans/) | How to build it, task by task. The third stage. |
| [`docs/briefs/`](docs/briefs/) | Write-ups meant for other people. |
| [`notes/`](notes/) | Notes: from a person (`notes-<name>.md`) or about a plan that is running (`YYYY-MM-DD-<slug>.md`). |
| [`blog/`](blog/) | Draft posts. |
| [`wezterm/`](wezterm/) | Optional shared terminal config: four panes, one per agent. |

Each `docs/` folder has a `TEMPLATE.md` showing the shape its documents take, and so does `notes/`.

Nothing depends on these paths except `AGENTS.md`, which names them. Rearrange `docs/` however you like and update rule 3 and the `docs/` table to match. If you use a tool that writes planning documents to a path of its own — the [Superpowers](https://github.com/obra/superpowers) skills write to `docs/superpowers/`, for instance — point the folders there instead.

## Adopting it

Click **Use this template** on GitHub, then work through this list. Every name in the template is a worked example — the org is `acme`, the repos are things like `acme/web`, the tracker team is `ENG` and issues look like `ENG-123`.

1. **`REPOS.md`** — replace the example table with the repos you actually work in and where they are cloned. Do this first; the rest refers to it.
2. **`AGENTS.md`** — work top to bottom:
   - Delete the template note under the title.
   - **Repos**: your org folders, your fork rules, any repo with a constraint worth stating (private, embargoed, pushes to a fork).
   - **Issue tracker**: your tool, team key and URL. The section is written neutrally and fits Linear, Jira or GitHub Issues.
   - **Secrets**: the keychain entries you actually read, by service name only.
   - **Messages**: your chat tool, or delete the section if agents never write on your behalf.
   - **Worktrees**: the path roots for your machines.
3. **`WORKTREES-*.md`** — delete the example rows, keep the headers. Delete the file for any machine you don't use, and drop it from `WORKTREES.md`.
4. **`docs/*/TEMPLATE.md`** and **`notes/TEMPLATE.md`** — adjust to taste, or delete if you'd rather not impose a shape.
5. **`notes/`** — rename `notes-example.md` to `notes-<yourname>.md`, or delete it. Update rule 7 in `AGENTS.md` if you want named files listed explicitly.
6. **`wezterm/`** — keep it if you use WezTerm, delete the folder if not.
7. **`CLAUDE.md`** — only if you use something other than Claude Code. The `@file` syntax that loads `AGENTS.md` is Claude Code's; other tools read `AGENTS.md` directly and need no equivalent.

Then check you got everything. This should come back empty:

```bash
git grep -inE 'acme|ENG-[0-9]|example\.com|example-api-token|tracker-api-key|your-handle'
```

Angle-bracket placeholders — `<name>`, `<account>`, `<service>`, `<slug>` — are meant to stay as blanks in the templates, so they are not in that search. The two service names in the `AGENTS.md` Secrets table are not blanks, though: they are examples, and the search above catches them.

## Conventions worth keeping

A few choices here are load-bearing, and are easy to drop by accident:

- **Worktrees live beside the clone, not inside it.** `<repo>-worktrees/<name>` stays out of the repo's own ignore rules and survives a clean checkout. A worktree in a temp directory gets cleared and leaves git with prunable entries.
- **The registry is per machine.** Two machines sharing this repo over git can't see each other's filesystem, so a row written on one looks like a dead worktree on the other.
- **Planning documents are dated and committed.** The date in the filename is what makes a folder of fifty plans navigable, and committing them is what lets the next terminal — or the next week — pick the work up.

## License

MIT. See [`LICENSE`](LICENSE).
