# Android-first AI workspace

**Status:** User-approved implementation plan  
**Updated:** 2026-12-24  
**Platform:** Xiaomi Turbo 3 / Android 16, no root  
**Budget:** Free-only; no unapproved metered usage  
**Execution:** User-initiated/manual; no schedules

## 1. Target design

Android (ChatGPT app / browser / Termux)
  - ChatGPT: primary assistant and control plane
  - Termux: local scripts, Git, Python, document conversion
  - Compatible CLI agents (optional): Codex, Gemini CLI, Claude Code
  - GitHub: canonical Skill/script repository and version history
  - Notion: shared memory, registries, approved decisions and evidence
  - Optional cloud services: only free or already-approved included quota

Make is not a required component and is excluded from this design unless the user later requests it. No cloud hosting or always-on gateway is required for the initial deployment.

## 2. What is actually available

- GitHub connector: connected and authorized; review branch and draft PR have been created.
- Notion connector: connected; existing AI Skill & Plugin Manager page and existing registries can be updated.
- ChatGPT Android: primary UI; local files/skills are not automatically installed into the ChatGPT mobile app.
- Termux: user previously opened the app, but current Python/Git/MarkItDown installation state must be checked on-device before assuming readiness.
- Firecrawl: connector is available, but credits are finite; use only when needed and check balance first.
- Claude/Gemini: optional external agents; connection and free quota are not verified in this implementation.
- MarkItDown: optional local document converter; installation and ARM64 compatibility on this device remain unverified.

## 3. Repository layout and install targets

Canonical Skills: skills/<skill-name>/SKILL.md

Runtime discovery directories:
- Codex and Gemini CLI: ~/.agents/skills/
- Claude Code: ~/.claude/skills/

The Termux installer copies Skills only into directories that are relevant and safe to create. It does not install agent CLIs, alter ChatGPT, request root, or overwrite conflicting existing Skill directories. If a target Skill exists and differs, the installer reports a conflict and leaves it unchanged.

ChatGPT Android cannot consume arbitrary local SKILL.md files from Termux. Use the Skill instructions as reference in ChatGPT, or use a runtime that supports the local Skill directory format.

## 4. Local deployment steps

1. Install/update Termux from a trusted official distribution source.
2. In Termux, install Git if missing: pkg update && pkg install git.
3. Clone the repository or run the supplied installer script from the reviewed branch.
4. The installer checks and copies repository Skills to supported local discovery paths without overwriting conflicts.
5. In each installed CLI runtime, use its documented skill-list/reload command and run a harmless test prompt.
6. Keep Termux and CLI packages updated deliberately; do not run unreviewed remote shell scripts with curl | bash.

## 5. Optional document processing

MarkItDown can be installed in a Python virtual environment only after checking Python version and package compatibility on Android ARM64. Install only the extras required for the user's actual formats. If native dependencies fail or package support is unclear, use a supported desktop environment or a trusted free converter; do not upload private files without approval.

## 6. Optional cloud usage

- Use cloud only when local processing or ChatGPT-native tools cannot meet the requirement.
- Do not assume any free tier is permanent or unlimited.
- Do not create a paid trial, buy credits, or call metered APIs without explicit approval.
- Claude/Gemini multi-agent calls are optional and must be marked unavailable until connection and quota are verified.
- No scheduled or background automation.

## 7. Verification

- Repository CI validates Skill frontmatter, canonical/runtime copy parity, and installer safety.
- Local installer must be run by the user on the phone; remote GitHub access does not equal device access.
- Verify installed directory paths and skill discovery in the actual CLI runtime.
- Verify MarkItDown conversion using a non-sensitive sample file.
- Record only tests actually run and their evidence.

## 8. Acceptance criteria

- [x] Review branch contains the orchestrator Skill and architecture.
- [x] Canonical and runtime copies of the orchestrator Skill are identical.
- [x] Notion metadata and test records have been created and read back.
- [ ] Android Termux installer executed successfully on device.
- [ ] Target CLI runtime discovers the installed Skills.
- [ ] Optional MarkItDown conversion passes on a sample.
- [ ] Optional external AI connections and quotas verified, only if needed.
- [x] No Make dependency, no schedules, no paid service calls in this phase.
- [x] Existing Notion structure and permissions preserved.

## 9. Change log

- 2026-12-24: Initial Android-first architecture; Make removed as a dependency; local Termux deployment and optional cloud usage documented.
