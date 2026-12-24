# ChatGPT Agent Skills

A practical, provider-neutral collection of reusable agent skills in the `SKILL.md` format.

## Included skills

| Skill | Purpose |
|---|---|
| [coding-debugging](skills/coding-debugging/SKILL.md) | Reproduce, diagnose, fix, and verify software defects. |
| [code-review-security](skills/code-review-security/SKILL.md) | Review changes for correctness, security, and maintainability. |
| [context-optimizer](skills/context-optimizer/SKILL.md) | Manage context, memory, evidence, and continuity. |
| [quality-assurance](skills/quality-assurance/SKILL.md) | Design and execute proportionate verification plans. |
| [task-tool-router](skills/task-tool-router/SKILL.md) | Break down tasks and select suitable tools and workflows. |

## Compatibility

These skills use the open Agent Skills-style directory convention: each skill is a folder containing a `SKILL.md` with YAML frontmatter (`name` and `description`). They are intended for agent runtimes that explicitly support this format. A GitHub repository connection alone does **not** install or activate skills inside ChatGPT.

## Use

1. Clone or download this repository.
2. Copy the skill folder(s) into the skills directory supported by your agent runtime.
3. Follow that runtime's documentation to enable or discover skills.
4. Test the skill with a representative task before relying on it.

No skill in this repository should be treated as permission to run commands, access accounts, change settings, publish content, or transmit data. The agent must follow the user's authorization and the host runtime's safety controls.

## Design principles

- Evidence before conclusions.
- Ask before consequential or irreversible actions.
- Never expose credentials or secrets.
- Prefer minimal, reversible changes.
- State uncertainty and distinguish observed facts from assumptions.
- Verify outcomes instead of claiming success prematurely.

## Language

The skill instructions are written in English for broad runtime compatibility. Agents should communicate with the user in the user's preferred language.

## Status

Initial baseline release: `0.1.0`. Review each skill and adapt it to the target agent runtime before deployment.
