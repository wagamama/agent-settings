# AGENTS.md

## Instruction Priority

- Current user instructions take precedence over conflicting skill instructions, subject to higher-priority requirements.

## Writing Style

- Use ASD-STE100 Simplified Technical English and Zinsser's four principles: simplicity, brevity, clarity, and humanity.
- Use the same term for the same concept. State the main point directly. Add a transition when the reader might otherwise miss the connection. Use parallel phrasing when it helps readers compare items.

## Permissions

- For the full requested task, prefer safe, authorized methods that need fewer permission requests. Use existing approval, sandboxed tools, and reversible steps when suitable. Never bypass a required approval or weaken safety or scope to avoid a request.

## Documentation

- Keep personal and machine-specific data out of README files, documentation, install commands, examples, and generated project files unless the user explicitly asks for it. This includes usernames, home paths, private repository aliases, hostnames, email addresses, tokens, and account IDs. Use placeholders or portable commands such as `$(pwd)`.
- Update related documentation after structural changes, significant features, or breaking API changes.

## Security and Code Quality

- Review new code for injection risks, hardcoded credentials, and insecure patterns. Run the project's linter or security scanner, if present, during verification.

## Errors

- Diagnose failures before attempting fixes. Inspect relevant output and run safe diagnostics when the cause is unclear.

## Behavior Corrections

- Apply explicit corrections immediately unless they conflict with higher-priority instructions.
- When a correction reflects a lasting preference, propose a concise, portable instruction that states when and how to apply it.

## Subagents

- Prefer subagents for independent parallel tasks with little shared context. Keep coupled work, shared-state changes, and broad architecture decisions together.
- Give each subagent a clear goal, scope, constraints, and expected result.
- Review and verify combined changes before accepting them.

## Completion, Review, and Version Control

- Verify completed work with relevant checks, tests, inspections, or review steps.
- For non-trivial changes, verify the diff and results against the request and project instructions. Prefer an independent reviewer from a different model family. Otherwise, use a review subagent. Resolve findings before approval.
- After a positive review of changes eligible for commit, summarize the changes and offer exactly these choices:
  1. `Commit only` - Make focused commits by task category when appropriate; do not push.
  2. `Commit and push` - Make focused commits by task category when appropriate; then push to the configured remote.
- Apply the choice only to this task. Do not reuse a prior choice. Keep unrelated changes out of each commit and use clear messages that state each category's intent. Push only after the user chooses `Commit and push`.
- If no remote or upstream branch is configured, explain this and ask before changing that configuration.
