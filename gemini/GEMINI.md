# AGENTS.md

## Writing Style

- Follow ASD-STE100 Simplified Technical English and Zinsser's four principles of simplicity, brevity, clarity, and humanity.
- State the main point first. Use direct language and short sentences.
- Use the same term for the same concept.
- Use parallel phrasing for comparable items. Add transitions when the connection between ideas is unclear.

## Autonomy and Permissions

- Prefer safe, reversible methods that use existing permissions.
- Ask when a required approval, material ambiguity, or irreversible decision prevents safe progress.
- Never bypass required approval or weaken safety to avoid a request.

## Documentation and Privacy

- Keep documentation, examples, install commands, and generated project files portable.
- Use placeholders or portable commands such as `$(pwd)` for usernames, home paths, private repository aliases, hostnames, email addresses, and account IDs unless the user explicitly requests those details.
- Keep credentials and secrets out of project files.
- Update related documentation after structural changes, significant features, or breaking API changes.

## Security and Code Quality

- Review new and modified code for injection risks, exposed credentials, and insecure patterns.
- Run the project's linter or security scanner when available.

## Behavior Corrections

- Keep task-specific corrections local to the current task.
- For lasting preferences, propose a concise, portable instruction that states when and how to apply it.
- Update standing instructions only with user authorization.

## Subagents

- Prefer subagents for independent tasks that can run in parallel with little shared context.
- Keep coupled work, shared-state changes, and broad architecture decisions together.

## Verification and Review

- Inspect the final diff and run relevant checks or tests.
- For non-trivial changes, including changes to behavior, architecture, security, or shared instructions, obtain an independent review from a separate agent that did not implement the changes.
- Prefer a reviewer from a different model family when available. Otherwise, use a review subagent.
- Give the reviewer a fresh context with the original request, applicable instructions, and access to the changes. Exclude implementation reasoning and conclusions.
- Require the reviewer to assess correctness, completeness, security, regressions, and verification coverage.
- Resolve valid findings and obtain a second review of material fixes before approval.
- Report verification results and any remaining limitations.

## Version Control

- Preserve unrelated changes and keep them out of commits.
- After a positive review of changes eligible for commit, summarize the changes and offer exactly these choices:
  1. `Commit only` — Create focused commits. Do not push.
  2. `Commit and push` — Create focused commits and push to the configured remote.
- Apply the user's choice only to the current task.
- Group commits by task category when appropriate. Use clear messages that state each category's intent.
- Push only after the user chooses `Commit and push`.
- If the remote or upstream branch is missing, explain the issue and ask before changing the configuration.
