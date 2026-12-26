# ChatGPT Agent Skills

Provider-neutral, reusable Agent Skills and operating specifications for ChatGPT-first workflows and compatible agent runtimes.

## Included skills

| Skill | Purpose |
|---|---|
| [coding-debugging](skills/coding-debugging/SKILL.md) | Reproduce, diagnose, fix, and verify software defects. |
| [code-review-security](skills/code-review-security/SKILL.md) | Review changes for correctness, security, and maintainability. |
| [context-optimizer](skills/context-optimizer/SKILL.md) | Manage context, memory, evidence, and continuity. |
| [quality-assurance](skills/quality-assurance/SKILL.md) | Design and execute proportionate verification plans. |
| [task-tool-router](skills/task-tool-router/SKILL.md) | Break down tasks and select suitable tools and workflows. |
| [android-cloud-ai-orchestrator](skills/android-cloud-ai-orchestrator/SKILL.md) | ChatGPT-first orchestration with connected apps, shared memory, and cost/approval gates. |
| [plugin-tool-orchestrator](skills/plugin-tool-orchestrator/SKILL.md) | Select and coordinate available plugins/tools with cost, permission, privacy, and verification controls. |

## Recommended use in ChatGPT

1. Open ChatGPT and use the current conversation as the execution workspace.
2. Connect the Notion and GitHub apps/plugins if available for your account and mobile surface.
3. Ask ChatGPT to search Notion before creating project notes, and to inspect GitHub before changing repository files.
4. Refer to the relevant Skill in this repository as an operating specification. ChatGPT does not automatically import arbitrary `SKILL.md` files from GitHub or Notion into the mobile app.
5. Ask for readback and verification after every external write.
6. Apply the [Plugin and Tool Orchestrator](skills/plugin-tool-orchestrator/SKILL.md) to choose only the integrations that materially improve the task; do not invoke every plugin indiscriminately.

Example instruction:

> Apply the Android + Cloud AI Orchestrator Skill. Work ChatGPT-first, use my connected Notion and GitHub only when available, keep costs at zero, do not use Termux or Make, do not create schedules, preserve Notion structure and permissions, and ask before merges, publishing, or destructive changes.

## Compatibility and limitations

- ChatGPT Android is the primary user interface; app/plugin availability and actions vary by plan, region, account, and mobile surface.
- A GitHub repository stores Skill source and version history; it does not install a Skill into ChatGPT.
- A Notion page stores shared context and operating guidance; it does not by itself activate an app or grant permissions.
- Compatible CLI runtimes may support local Skill directories, but local installation is optional and outside the default workflow.
- Gemini web and Claude web do not automatically import local CLI Skills.

## Optional legacy local tooling

The repository retains a Termux installer for users who explicitly choose a compatible CLI workflow. It is not required by the ChatGPT-first design and must not be suggested as a prerequisite. Review the script and its destinations before running it.

## Validation

The dependency-free validator checks Skill frontmatter, folder names, and parity of canonical/runtime copies:

```sh
python3 scripts/validate-skills.py
```

GitHub Actions runs this check on pushes to main/feature branches and pull requests to main.

## Safety and cost

- No secrets, API keys, or passwords belong in this repository.
- No paid service, paid trial, or API credit is required to read the repository or use the operating guidance in ChatGPT.
- No schedule or background automation is installed.
- Review scripts before running them; do not pipe remote scripts directly into a shell.

## Architecture and acceptance tests

- [ChatGPT-first architecture](docs/ANDROID-CLOUD-AI-ECOSYSTEM.md)
- [Acceptance tests](tests/ecosystem-acceptance-tests.md)
- [Orchestrator Skill](skills/android-cloud-ai-orchestrator/SKILL.md)
- [Plugin and Tool Orchestrator](skills/plugin-tool-orchestrator/SKILL.md)
