# ChatGPT Agent Skills

A practical, provider-neutral collection of reusable agent skills in the SKILL.md format.

## Included skills

| Skill | Purpose |
|---|---|
| [coding-debugging](skills/coding-debugging/SKILL.md) | Reproduce, diagnose, fix, and verify software defects. |
| [code-review-security](skills/code-review-security/SKILL.md) | Review changes for correctness, security, and maintainability. |
| [context-optimizer](skills/context-optimizer/SKILL.md) | Manage context, memory, evidence, and continuity. |
| [quality-assurance](skills/quality-assurance/SKILL.md) | Design and execute proportionate verification plans. |
| [task-tool-router](skills/task-tool-router/SKILL.md) | Break down tasks and select suitable tools and workflows. |
| [android-cloud-ai-orchestrator](skills/android-cloud-ai-orchestrator/SKILL.md) | Coordinate Android and cloud AI workflows with cost and approval gates. |

## Compatibility

These skills use the open Agent Skills-style directory convention: each skill is a folder containing a SKILL.md with YAML frontmatter (name and description). They are intended for agent runtimes that explicitly support this format. A GitHub repository connection alone does not install or activate skills inside ChatGPT.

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

Initial baseline release: 0.1.0. Review each skill and adapt it to the target agent runtime before deployment.

## Runtime-ready layouts

The canonical source files remain under skills/. Runtime-specific copies are provided:

- .agents/skills/: shared discovery location for Codex and Gemini CLI.
- .claude/skills/: Claude Code project-level discovery location.

Keep these copies synchronized with skills/ when editing a skill. They are duplicate files (not symlinks), so review all three locations when updating content.

### Codex

Clone this repository and open the project with Codex. Codex scans .agents/skills locations in the current project path. Use /skills or $skill-name to inspect/invoke skills.

### Gemini CLI

Clone this repository, open the repository directory in Gemini CLI, and run /skills list. Gemini CLI discovers skills from the .agents/skills alias. Use /skills reload after changes if necessary. Skill activation may request consent.

### Claude Code

Claude Code discovers project skills under .claude/skills/. Use /coding-debugging, /code-review-security, /context-optimizer, /quality-assurance, or /task-tool-router, or allow automatic invocation. The new android-cloud-ai-orchestrator Skill is available in the same location.

### ChatGPT

OpenAI's current documentation describes standalone skills in the ChatGPT desktop app, Codex CLI, and IDE extension; skills bundled in plugins are available in ChatGPT web, desktop, and mobile. A GitHub connection by itself does not install a skill. For ChatGPT mobile/web, a plugin distribution package may be required; this repository is not yet packaged as an OpenAI plugin.

### Gemini web app and Claude web app

Do not assume that a GitHub repository automatically installs local CLI skills into consumer web chats. Use the product's documented skill/plugin upload or distribution mechanism where available. For API-based orchestration, pass the relevant skill instructions as scoped system/developer context through the orchestrator instead of claiming native skill installation.

## Android + Cloud implementation

See the architecture and deployment plan in docs/ANDROID-CLOUD-AI-ECOSYSTEM.md, acceptance tests in tests/ecosystem-acceptance-tests.md, and the orchestrator Skill in skills/android-cloud-ai-orchestrator/SKILL.md. This is a design and source package, not a claim that Make, Claude, Gemini, or MarkItDown have been connected or installed.
