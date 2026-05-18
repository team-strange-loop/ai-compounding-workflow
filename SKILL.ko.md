---
name: shared-agent-principles
description: Codex, Claude Code, OpenCode 등 여러 agent 도구가 하나의 공통 작업 원칙, 전역 지침, context index, 검증 루프, delegation 방식, transcript 기반 skill 개선 루프를 바라보도록 정렬할 때 사용합니다.
---

# Shared Agent Principles

이 스킬은 여러 AI agent 도구가 하나의 공유 원칙을 기준으로 일하도록
정렬할 때 사용합니다. 목표는 거대한 일회성 설정이 아니라, Codex, Claude
Code, OpenCode와 다른 agent 도구들이 재사용할 수 있는 작고 지속 가능한
원칙 계층을 만드는 것입니다.

핵심 원칙:

- Context는 인프라다: 코드, 노트, 색인, 프로젝트 읽기 순서를 정리해 agent가
  필요한 맥락을 저렴하게 찾도록 한다.
- 취향은 설정이다: 반복되는 선호와 correction을 전역/프로젝트 지침으로
  축적한다.
- 검증은 쉬워야 한다: agent에게 자율 작업을 맡기기 전에 가장 저렴하고
  신뢰할 수 있는 검증 방법을 정한다.
- 반복 업무는 skill이 된다: 매주 반복되는 workflow는 trigger, routing,
  steps, verification으로 캡처한다.
- 루프를 닫는다: correction과 transcript를 분석해 지침과 skill을 업데이트하고,
  설정이 커지면 중복을 정리한다.

## Workflow

1. 규칙을 쓰기 전에 context를 조사한다.

   확인할 경로:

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

   최근 commit, 현재 diff, 자주 쓰는 script, transcript나 memory 디렉터리가
   있다면 함께 확인한다.

2. 출처가 있는 지침만 제안한다.

   지속 지침은 아래 중 하나에서 나와야 한다.

   - 사용자가 명시한 선호
   - 반복된 correction
   - 기존 파일에서 관찰되는 프로젝트 관례
   - 다음부터 막아야 할 검증 실패

   출처 없는 일반론은 추가하지 않는다.

3. 필요한 경우 프로젝트 `INDEX.md`를 만든다.

   문서, 링크, 채널, dashboard, note가 흩어져 있을 때 사용한다. 각 항목에는
   title, path/URL, owner, 언제 읽어야 하는지 한 문장을 포함한다.

4. 전역 지침은 작게 유지한다.

   첫 설정은 15-40줄을 목표로 한다. 개인적인 agent 행동은 전역 지침에,
   repo 관례는 repo `AGENTS.md`에, 프로젝트/도메인 세부사항은 관련
   디렉터리 근처에 둔다.

5. skill은 하나만 만들거나 만들지 않는다.

   실제로 반복된 workflow가 있을 때만 skill을 만든다. 첫 버전은 짧게 두고,
   세션 중 correction을 받은 뒤 그 correction을 skill에 반영한다.

6. delegation 전에 검증을 정한다.

   자율 작업에는 먼저 묻는다.

   - 완료를 증명하는 것은 무엇인가?
   - 가장 저렴한 deterministic check는 무엇인가?
   - test, eval, browser check, human review 중 무엇이 필요한가?
   - 다음 세션을 위해 어떤 artifact를 남겨야 하는가?

7. 주기적으로 refactor한다.

   규칙이 무시되면 더 많은 글을 추가하기 전에 충돌과 중복을 확인한다. 하나의
   선호는 중요한 safety rule이 아닌 한 한 곳에만 둔다.

## 전역 설치 스크립트

Codex, Claude Code, OpenCode 전역에 이 원칙을 설치하려면:

```bash
scripts/install-shared-agent-principles.sh --dry-run
scripts/install-shared-agent-principles.sh
```

스크립트는 아래 파일에 관리 블록을 생성하거나 추가한다.

- `~/.agents/AGENTS.md`
- `~/.codex/AGENTS.md`
- `~/.config/opencode/AGENTS.md`
- `~/.claude/CLAUDE.md`

관리하지 않는 기존 내용은 덮어쓰지 않는다. 이전 관리 블록을 갱신하려면
`--replace-block`을 사용한다.

## References

상세 원칙, setup checklist, 전역 지침 block 예시는
`references/principles.md`를 읽는다.
