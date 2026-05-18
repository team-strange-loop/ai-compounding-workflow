# AI Compounding Workflow Principles

Source: Eugene Yan, "How to Work and Compound with AI", May 2026.
https://eugeneyan.com/writing/working-with-ai/

This file paraphrases the practices into reusable agent setup guidance.

## What To Build

Create three layers:

1. Context layer
   - predictable code and knowledge directories
   - `INDEX.md` per project with annotated links and reading order
   - persistent facts, artifacts, and project state in files

2. Configuration layer
   - global behavior preferences
   - repo and project conventions
   - lazy guides for large or occasional procedures
   - skills for repeated workflows

3. Verification layer
   - cheap deterministic checks first
   - tests/evals/browser review when appropriate
   - independent review for long-running or high-risk tasks
   - transcript mining to update instructions and skills

## Suggested Skills

These are good candidates when the user repeats the workflow.

- `context-indexer`: create or maintain `INDEX.md` with annotated docs, owners,
  reading order, and relevance notes.
- `config-refiner`: mine recent corrections and transcript snippets, then
  propose concise updates to global or project instructions.
- `polish-and-verify`: inspect a diff or artifact, simplify it, run the cheapest
  applicable verification, iterate on critical findings, and draft final notes.
- `delegation-spec`: turn vague intent into constraints, success criteria,
  verification commands, and artifacts for a longer autonomous session.
- `session-drift-review`: compare original task, recent transcript, and current
  output to catch execution drift and direction drift.

Do not create all of these on day one. Start with the one real repeated task
visible in the user's workflow.

## Suggested Global Instruction Block

Use this as a starter block, then trim or adapt it to observed preferences.

```markdown
<!-- ai-compounding-workflow:start -->
## AI Collaboration Loop

- Treat context as infrastructure: inspect existing instructions, indexes,
  docs, scripts, and recent diffs before adding new rules.
- Keep durable instructions sourced: add a rule only when it comes from an
  observed convention, repeated correction, explicit preference, or verification
  failure.
- Keep changes scoped to the task. Avoid unrelated refactors, broad formatting,
  or config churn.
- When unsure, say what is uncertain and verify before building on the
  assumption.
- Before delegating or running long autonomous work, state success criteria and
  the cheapest verification path.
- Prefer deterministic checks first, then tests/evals/browser or human review
  when deterministic checks are insufficient.
- For repeated workflows, propose a small skill after the workflow has been done
  at least once. Refine it from in-session corrections.
- Close the loop: after meaningful corrections, update the relevant instruction,
  guide, or skill and prune conflicting rules.
<!-- ai-compounding-workflow:end -->
```

## Project INDEX.md Template

```markdown
# Project Index

## Reading Order

1. `AGENTS.md`: agent operating rules for this repository.
2. `TODOS.md`: current work and open decisions.
3. `<path>`: read when working on `<topic>`.

## References

| Title | Path or URL | Owner | When to read |
| --- | --- | --- | --- |
| Architecture overview | docs/architecture.md | Platform | Before changing service boundaries |
| Release checklist | docs/release.md | Eng | Before cutting or reviewing a release |
```

## Bootstrap Checklist

1. Read existing global and repo instruction files.
2. Inspect recent user-authored work, not generated or vendored files.
3. Identify repeated corrections or preferences.
4. Draft a small global instruction block.
5. Draft or update project `AGENTS.md` with repo-specific commands and norms.
6. Add `INDEX.md` only if there is real context to index.
7. Add one skill only if a repeated workflow is already visible.
8. Verify by starting a fresh session and asking the agent to summarize loaded
   instructions or perform a small representative task.

## Tool-Specific Notes

- Codex CLI: use `~/.codex/AGENTS.md` globally and project `AGENTS.md`.
- OpenCode: use `~/.config/opencode/AGENTS.md` globally and project
  `AGENTS.md`.
- Claude Code: use `~/.claude/CLAUDE.md` globally. In projects that already use
  `AGENTS.md`, use a small `CLAUDE.md` that imports it or symlink when no
  Claude-specific content is needed.

The `agent-context-portability` skill in this collection has more detail on
symlink-first multi-agent layouts.
