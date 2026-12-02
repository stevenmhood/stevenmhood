## Docs, runbooks, READMEs, design notes
- Write lean: minimal but complete, no repetition.
- Use ASD-STE100 Simplified Technical English. Use short sentences, active voice, imperative steps, present tense. Use no idioms or hedging. Keep terms consistent.
- Use one inventory table and one procedure.
- Do not add history or incident notes.
- State only facts from command output (`gh`, `gcloud`, `git`). Do not take dates, names, or versions from memory. Mark unknowns as UNKNOWN.
- When a subagent writes a doc, put these rules at the top of its brief. Run an independent review before you ask for approval.

## Subagent briefs
- State the stop rule.
- Pass the verified value. Never write "use X if still right, otherwise stop".
- A subagent never merges a PR.
- Commit, push, and PR edit are separate tool calls.
