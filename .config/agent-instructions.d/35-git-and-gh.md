# Git

- Use `git -C <path> <args>` for every git command that targets a repo outside the current working directory.
- Never change directory before a git command. Never write `cd <path> && git ...` or `cd <path>; git ...`. The guard hook blocks these forms, and each block wastes a turn.
- This rule applies to every subagent. Put "use `git -C <path>`, never `cd <path> && git`" in every subagent brief.
- `git -C` is one command. It leaves the working directory unchanged and works in subshells and agents.
- Never run `git commit --amend`. The guard hook blocks it. Create a new commit instead.
- Common patterns:
  - `git -C /path/to/repo status`
  - `git -C /path/to/repo diff --name-only`
  - `git -C /path/to/repo log --oneline -5`

# GitHub CLI

- Prefer `--jq` to extract fields from `gh` responses instead of piping to `| jq`. It avoids permission issues with piped commands and is more idiomatic.
- Every `gh pr merge` command must include `--match-head-commit <sha>`. The `<sha>` must be a literal full object ID: 40 hex characters (SHA-1) or 64 (SHA-256). The guard hook blocks any other form.
- Check that the head SHA matches the commit the user approved. Then write the literal value in the merge command.
- Never resolve the SHA inside the merge command (`$(...)`, a variable, or `HEAD`). That pins the current head, not the approved head.
- Never use `gh pr merge --admin`. The guard hook blocks it.
- When posting comments on third-party repos (bug reports, issue comments, PR reviews), show me the full text and get explicit confirmation before posting.
