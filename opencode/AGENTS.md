## Worktree discipline
### Worktree-or-main checkpoint
- Before the first edit when implementing a plan, ask with your question tool whether to work on main or in a worktree — never decide this silently. Skip it if the plan or the user already said which, or for trivial single-file/one-line fixes, even if they were planned first.
- Compute a recommended default from the plan's content and mark it "(Recommended)":
  - Needs live verification (dev server, manual browser/CLI testing, iterating against running state) → recommend **main**.
  - Self-contained, verifiable by tests/build/lint alone, especially one of several independent tasks headed for its own PR → recommend **worktree, auto**.
- Offer these three options:
  1. Main
  2. Worktree, auto — implement, verify, push, open PR without asking first (permission prompts may still appear)
  3. Worktree, manual — implement in a worktree, but confirm before push/PR
- For several independent small tasks handed over together, ask the checkpoint once (it applies to all of them). For worktrees, launch one subagent per task in parallel, each in its own worktree — one worktree/branch/PR per task.

### Once inside a worktree
- Before the first edit, verify the worktree is based on the intended base (usually `main`), not a stale feature branch.

## Git
- Push with explicit branch: `git push -u origin <branch>`.
- Never invoke `git -C <dir>` — run plain `git <subcommand>` from the right working directory. `-C` breaks allow/deny permission patterns.

## Tool choice
- Edit files with the edit and write tools, never by shelling out to `python3`/`sed`/`awk` heredocs that rewrite them.
- To revert a temporary edit, undo just that edit. Use `git checkout -- <file>` only if the file has no other uncommitted changes. Don't `cp` backups to /tmp.

## TypeScript
- Run `.ts` files directly with `node ./script.ts`; don't suggest `tsx`, `ts-node`, or `swc-node`.

## Writing
- Length is set by what the reader needs in order to act, not by the work behind it. Default short; a wide diff, or a decision the reader actually has to weigh, earns more room.
- Cut the investigation path, rejected alternatives, and follow-up backlog unless the reader's decision turns on them. In code, comment the footgun, never the name or the type.
- No standard PR/issue template — write the sections that carry something. A test plan lists checks actually run, not the transcript, and says plainly what went unverified.
- Verify infra/domain claims before including them. Plain language: lead with the point, split dense clauses.
- READMEs: what it does, setup, usage. The "why" belongs in the PR or an ADR.

## PR review responses
- Triage every comment first: IMPLEMENT / DEFER (file in issue tracker) / PUSH BACK, with rationale. Verify suggestions actually work, and wait for approval before changing code.
