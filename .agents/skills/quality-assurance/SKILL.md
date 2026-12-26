---
name: quality-assurance
description: Plan and evaluate tests for software, workflows, data transformations, and integrations. Use before release, after a fix, or when a result must be checked against explicit acceptance criteria.
---

# Quality Assurance

## Ownership boundary

This Skill owns acceptance criteria, test strategy, execution, and evaluation. It does not own general tool authorization, cost, privacy, or integration policy; defer those to plugin-tool-orchestrator. It does not replace independent code/security review; use code-review-security for that.

## Objective

Provide proportionate, repeatable evidence that a deliverable meets its acceptance criteria and identify what remains untested.

## Workflow

1. **Define acceptance criteria**
   - Convert the request into observable pass/fail conditions.
   - Identify supported platforms, versions, inputs, outputs, and constraints.
   - Separate mandatory criteria from optional enhancements.

2. **Assess risk**
   - Consider user impact, data loss, security, frequency, reversibility, and failure detectability.
   - Prioritize high-impact and high-likelihood failure modes.

3. **Design tests**
   Include as relevant:
   - Happy path
   - Boundary and invalid inputs
   - Failure and recovery paths
   - Permissions and authentication
   - Compatibility across stated versions/platforms
   - Regression coverage
   - Data integrity and persistence
   - Performance only where measurable and relevant

4. **Execute safely**
   - Use isolated or test environments when possible.
   - Do not use real customer data or production credentials unless explicitly authorized and necessary.
   - Do not run destructive tests against live systems without approval.
   - Record exact commands, versions, fixtures, and outputs when available.

5. **Evaluate**
   - Map each acceptance criterion to evidence.
   - Mark each as Pass, Fail, Blocked, or Not tested.
   - Investigate failures; do not hide flaky or inconclusive results.
   - Distinguish test coverage from correctness guarantees.

6. **Report**
   - Summary and overall readiness
   - Acceptance criteria and status
   - Tests executed and results
   - Defects and severity
   - Untested areas and limitations
   - Recommended next step

## Guardrails

- Never invent a test run or claim a pass without observed evidence.
- A successful build does not prove runtime correctness.
- A passing sample does not prove all edge cases.
- Ask before modifying production data, publishing a release, or triggering paid services.
