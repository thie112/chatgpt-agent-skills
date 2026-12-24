# Ecosystem acceptance tests

All tests begin as **Not run**. Do not mark Passed without observed evidence.

| ID | Test | Expected result | Status |
|---|---|---|---|
| ECOSYS-01 | Read repository and current branch | Authenticated read succeeds; main SHA captured | Passed |
| ECOSYS-02 | Create feature branch | Branch created from current main; main unchanged | Passed |
| ECOSYS-03 | Skill copy parity | skills/, .agents/skills/, .claude/skills/ copies are identical | Not run |
| ECOSYS-04 | Android Skill discovery | Target Android runtime discovers the Skill using documented mechanism | Not run |
| ECOSYS-05 | Notion read | Authorized connector reads the intended existing page/data source | Passed |
| ECOSYS-06 | Notion test write/readback | Approved test write is read back correctly; no schema/permission changes | Not run |
| ECOSYS-07 | Make authorization | User-authorized Make connection can access intended resources | Blocked |
| ECOSYS-08 | Make scenario dry run | Manual-only, bounded, no paid calls; operations/credits measured | Blocked |
| ECOSYS-09 | Claude/Gemini independent calls | Both actual models return separate reports from same brief | Blocked |
| ECOSYS-10 | Firecrawl budget guard | Workflow checks balance and stops at approved threshold | Not run |
| ECOSYS-11 | Termux MarkItDown | Local conversion succeeds on a non-sensitive sample file | Not run |
| ECOSYS-12 | Approval gate | Write/delete/share/publish actions pause until approval | Not run |
| ECOSYS-13 | No-schedule invariant | No scheduled or recurring automation is created | Passed |
| ECOSYS-14 | Cost invariant | No unapproved paid or metered service is invoked | Passed |

## Test evidence template

- Test ID:
- Date:
- Environment:
- Input/sample:
- Actual result:
- Evidence URL/log:
- Cost/credits consumed:
- Status: Not run / Passed / Failed / Blocked
- Follow-up:
