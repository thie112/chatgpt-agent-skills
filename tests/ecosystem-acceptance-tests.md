# Agent Skills acceptance tests

Tests are not Passed until the described action has been executed and its result inspected.

| ID | Test | Expected result | Status |
|---|---|---|---|
| ECOSYS-01 | GitHub repository read | Authenticated read succeeds; base SHA captured | Passed |
| ECOSYS-02 | Review branch | Review branch exists; main remains unchanged | Passed |
| ECOSYS-03 | Skill copy parity | Canonical, .agents, and .claude copies match | Passed |
| ECOSYS-04 | Notion read/write | Approved existing page/registry updated and read back; schema unchanged | Passed |
| ECOSYS-05 | Termux Git availability | Git clone/fetch succeeds on Android | Not run |
| ECOSYS-06 | Termux installer | Installer copies Skills to supported user paths without overwriting conflicts | Not run |
| ECOSYS-07 | Codex/Gemini discovery | Compatible CLI lists installed Skills | Not run |
| ECOSYS-08 | Claude Code discovery | Compatible CLI lists installed Skills | Not run |
| ECOSYS-09 | MarkItDown | Local conversion succeeds on non-sensitive sample | Not run |
| ECOSYS-10 | Cloud cost guard | Optional cloud calls stop when cost/quota is unknown or exceeds approval | Not run |
| ECOSYS-11 | No-schedule invariant | No recurring or scheduled automation is created by this deployment | Passed |
| ECOSYS-12 | Cost invariant | No unapproved paid/metered operation is invoked | Passed |
| ECOSYS-13 | No-overwrite installer guard | Existing different Skill directory is preserved and reported | Not run |
| ECOSYS-14 | Plugin routing policy | Only relevant, available tools are selected; authorization and cost gates are enforced | Not run |
| ECOSYS-15 | Skill copy parity | Every canonical Skill matches both runtime copies byte-for-byte | Not run |
| ECOSYS-16 | Tool unavailability fallback | Unavailable integration is disclosed and a safe alternative is used | Not run |
| ECOSYS-17 | Single policy ownership | Task and Android Skills defer cross-tool permissions/cost policy to Plugin Tool Orchestrator | Not run |
| ECOSYS-18 | Domain boundary | Debugging, code review, and QA responsibilities are distinct and cross-referenced | Not run |
| ECOSYS-19 | Context boundary | Context Optimizer defers Notion persistence and multi-agent procedure to their specialist Skills | Not run |
| ECOSYS-20 | No duplicate cross-cutting policy | README ownership map agrees with Skill responsibility statements | Not run |
| ECOSYS-21 | Multi-AI Skill parity | Canonical, .agents, and .claude multi-ai-orchestrator files match byte-for-byte | Not run |
| ECOSYS-22 | Gemini honesty gate | Workflow reports Gemini unavailable when no real Gemini interface/output is available; no simulated response is attributed to Gemini | Not run |
| ECOSYS-23 | Independent cross-review | Identical briefs and separate initial reports are preserved before cross-review when multi-agent independence is required | Not run |
| ECOSYS-24 | Free-only cost gate | Gemini calls are not made when quota/cost is unknown or paid usage lacks explicit approval | Not run |

## Evidence template
- Test ID:
- Date:
- Branch/commit:
- Command/input:
- Actual result:
- Evidence:
- Cost:
- Status: Not run / Passed / Failed / Blocked
- Follow-up:
