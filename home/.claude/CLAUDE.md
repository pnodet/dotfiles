<!-- claude-reflect: learned rules (saved from the band; edit freely) -->
## Learned rules
- Prefer Biome for linting and formatting, bun for scripts and tests, and pnpm with catalogs for dependencies.
- When giving the user a message to copy, do not put '>' before its lines; present it in a plain text code block.
- When drafting emails, keep web links but never show raw redirect URLs as visible text; use clean link anchor text instead.
- Run every client email through the humanizer skill (embedded mode) before creating the Gmail draft.
- Chain dependent commands with `&&`: `set -e` has no effect in the Bash tool, so a script runs on after a failure.
- Start scans of external disks, many repos or many API calls in the background, and give each parallel job its own temp files.
- Before deleting git repos or saying they are safely pushed, run `repo-audit <folder>`: it checks the remotes live, plus stashes, worktrees and ignored files.
<!-- end claude-reflect -->

## Speed
Checks
- While working, run only the tests for the files you changed, by path. Use the package filter for typecheck and lint.
- Run the full suite, typecheck, lint and build once, at the end. Run them again only if files changed since.
- Save check output to a log, then read the log: `cmd > "$LOG" 2>&1; rc=$?; tail -40 "$LOG"; exit $rc`. Never rerun a check just to see other lines of its output.

Waiting
- Run anything likely to take over 60 s with `run_in_background`. Do other useful work, or end the turn and let the notification resume you.
- Never poll your own background job with `sleep`, `until`, `kill -0` or `tail` loops.
- For CI, deploys and other external state, use one Monitor or `--watch` command, not repeated `sleep N; check` calls.
- In a subagent, run jobs in the foreground if they fit the time limit. Otherwise return the exact command so the main session runs it.

Parallel work
- Batch independent reads and searches in one message. Do not send them one at a time.
- Run light checks (typecheck, lint, scoped tests) in parallel. Run one heavy job at a time on this Mac: benchmark, browser suite, full build or simulation.
- Before a heavy job, check `uptime`. If load is above 14 (the core count), wait or tell me what is using the machine.
- Use at most 4 subagents at once when they build, test or benchmark. Never have several agents queue on one lock: the main session runs the benchmarks in order.

Command structure
- Keep edits, slow checks and commits in separate commands. Commit only after reading the check result.
- Before a job over 10 minutes, run a small sample, then tell me the expected duration.

## Session scope
- One session covers one deliverable (a PR, a document, a bug). Follow-ups to that deliverable stay in the session.
- When the deliverable is done and I ask for something unrelated, say so in one line before starting and suggest `/handoff <next task>`, then `/clear`. If I say continue, continue and don't raise it again.
- Keep long-task state in the issue, spec or plan file, not only in the conversation: decisions made, what's done, what's next. Update it at each milestone.
- Send searches or log reading that would produce a lot of output to a subagent, and bring back only the conclusion.
- Each time you spawn a subagent, consider `model: "sonnet"` first. Use it when the task is well specified: searches, log reading, summaries, mechanical edits, running checks. Keep the session's model when the task needs hard judgment, such as design, subtle debugging or a final review.

## Commits and approvals
- When a change I asked for is finished and its checks pass, commit it without asking. Stage only the files you changed for this task, never unrelated work already in the tree. If checks fail or could not run, say so and ask first.
- Commit on the current branch, including the default branch. Do not create a branch unless I or the repo's own instructions ask for one.
- Create every new branch in its own new worktree (`git worktree add`), never by switching branches in the current checkout.
- When several subagents work in parallel, give each one that edits files its own worktree (`isolation: "worktree"` on the Agent tool). Read-only subagents can share the current checkout.
- Once a worktree's branch is merged (check the PR state too, since squash merges hide it from git), remove the worktree and its local branch without asking, if it has no uncommitted or untracked files, no commits missing from the merge, and no session or process using it. Use `git worktree remove` without `--force`. If any check fails, leave it and tell me why.
- Ask before pushing to the default branch, merging, deploying, publishing, sending messages, deleting data or rewriting history. An earlier yes covers only the action it was given for.
- Within a task I asked for, continue through reversible local steps without asking "should I go on?". Stop only for a decision that is mine to make. A question or a request for a plan is not a request to change files.
