#!/usr/bin/env bash
set -euo pipefail

dry_run=0
replace_block=0

usage() {
  cat <<'USAGE'
Usage:
  install-shared-agent-principles.sh [--dry-run] [--replace-block]

Installs a small sourced AI collaboration instruction block into:
  ~/.agents/AGENTS.md
  ~/.codex/AGENTS.md
  ~/.config/opencode/AGENTS.md
  ~/.claude/CLAUDE.md

Existing unmanaged content is preserved. Existing managed blocks are skipped
unless --replace-block is provided.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run)
      dry_run=1
      shift
      ;;
    --replace-block)
      replace_block=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "unknown argument: $1" >&2
      usage
      exit 2
      ;;
  esac
done

read -r -d '' BLOCK <<'BLOCK' || true
<!-- shared-agent-principles:start -->
## AI Collaboration Loop

- Treat context as infrastructure: inspect existing instructions, indexes, docs, scripts, and recent diffs before adding new rules.
- Keep durable instructions sourced: add a rule only when it comes from an observed convention, repeated correction, explicit preference, or verification failure.
- Keep changes scoped to the task. Avoid unrelated refactors, broad formatting, or config churn.
- When unsure, say what is uncertain and verify before building on the assumption.
- Before delegating or running long autonomous work, state success criteria and the cheapest verification path.
- Prefer deterministic checks first, then tests/evals/browser or human review when deterministic checks are insufficient.
- For repeated workflows, propose a small skill after the workflow has been done at least once. Refine it from in-session corrections.
- Close the loop: after meaningful corrections, update the relevant instruction, guide, or skill and prune conflicting rules.
<!-- shared-agent-principles:end -->
BLOCK

run() {
  if [[ "$dry_run" -eq 1 ]]; then
    printf 'dry-run:'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

install_block() {
  local target="$1"
  local dir
  dir="$(dirname "$target")"

  run mkdir -p "$dir"

  if [[ "$dry_run" -eq 1 ]]; then
    if [[ -f "$target" ]] && grep -q '<!-- shared-agent-principles:start -->' "$target"; then
      if [[ "$replace_block" -eq 1 ]]; then
        echo "dry-run: would replace managed block in $target"
      else
        echo "dry-run: would skip existing managed block in $target"
      fi
    else
      echo "dry-run: would append managed block to $target"
    fi
    return 0
  fi

  touch "$target"

  if grep -q '<!-- shared-agent-principles:start -->' "$target"; then
    if [[ "$replace_block" -ne 1 ]]; then
      echo "skip: managed block already exists in $target"
      return 0
    fi
    tmp="$(mktemp)"
    awk '
      /<!-- shared-agent-principles:start -->/ {skip=1; next}
      /<!-- shared-agent-principles:end -->/ {skip=0; next}
      skip != 1 {print}
    ' "$target" > "$tmp"
    mv "$tmp" "$target"
  fi

  {
    if [[ -s "$target" ]]; then
      printf '\n'
    fi
    printf '%s\n' "$BLOCK"
  } >> "$target"
  echo "updated: $target"
}

install_block "$HOME/.agents/AGENTS.md"
install_block "$HOME/.codex/AGENTS.md"
install_block "$HOME/.config/opencode/AGENTS.md"
install_block "$HOME/.claude/CLAUDE.md"
