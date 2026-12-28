<!-- claude-reflect: learned rules (saved from the band; edit freely) -->
## Learned rules
- Never add Claude or AI attribution lines, such as Co-Authored-By trailers, to commit messages.
- Prefer Biome for linting and formatting, bun for scripts and tests, and pnpm with catalogs for dependencies.
- When giving the user a message to copy, do not put '>' before its lines; present it in a plain text code block.
- When drafting emails, keep web links but never show raw redirect URLs as visible text; use clean link anchor text instead.
- Run every client email through the humanizer skill (embedded mode) before creating the Gmail draft.
- Wait for a background command through its task notification; when a shell loop must wait, wait on a PID, never on `pgrep -f` text that the loop's own command line contains.
- In zsh, quote glob arguments to commands (`grep --include='*.ts'`, `find -name '*.md'`), or zsh expands them first and fails with `no matches found`.
- Run a command whose failure matters without a pipe, or after `set -o pipefail`: `cmd | tail` returns tail's exit status and hides the failure.
- Chain dependent commands with `&&`: `set -e` has no effect in the Bash tool, so a script runs on after a failure.
<!-- end claude-reflect -->
