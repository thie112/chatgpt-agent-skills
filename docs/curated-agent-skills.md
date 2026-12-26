# Curated Agent Skills

Five upstream skills copied for review and use by compatible agent runtimes.

| Skill | Purpose | Upstream |
|---|---|---|
| Ponytail | Minimal complete engineering changes; YAGNI and validation | https://github.com/DietrichGebert/ponytail |
| Unslop | UI audit and visual refinement workflow | https://github.com/heydamir/unslop |
| Elephant Goldfish | Engineering workflow router and approval gates | https://github.com/google/elephant-goldfish-model |
| Agent Reach | Read-only web/social/video research workflow; runtime is separate | https://github.com/Panniantong/Agent-Reach |
| Claude Code Setup | Read-only recommender for Claude Code hooks, skills, plugins and MCP | https://github.com/anthropics/claude-plugins-official |

## Compatibility notes

- Files stored here are not automatically installed or activated in ChatGPT Android.
- Agent Reach's SKILL.md is an agent instruction only; its CLI/browser/channel runtime is not bundled.
- Elephant Goldfish's main router references specialist egm-* skills and host-specific integration documents not mirrored in this import.
- Unslop references additional resources and scripts upstream; this import contains its main SKILL.md only.
- Claude Code Setup requires a compatible Claude Code host/runtime.
- Review each upstream project's license before redistribution or modification.

See docs/skills-sources.md for provenance and source blob SHAs.