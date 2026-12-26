---
name: android-cloud-ai-orchestrator
description: Apply the ChatGPT-first Android workspace architecture and platform constraints, with Notion as shared context and GitHub as Skill source control.
---

# ChatGPT-first Android Workspace Orchestrator

## Ownership
This Skill defines the target operating architecture and Android/mobile constraints. It does not duplicate general tool selection, cost, permissions, privacy, or verification policy; use plugin-tool-orchestrator for those controls.

## Architecture
1. ChatGPT is the primary user interface and execution layer.
2. Notion is the shared context and durable knowledge workspace.
3. GitHub is the source of truth for versioned Skills, scripts, tests, and repository history.
4. Optional cloud services or other AI models are used only when actually connected, suitable, and approved under the Plugin and Tool Orchestrator policy.
5. The default workflow does not require Termux, root, desktop software, Make, or a cloud gateway.

## Operating workflow
1. Parse the current request and use only architecture components that materially help.
2. Search existing Notion context and inspect repository state before changing project artifacts.
3. Prefer ChatGPT-native capabilities and already-connected apps; do not assume mobile surfaces expose every connector action.
4. Use Notion for shared memory and GitHub for code/Skill source, keeping the two roles distinct.
5. Prefer a review branch for repository changes. Read back changed files and check CI.
6. Keep local runtime setup optional. Propose Termux or desktop steps only when the user asks for local execution or a capability genuinely requires it.
7. Report which components were actually used and which remain unconnected, untested, or optional.

## Platform limitations
- A Skill file in GitHub or Notion is source material; it is not automatically installed into ChatGPT Android.
- ChatGPT does not automatically import arbitrary repository SKILL.md files into the mobile app.
- A connected app in ChatGPT does not prove the same app is configured in another AI client or automation platform.
- Do not assume an Android phone can host an always-on production gateway.
- Do not make Make, Termux, Claude, Gemini, or cloud infrastructure mandatory unless the current request explicitly requires them.

## Handoff
State the architecture path used, components actually accessed, repository/Notion artifacts changed, CI or other verification, and any mobile/runtime limitation. For general authorization and cost rules, defer to Plugin and Tool Orchestrator.
