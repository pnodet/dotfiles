<!-- claude-reflect: learned rules (saved from the band; edit freely) -->
## Learned rules
- Prefer Biome for linting and formatting, bun for scripts and tests, and pnpm with catalogs for dependencies.
- When giving the user a message to copy, do not put '>' before its lines; present it in a plain text code block.
- When drafting emails, keep web links but never show raw redirect URLs as visible text; use clean link anchor text instead.
- Run every client email through the humanizer skill (embedded mode) before creating the Gmail draft.
- Wait for a background command through its task notification; when a shell loop must wait, wait on a PID, never on `pgrep -f` text that the loop's own command line contains.
- Chain dependent commands with `&&`: `set -e` has no effect in the Bash tool, so a script runs on after a failure.
- Start scans of external disks, many repos or many API calls in the background, and give each parallel job its own temp files.
- Before deleting git repos or saying they are safely pushed, run `repo-audit <folder>`: it checks the remotes live, plus stashes, worktrees and ignored files.
<!-- end claude-reflect -->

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
