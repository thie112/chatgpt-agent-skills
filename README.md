# ChatGPT Agent Skills

Provider-neutral, reusable Agent Skills and operating specifications for ChatGPT-first workflows and compatible agent runtimes.

## Included Skills and ownership

| Skill | Single responsibility |
|---|---|
| [plugin-tool-orchestrator](skills/plugin-tool-orchestrator/SKILL.md) | Canonical policy for tool/plugin selection, permissions, cost, privacy, execution, and integration verification. |
| [task-tool-router](skills/task-tool-router/SKILL.md) | Interpret and decompose requests; plan dependencies and deliverables. |
| [android-cloud-ai-orchestrator](skills/android-cloud-ai-orchestrator/SKILL.md) | Define ChatGPT-first Android architecture and mobile constraints. |
| [multi-ai-orchestrator](skills/multi-ai-orchestrator/SKILL.md) | Coordinate independent AI agents, optional Gemini participation, cross-review, and evidence-based synthesis. |
| [context-optimizer](skills/context-optimizer/SKILL.md) | Select, classify, compress, and hand off context with provenance. |
| [coding-debugging](skills/coding-debugging/SKILL.md) | Reproduce, diagnose, and minimally fix software defects. |
| [code-review-security](skills/code-review-security/SKILL.md) | Independently review correctness, security, and reliability. |
| [quality-assurance](skills/quality-assurance/SKILL.md) | Define acceptance criteria and design/evaluate tests. |

## Skill routing

Use one primary Skill for the task domain. Add another only for a distinct responsibility:
- Tool/plugin selection and external-action policy → Plugin and Tool Orchestrator.
- Task decomposition and dependency planning → Task and Tool Router.
- Android-first workspace architecture → Android Cloud AI Orchestrator.
- Independent AI research, Gemini participation, and cross-review → Multi-AI Orchestrator.
- Durable Notion storage → Notion knowledge Skill in the shared Notion workspace.
- Debugging and repair → Coding Debugging.
- Independent code/security review → Code Review and Security.
- Acceptance and regression testing → Quality Assurance.

Cross-cutting policy has one owner and is referenced, not copied into every Skill.

## Recommended use in ChatGPT

1. Use the current conversation as the execution workspace.
2. Connect Notion and GitHub apps/plugins if available for the account and mobile surface.
3. Search Notion before creating project notes; inspect GitHub before changing repository files.
4. Treat repository Skills as operating specifications. ChatGPT does not automatically import arbitrary SKILL.md files from GitHub into its mobile app.
5. Read back external writes and verify them with tests appropriate to the change.

## Compatibility and limitations

- ChatGPT Android is the primary user interface; app/plugin availability and actions vary by plan, region, account, and mobile surface.
- A GitHub repository stores Skill source and version history; it does not install a Skill into ChatGPT.
- A Notion page stores shared context and operating guidance; it does not by itself activate an app or grant permissions.
- The Multi-AI Orchestrator describes how to use Gemini when a real, authorized Gemini interface is available; it does not itself connect to Gemini or make Gemini callable from ChatGPT.
- Compatible CLI runtimes may support local Skill directories, but local installation is optional.
- Gemini web and Claude web do not automatically import local CLI Skills.

## Optional legacy local tooling

The repository retains a Termux installer for users who explicitly choose a compatible CLI workflow. It is not required by the ChatGPT-first design.

## Validation

The dependency-free validator checks Skill frontmatter, folder names, and byte-for-byte parity of canonical/runtime copies:

    python3 scripts/validate-skills.py

GitHub Actions runs this check on pushes to main, feature branches, and review; pull requests targeting main are also checked.

## Safety

- No secrets, API keys, or passwords belong in this repository.
- Do not treat connection as proof of successful end-to-end operation.
- Do not create background automation or incur metered costs without approval.
- Review scripts before running them.
