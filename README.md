# ChatGPT Agent Skills

Provider-neutral, reusable Agent Skills and small utilities for Android-first and compatible CLI agent workflows.

## Included skills

| Skill | Purpose |
|---|---|
| [coding-debugging](skills/coding-debugging/SKILL.md) | Reproduce, diagnose, fix, and verify software defects. |
| [code-review-security](skills/code-review-security/SKILL.md) | Review changes for correctness, security, and maintainability. |
| [context-optimizer](skills/context-optimizer/SKILL.md) | Manage context, memory, evidence, and continuity. |
| [quality-assurance](skills/quality-assurance/SKILL.md) | Design and execute proportionate verification plans. |
| [task-tool-router](skills/task-tool-router/SKILL.md) | Break down tasks and select suitable tools and workflows. |
| [android-cloud-ai-orchestrator](skills/android-cloud-ai-orchestrator/SKILL.md) | Android-first orchestration with local-first, cost and approval gates. |

## Install on Android / Termux

1. Install Termux from its trusted official distribution source.
2. Open Termux and install Git if needed:
   `pkg update && pkg install git`
3. Download this repository and run the reviewed installer:
   ```sh
   git clone --depth=1 --branch feat/android-cloud-ai-ecosystem https://github.com/thie112/chatgpt-agent-skills.git
   bash chatgpt-agent-skills/scripts/install-termux.sh
   ```
4. The installer copies Skills into `~/.agents/skills/` (Codex/Gemini CLI) and `~/.claude/skills/` (Claude Code).
5. It does not install the CLI applications themselves. It preserves any existing Skill folder that differs and reports a conflict rather than overwriting it.

To update, fetch the branch in the repository checkout, review the changes, then rerun the installer. The script uses the local checkout and rechecks existing destinations.

## Compatibility and important limitations

These Skills use the Agent Skills-style directory convention: each skill folder contains a `SKILL.md` with YAML frontmatter. Only runtimes that support this format and discovery paths can load them.

- Codex and Gemini CLI: `~/.agents/skills/`
- Claude Code: `~/.claude/skills/`
- ChatGPT Android: does **not** automatically load arbitrary local Termux `SKILL.md` files. A GitHub connection alone does not install a Skill in the ChatGPT mobile app.
- Gemini web and Claude web: do not assume local CLI skills are automatically imported into consumer web chats.

## Validation

Run the dependency-free validator from the repository root:

```sh
python scripts/validate-skills.py
```

GitHub Actions runs the same check on pushes to main/feature branches and pull requests to main. It checks Skill frontmatter, folder names, and exact parity of canonical/runtime copies.

## Safety and cost

- No secrets, API keys, or passwords belong in this repository.
- No paid service, paid trial, or API credit is required to install local Skills.
- No schedule or background automation is installed.
- The Termux installer does not require root and does not overwrite conflicting Skill directories.
- Review scripts before running them; do not pipe remote scripts directly into a shell.

## Android-first architecture

See [architecture](docs/ANDROID-CLOUD-AI-ECOSYSTEM.md), [acceptance tests](tests/ecosystem-acceptance-tests.md), [orchestrator Skill](skills/android-cloud-ai-orchestrator/SKILL.md), and [Termux installer](scripts/install-termux.sh).
