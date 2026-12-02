# AGENTS.md

This is my orchestration repo. I run several coding-agent terminals at once, and this repo is where the work for them starts and where it is tracked: daily triage, specs, plans, briefs and the worktree registry. The code and docs being changed live in other repos, listed below.

> **This is a template.** Every name below is a worked example: the org is `acme`, the repos are things like `acme/web`, the issue tracker team is `ENG` and issues look like `ENG-123`. Replace them with your own, then delete this note. [`README.md`](README.md) has the adoption checklist.

## Rules

1. **Never edit a repo's main checkout.** When code or docs in another repo need to change, create a git worktree for that work (see [Worktrees](#worktrees)). Another terminal may be using the main checkout or a different worktree.
2. **Register every worktree** in the registry for the machine you are on when you create it, and remove its row when you remove it. That way they can be cleaned up later. [`WORKTREES.md`](WORKTREES.md) says which file that is.
3. **Commit specs, plans, briefs and notes directly to `main` in this repo.** That covers everything under `docs/` — `research/`, `specs/`, `plans/` and `briefs/` — plus `notes/` and `blog/` (draft posts) at the root. Push them to `main` too. Don't use branches or PRs for them, and don't commit them in the target repo. Commit only the files you wrote; other terminals may have uncommitted files here too.
4. **Every implementation plan has a matching project or issue in the issue tracker.** See [Issue tracker](#issue-tracker).
5. **Follow the target repo's own instructions.** Before working in a worktree of a cloned repo, read its `AGENTS.md` and `CLAUDE.md` files (at the root and in any subfolder you work in), and follow them in addition to this file.
6. **Work moves through four stages, in order: research, spec, plan, implementation.** Each stage builds on the one before it. A research task ends with its findings. Don't turn it into a plan or start implementing from it.
7. **All notes go in [`notes/`](notes/), and the filename says which kind.** Notes from a person go in `notes-<name>.md`, one file per person: put them under a section for the date they were given (`## YYYY-MM-DD`), newest date first, write every item as a bullet point, and where several items share a topic give that topic a `###` heading inside the date's section. Notes about a plan that is running — a task ledger, decisions made mid-flight, how the risks turned out — go in `YYYY-MM-DD-<slug>.md`, named after the plan in `docs/plans/` so the two match. Both are committed and pushed to `main` like the other documents (rule 3).

## Responses

Keep your replies to me in the terminal short and to the point. Say what you did or found and what needs my input. Don't restate my request, narrate your steps or repeat content I've already seen.

## Messages

These rules apply to anything I send or write for other people: chat messages, wiki pages and local briefs.

- **Run every message through the `humanizer` skill** before sending or saving it. That covers chat, the wiki and local briefs.
- **Start direct messages with "Hi `<name>`"**, using the recipient's first name. Don't add this greeting to messages posted in channels or threads.
- **Never send a message directly.** Show me a preview of the message first, in markdown, so I can approve or reject it. Send it only after I approve.
- **Link every issue, project and wiki page you mention**, so the reader can open it directly. Use markdown links, for example `[ENG-123](https://tracker.example.com/issue/ENG-123)`.

## Issue tracker

Each implementation plan maps to a project or issue in the **ENG** team (https://tracker.example.com/team/ENG). Issues come from parts of a plan.

- **A research task gets its own issue,** usually directly under the team with no project. A project is only created once there is a plan.
- **Before or while writing a plan,** search the team for an existing project or issue that covers the work. If you find one, link it at the top of the plan.
- **If nothing matches,** suggest a new project or issue: give its title, a short description and, for a project, the issues it would contain. Create it only after I explicitly approve it. Don't create projects or issues without that approval.
- **When running a plan,** keep the issues up to date: set the status when work starts, link the branch and PR, add a comment when a task finishes or gets blocked, and mark issues done when their work is merged. Record which plan task maps to which issue in the plan, so other terminals can find it.

## Secrets

API secrets live in the OS keychain, never in this repo. Read them at the moment you need them and pass the value straight into the command that uses it. Don't print it, log it, write it to a file or commit it.

```bash
# macOS
security find-generic-password -a <account> -s <service> -w
```

```powershell
# Windows, via the CredentialManager module
(Get-StoredCredential -Target <service>).GetNetworkCredential().Password
```

| Service name | Used for |
|---|---|
| `example-api-token` | The Example API |
| `tracker-api-key` | The issue tracker API |

## Repos

Local clones live under one folder per GitHub org:

| Folder | GitHub org |
|---|---|
| `~/dev/acme` | `acme` (some are forks under `your-handle`) |
| `~/dev/acme-labs` | `acme-labs` |

The repos I use most, with their local paths, are listed in [`REPOS.md`](REPOS.md). Add a repo there when you clone a new one I'll keep using, and keep these rules here:

- A repo that isn't in these folders yet gets cloned into the folder for its org, not anywhere else.
- `~/dev/acme/docs` is a fork. Push branches to `origin` (`your-handle/acme-docs`) and open PRs against `upstream` (`acme/docs`).
- `~/dev/acme-labs/internal-solutions` is **private** and must stay private. Note any repo with that kind of constraint here, so it is impossible to miss.

## Worktrees

The clones live under `C:\dev` on the Windows machine and `~/dev` on the Mac; the paths below are written the Mac's way, so use `C:\dev` in their place on Windows.

Create worktrees in a sibling folder next to the clone, named after the work (an issue ID such as `eng-123`, or a short slug):

```bash
REPO=~/dev/acme/web
NAME=eng-123
BRANCH=eng-123-nav-redesign

git -C "$REPO" fetch origin
git -C "$REPO" worktree add -b "$BRANCH" "${REPO}-worktrees/$NAME" origin/main
```

So `~/dev/acme/web` gets its worktrees in `~/dev/acme/web-worktrees/<name>`.

- Don't create worktrees in a session scratchpad or `/tmp`. They get cleared, and git is left with prunable entries.
- Don't put them in `.claude/worktrees/` inside the repo either. Keep them in the `<repo>-worktrees/` folder.
- Install dependencies inside the worktree. Worktrees don't share `node_modules` or build output.

### Registry

When you create a worktree, add a row to the registry for the machine you are on — [`WORKTREES-windows.md`](WORKTREES-windows.md) or [`WORKTREES-macos.md`](WORKTREES-macos.md), see [`WORKTREES.md`](WORKTREES.md) — and commit that to `main` in this repo. Each row has the path, branch, repo, purpose (issue, PR link), date created and status. When a PR merges, set the status to `merged`. Remove the row after the worktree is removed.

### Cleanup

```bash
REPO=~/dev/acme/web
git -C "$REPO" worktree list
git -C "$REPO" worktree remove "${REPO}-worktrees/<name>"   # refuses if there are uncommitted changes
git -C "$REPO" worktree prune
git -C "$REPO" branch -d <branch>                           # once merged
git -C "$REPO" pull --ff-only origin main                   # once merged, see below
```

Never use `--force` to remove a worktree that has uncommitted changes. Ask me first.

After a worktree's PR is merged, pull `main` in the repo's default clone (the path in [`REPOS.md`](REPOS.md), such as `~/dev/acme/web`) so it includes the merge. Pulling is the one change to a main checkout that rule 1 allows. Pull only when that clone is on `main` with no uncommitted changes, and only with `--ff-only`. If it is on another branch or has changes, another terminal is probably using it: leave it alone and tell me. For a fork such as `~/dev/acme/docs`, pull from `upstream` instead of `origin`, and use the PR's base branch if it isn't `main`.
