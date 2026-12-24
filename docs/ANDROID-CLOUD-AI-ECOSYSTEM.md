# ChatGPT-first AI workspace

**Status:** User-approved design update  
**Updated:** 2026-12-24  
**Primary surface:** ChatGPT Android  
**Budget:** Zero unapproved cost  
**Execution:** User-initiated/manual; no schedules

## 1. Target design

```text
ChatGPT Android
  ├─ ChatGPT model and native tools
  ├─ Connected Notion app → shared memory and project records
  ├─ Connected GitHub app → repository, branches, PRs, CI
  └─ Optional web/cloud services → only when free or explicitly approved
```

Default workflow does not require Termux, root, CLI agents, Make, a self-hosted gateway, or a separate cloud server.

## 2. Responsibilities

- **ChatGPT:** primary control plane; understand the request, plan, research, analyze files, draft outputs, and invoke available connected apps/tools.
- **Notion:** shared memory, operating guide, decisions, Skill/Plugin/AI/Test registries, and evidence. Search first; update the existing approved destination.
- **GitHub:** canonical source for Skill specifications, code, documentation, tests, review branches, and CI.
- **Web/cloud:** optional capability for tasks that need current public information or a service not available natively. Check pricing, quota, privacy, and permissions before use.
- **Other LLMs:** Claude/Gemini are optional. Do not call external APIs until connection, quota, data-sharing approval, and cost are verified.

Make is excluded from the current design unless the user explicitly requests it.

## 3. Important product boundary

A Skill file in GitHub or Notion is a reusable instruction artifact, not an installation package for the ChatGPT Android app. ChatGPT does not automatically import arbitrary `SKILL.md` files from those locations.

Use the Skill as an operating specification in the conversation, or through a supported in-product Plugin/Skill workflow when that capability is available. Connected apps provide only the data and actions granted by their own authorization and product support. Availability can vary by plan, region, account, and interface.

## 4. Standard mobile workflow

1. Start in ChatGPT Android and state the desired outcome.
2. ChatGPT identifies the relevant Notion project context and searches existing records before proposing new ones.
3. ChatGPT checks GitHub or other connected apps only when the task needs them.
4. ChatGPT performs read-only inspection first.
5. For a write, use the existing approved page/branch and the smallest possible change. Ask before deletion, sharing changes, schema changes, merge, release, deployment, or external publication.
6. Read back the changed resource and verify it. Run CI/tests when available.
7. Record the decision, source, date, verification state, and remaining uncertainty in the existing Notion destination when the user has authorized the write.
8. Report completed, blocked, and unverified work separately.

## 5. Cost and privacy controls

- Default to existing ChatGPT capability and already-connected apps.
- No API call to Claude/Gemini, paid crawl, paid hosting, trial, or credit purchase without explicit approval for that cost.
- Check remaining quota before metered operations; do not assume free tiers are unlimited or permanent.
- Do not send private Notion data to an external model/service without explicit authorization.
- Never store API keys, OAuth tokens, passwords, or private keys in Notion or GitHub.
- No schedules, recurring jobs, or background monitors unless explicitly requested.

## 6. Optional local/CLI workflow

Local tools are out of scope for the default mobile setup. The repository may retain legacy Termux and CLI support for a user who explicitly opts in later. Do not ask the user to install Termux or run shell commands as a normal next step.

## 7. Verification states

- **Connected:** the connector is available in the current session.
- **Partial:** only some required operations are available.
- **Needs authorization:** provider login or permission is missing.
- **Not connected:** no usable connection evidence.
- **Not run / Blocked / Passed / Failed:** use only based on actual operation-level tests and readback.

A successful login is not proof that the target workflow works.

## 8. Acceptance criteria

- [x] ChatGPT is the primary mobile control plane.
- [x] Notion remains the shared memory and existing structure is preserved.
- [x] GitHub remains the canonical Skill/source repository.
- [x] No mandatory Termux, Make, CLI, or cloud-hosting dependency.
- [x] No paid service, trial, or unapproved metered API call.
- [x] No schedule or background automation.
- [ ] Verify Notion and GitHub app actions from the user's actual ChatGPT Android interface, if not already exercised in that interface.
- [ ] Verify any optional external model/cloud capability only if the user later requests it.

## 9. Change log

- 2026-12-24: Replaced the default Termux/local-first approach with a ChatGPT-first mobile workflow at the user's direction. Kept legacy CLI tooling optional; clarified that GitHub/Notion Skill files do not auto-install into ChatGPT Android.
