# <Thing> Implementation Plan

> **For agentic workers:** implement this plan task by task. Steps use checkbox
> (`- [ ]`) syntax for tracking.

**Issue:** [ENG-123](https://tracker.example.com/issue/ENG-123). Record which
task maps to which issue, so other terminals can find it. Note anything that
blocks a task, and which tasks can start now regardless.

**Goal:** One or two sentences. What exists at the end that does not exist now.

**Architecture:** The shape of the solution — the pieces, what each is
responsible for, and why it is split that way. Enough that a reader does not
have to infer the design from the task list.

**Tech Stack:** Languages, frameworks, tools and versions.

**Spec:** `docs/superpowers/specs/YYYY-MM-DD-<slug>-design.md`

## Global Constraints

- Which repo and worktree the work happens in, the branch, and where it is
  registered ([`WORKTREES.md`](../../../WORKTREES.md)).
- How to run the tests, as a command that can be copied and pasted.
- Anything that must stay true across every task: naming, compatibility, things
  that must not change, limits that must not be exceeded.

## Review Focus

The cases most likely to be got wrong, numbered, each naming the task that must
test it. Write these before the tasks — they are what the tasks are checked
against.

1. **<Case>:** why it is easy to get wrong. Test in Task N.
2. **<Case>:** why it is easy to get wrong. Test in Task N.

### Task 1: <Name>

**Files:**

- `path/to/file` — what changes.

**Step 1: <Name>**

- [ ] A concrete action, small enough to verify.
- [ ] Another.

**Verification:**

- [ ] The command that proves it works, and what its output should say.
- [ ] Tests pass.

### Task 2: <Name>

As above. Keep tasks independently completable where you can — it is what lets
two terminals work at once.
