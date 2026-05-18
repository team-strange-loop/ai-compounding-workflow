---
name: shared-agent-principles
description: Use this when aligning Codex, Claude Code, OpenCode, and other agent tools around one shared set of working principles, global instructions, context indexes, verification loops, delegation practices, or transcript-driven skill refinement based on Eugene Yan's "How to Work and Compound with AI" principles.
---

# Shared Agent Principles

Use this skill to help a user make multiple AI agent tools look at one shared
set of working principles. The goal is not a large one-time config. The goal is
a small, durable principle layer that Codex, Claude Code, OpenCode, and other
agent tools can reuse.

Core principles:

- Context is infrastructure: organize code, notes, indexes, and project reading
  order so agents can find the right context cheaply.
- Taste is configuration: encode recurring preferences and corrections in
  global and project instructions.
- Verification should be easy: define the cheapest reliable check before asking
  an agent to work autonomously.
- Repeated work becomes skills: if a workflow happens weekly, capture the
  trigger, routing, steps, and verification.
- Close the loop: mine corrections and transcripts to update instructions and
  skills; prune overlap when configs grow.

## Workflow

1. Inventory context before writing rules.

   Check for:

   ```text
   AGENTS.md
   CLAUDE.md
   .claude/CLAUDE.md
   INDEX.md
   TODOS.md
   .agents/skills/
   .claude/skills/
   .opencode/skills/
   ~/.codex/AGENTS.md
   ~/.claude/CLAUDE.md
   ~/.config/opencode/AGENTS.md
   ```

   Also inspect recent commits, active diffs, common scripts, and any existing
   transcript or memory directories if available.

2. Propose only sourced instructions.

   Every durable rule must come from one of:

   - a user-stated preference
   - an observed repeated correction
   - a project convention in existing files
   - a verification failure that should be prevented next time

   Drop generic rules that have no source.

3. Create or update an annotated project `INDEX.md`.

   Use it when the project has scattered docs, links, channels, dashboards, or
   notes. Each entry should include:

   - title
   - path or URL
   - owner or maintainer when known
   - one sentence on when to read it

4. Keep global instructions small.

   Target 15-40 lines for first setup. Put personal agent behavior in global
   instructions. Put repo conventions in repo `AGENTS.md`. Put project/domain
   details near the relevant project directory.

5. Build one skill, or none.

   Create a skill only from a real workflow the user already performed or says
   they repeat. Keep the first version short. Tell the user to correct output in
   the session, then ask the agent to fold the correction back into the skill.

6. Define verification before delegation.

   For any autonomous task, ask:

   - What would prove this is done?
   - What is the cheapest deterministic check?
   - What needs a test, eval, browser check, or human review?
   - What artifacts should be logged for the next session?

7. Periodically refactor.

   If rules are ignored, check for conflicts and duplication before adding more
   text. Each preference should live in one canonical place unless it is a
   critical safety rule.

## Global Setup Script

When the user wants this pattern installed across Codex, Claude Code, and
OpenCode, use:

```bash
scripts/install-shared-agent-principles.sh --dry-run
scripts/install-shared-agent-principles.sh
```

The script creates or appends a clearly marked managed block to:

- `~/.agents/AGENTS.md`
- `~/.codex/AGENTS.md`
- `~/.config/opencode/AGENTS.md`
- `~/.claude/CLAUDE.md`

It does not overwrite unmanaged content. Use `--replace-block` to refresh a
previous managed block.

## References

Read `references/principles.md` when you need the detailed source-derived
principles, setup checklist, and suggested global instruction block.
