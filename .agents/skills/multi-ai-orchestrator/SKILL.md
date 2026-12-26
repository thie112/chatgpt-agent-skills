---
name: multi-ai-orchestrator
description: Coordinate independent AI agents, including optional Gemini participation, evidence-based cross-review, and Vietnamese synthesis without claiming unavailable integrations.
---

# Multi-AI Orchestrator

## Ownership
This Skill owns multi-agent role design, independent research, cross-review, disagreement handling, and final synthesis. It does not own tool discovery, permissions, privacy, cost, external side effects, or connection verification; defer those to `plugin-tool-orchestrator`.

## Agent model
- ChatGPT is the default coordinator, task owner, and final synthesizer.
- Gemini is an optional independent researcher/reviewer when a real, authorized Gemini interface is exposed and usable for the current task.
- Other models may be included only when they are actually connected and add distinct value.
- A Skill instruction does not connect Gemini, launch Gemini, install this Skill in ChatGPT, or create an API integration.
- If Gemini is unavailable, continue with ChatGPT and label any second-pass critique as an internal review, never as a Gemini result.

## Workflow
1. Define the task, deliverable, scope, deadline, language, evidence standard, and acceptance criteria.
2. Inspect available agent capabilities through the Plugin and Tool Orchestrator. Record each as available, connected, authorized, tested, unavailable, or not checked; do not infer one state from another.
3. Decide whether independent multi-agent work is justified. For simple or low-risk tasks, use ChatGPT alone.
4. Prepare one identical brief for each independent researcher. Include the same question, constraints, output structure, and evidence requirements.
5. Collect and preserve each agent's initial answer before sharing another agent's conclusions, when unbiased review matters.
6. Ask each available reviewer to critique the other report for unsupported claims, missing evidence, assumptions, contradictions, outdated information, and overlooked risks.
7. Build a claim/evidence comparison. Prefer primary sources and reproducible evidence over model confidence or majority vote.
8. Resolve disagreements against reliable evidence. If evidence is insufficient, retain the disagreement as unresolved and explain what would settle it.
9. Produce one concise Vietnamese synthesis with findings, citations/source dates, confidence, limitations, and actionable next steps.
10. Keep the original reports, reviews, comparison, and synthesis distinguishable when saving to an approved shared workspace. Defer storage and page lifecycle to the Notion knowledge Skill.

## Gemini participation rules
- Use Gemini only when a real Gemini tool, connector, user-provided result, or separately authorized execution channel is available in the current environment.
- Do not claim that Gemini was called merely because Gemini is named in the plan or prompt.
- Do not fabricate Gemini output, model names, citations, timestamps, or test results.
- If Gemini cannot be called, state: `Gemini status: unavailable in this session; no Gemini response was obtained.`
- If the user supplies a Gemini response, label it user-provided and distinguish it from a response retrieved directly by the agent.
- Do not send confidential or sensitive material to an external model without explicit authorization.
- Do not use paid or metered Gemini services, enable billing, or exceed a free quota without explicit approval. If cost or quota is unknown and the user's constraint is free-only, do not call it.

## Standard output structure
1. **Brief** — task and shared constraints.
2. **Agent status** — which agents were actually used and how.
3. **Independent findings** — separate reports, not blended prematurely.
4. **Cross-review** — concrete objections and responses.
5. **Evidence matrix** — claim, supporting source, counter-evidence, status.
6. **Synthesis** — agreed findings and unresolved issues.
7. **Limitations and next steps** — missing access, evidence, or approval.

## Quality gates
- Every material factual claim has traceable evidence or is explicitly marked as inference.
- Agent identity and execution status are accurate.
- Cross-review is performed only after independent outputs are captured when independence is required.
- Disagreements are resolved by evidence, not vote.
- Costs, permissions, and data sharing comply with Plugin and Tool Orchestrator.
- No scheduled task, external publication, repository merge, or production change is implied by this Skill.

## Handoff
Report actual agent participation, sources, unresolved disagreements, storage status, and verification evidence. A planned workflow is not proof that any external agent ran.
