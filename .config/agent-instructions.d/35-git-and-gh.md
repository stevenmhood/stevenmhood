# Git

- Prefer `git -C <path>` over `cd <path> && git ...` when operating on repos outside the current working directory. It's a single command, avoids changing PWD state, and works cleanly in subshells and agents.
- Common patterns:
  - `git -C /path/to/repo status`
  - `git -C /path/to/repo diff --name-only`
  - `git -C /path/to/repo log --oneline -5`

# GitHub CLI

- Prefer `--jq` to extract fields from `gh` responses instead of piping to `| jq`. It avoids permission issues with piped commands and is more idiomatic.
- When posting comments on third-party repos (bug reports, issue comments, PR reviews), show me the full text and get explicit confirmation before posting.
