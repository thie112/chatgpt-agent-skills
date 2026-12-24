# Android + Cloud AI Ecosystem

**Status:** Approved implementation blueprint  
**Date:** 2026-12-24  
**Target:** Android + Cloud; cost-minimizing; manual execution; approval before consequential writes.

## 1. Goals and non-goals

Build a practical AI workspace controlled from Android, using cloud orchestration only where it adds value. Keep Notion as the shared knowledge layer and GitHub as the versioned source of truth for reusable code and skills.

Non-goals for this phase:
- No paid hosting, API credits, model subscriptions, or paid trials.
- No scheduled/recurring automation.
- No changes to Notion permissions, database schemas, views, or hierarchy.
- No production deployment, GitHub merge, or public release without a separate approval.

## 2. Existing assets

- Android device: Xiaomi Turbo 3, Android 16, 12 GB RAM (reported; runtime behavior still requires device testing).
- ChatGPT: primary user interface; use only tools and connectors actually available in the current account/session.
- Notion: existing Agent Operating Guide, private Skills, Skill Registry, Plugin Registry, Test Center, AI Compatibility matrix, and multi-AI workflow page.
- GitHub: thie112/chatgpt-agent-skills; canonical skills live in skills/, with synchronized runtime copies under .agents/skills/ and .claude/skills/.
- Firecrawl: authenticated connector; available balance is a live value and may change. Check before metered research.
- Make: intended orchestrator, but authorization and Notion read/write test must pass before it is marked connected.
- MarkItDown: intended local/self-hosted document converter; not yet verified on the phone or cloud.

## 3. Target topology

Android (ChatGPT app / browser / Termux)
        |
        | user request + approval
        v
ChatGPT (primary control plane)
        |
        +---- Native connected tools (GitHub, Notion, Firecrawl)
        |
        +---- Make (manual trigger; only after authorization)
        |        |
        |        +---- Claude API (if usable quota/key exists)
        |        +---- Gemini API (if usable quota/key exists)
        |        +---- Notion API/MCP (scoped, verified)
        |
        +---- Local Termux utilities
                 |
                 +---- MarkItDown (selective extras)
                 +---- file pre-processing / checks

Notion: shared memory, registries, briefs, evidence, final reports
GitHub: source, Skills, tests, version history

A custom remote MCP gateway is not a prerequisite for the first phase. Use already-connected tools and documented platform connectors first. Add a gateway only after a specific missing capability is identified and an approved no-cost hosting path is verified.

## 4. Execution modes

### Mode A — Android-only / local
- User initiates tasks from ChatGPT or Termux.
- Process files locally where practical.
- Keep sensitive documents on-device unless an external upload is necessary and approved.
- Do not rely on Android background execution for always-on workloads.

### Mode B — Cloud-assisted manual run
- User initiates a Make scenario manually.
- Make checks inputs and budget limits.
- Claude and Gemini research independently only if their connections and available quotas are confirmed.
- A review stage compares evidence and disagreements.
- A synthesis stage writes a draft result.
- Notion write occurs only after the workflow's approved write gate.
- Every run records execution status and any metered usage.

### Mode C — fallback
If Make authorization or model quota is unavailable, ChatGPT handles the task using currently connected tools. Clearly label it as single-model execution rather than multi-agent research.

## 5. Cost policy

1. No purchases, paid trials, upgrades, or paid hosting.
2. No API call with a possible charge unless the user explicitly approves that specific cost.
3. Treat Firecrawl credits and Make operations as metered resources; check balances before use.
4. Prefer free/local conversion with MarkItDown and avoid uploading documents to a paid converter.
5. Avoid unnecessary multi-agent fan-out. Use two models only when independent review adds meaningful value.
6. Apply hard caps, timeouts, bounded retries, deduplication, and manual invocation.
7. Stop rather than silently fall back to a paid service.

## 6. Permissions and approval gates

- Read/search: allowed only through connected, authorized tools.
- GitHub: implement in a feature branch; do not write to main, merge, publish, or change repository permissions without separate approval.
- Notion: update existing canonical pages and records only; preserve databases, schema, relations, views, page hierarchy, and permissions.
- Notion create/update/delete, database mutation, sharing, moving, or reorganizing: require explicit scope approval.
- External model calls: send only the minimum necessary content; do not send secrets or sensitive personal data.
- Schedules/background automations: disabled unless specifically requested.

## 7. Initial implementation sequence

1. Add a reusable orchestrator Skill and architecture documentation to GitHub in a review branch.
2. Review the diff and validate the three Skill copies are identical.
3. Update the existing Notion AI Skill & Plugin Manager page with implementation state and evidence; do not change its database structure.
4. Add or update only relevant Skill Registry/Test Center records if exact existing rows and schemas are verified.
5. Verify Make authorization and a safe read-only Notion operation. Do not create a paid scenario run.
6. Prepare a manual scenario design; wait for account-side authorization and inspect credits before execution.
7. Test MarkItDown locally in Termux with only the needed format extras; do not install a cloud service.
8. Add further MCP services or frameworks only if a concrete gap remains.

## 8. Acceptance criteria

- [ ] GitHub feature branch exists and contains the approved additions.
- [ ] Canonical Skill and runtime copies are byte-identical.
- [ ] Existing main branch remains unchanged.
- [ ] Notion architecture page updated without changing schema or permissions.
- [ ] Make is marked Connected only after authorization and a real safe read/write verification.
- [ ] No paid service or metered operation is invoked without separate approval.
- [ ] No schedule or recurring automation is created.
- [ ] Every test is marked Passed only with direct evidence.

## 9. Known blockers

- Make connection is currently recorded as Needs authorization; scenario-level Notion access is not verified.
- Claude/Gemini external API connections and available quotas must be checked in their own accounts before orchestration.
- ChatGPT Android does not automatically install skills from a GitHub repository; runtime-specific Skill support must be verified.
- Android Termux installation and runtime behavior for MarkItDown remain unverified.
- A cloud-hosted always-on gateway cannot be assumed free; defer until hosting cost and limits are proven.

## 10. Change log

- 2026-12-24: Initial approved blueprint for Android + Cloud implementation, with free-only cost policy and manual execution.
