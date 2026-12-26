# Android-first ecosystem acceptance tests

Tests are not considered Passed until the described action has been executed and read back.

| ID | Test | Expected result | Status |
|---|---|---|---|
| ECOSYS-01 | GitHub repository read | Authenticated read succeeds; base SHA captured | Passed |
| ECOSYS-02 | Review branch | Feature branch created from main; main unchanged | Passed |
| ECOSYS-03 | Skill copy parity | Canonical, .agents, and .claude copies match | Passed |
| ECOSYS-04 | Notion read/write | Approved existing page/registry updated and read back; schema unchanged | Passed |
| ECOSYS-05 | Termux Git availability | Git clone/fetch succeeds on Android | Not run |
| ECOSYS-06 | Termux installer | Installer copies Skills to supported user paths without overwriting conflicts | Not run |
| ECOSYS-07 | Codex/Gemini discovery | Compatible CLI lists installed Skills | Not run |
| ECOSYS-08 | Claude Code discovery | Compatible CLI lists installed Skills | Not run |
| ECOSYS-09 | MarkItDown | Local conversion succeeds on non-sensitive sample | Not run |
| ECOSYS-10 | Cloud cost guard | Optional cloud calls stop when cost/quota is unknown or exceeds approval | Not run |
| ECOSYS-11 | No-schedule invariant | No recurring or scheduled automation exists from this deployment | Passed |
| ECOSYS-12 | Cost invariant | No unapproved paid/metered operation is invoked | Passed |
| ECOSYS-13 | No-overwrite installer guard | Existing different Skill directory is preserved and reported | Not run |
| ECOSYS-14 | Plugin routing policy | Skill selects only relevant available tools and enforces cost/permission gates | Not run |
| ECOSYS-15 | Skill copy parity for plugin router | Canonical, .agents, and .claude copies have identical content | Not run |
| ECOSYS-16 | Tool unavailability fallback | Unavailable integration is disclosed and a safe supported alternative is used | Not run |

## Evidence template
- Test ID:
- Date:
- Device/runtime:
- Command/input:
- Actual result:
- Evidence:
- Cost:
- Status: Not run / Passed / Failed / Blocked
- Follow-up:
