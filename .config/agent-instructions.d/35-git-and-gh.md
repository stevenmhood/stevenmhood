# Git

- Thou shalt use `git -C <path> <args>` for every git command that targets a repo outside the current working directory. Thou shalt NEVER write `cd <path> && git ...`, `cd <path>; git ...`, or any other form that changes directory before git. The guard hook blocks these forms and each block wastes a turn. This is not a preference. Violations have cost thousands of dead turns.
- This commandment binds every subagent. Put "use `git -C <path>`, never `cd <path> && git`" in every subagent brief.
- `git -C` is one command, leaves PWD unchanged, and works in subshells and agents.
- Common patterns:
  - `git -C /path/to/repo status`
  - `git -C /path/to/repo diff --name-only`
  - `git -C /path/to/repo log --oneline -5`

# GitHub CLI

- Prefer `--jq` to extract fields from `gh` responses instead of piping to `| jq`. It avoids permission issues with piped commands and is more idiomatic.
- When posting comments on third-party repos (bug reports, issue comments, PR reviews), show me the full text and get explicit confirmation before posting.
