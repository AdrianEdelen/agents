---
name: panel-review
description: Run a blind 2-round multi-agent design debate using the panel subagents (minimalist, security, sre, maintainer) to surface gaps, trade-offs, and items to cut. Don't use for narrow bugs or single-file edits (use /boost or a normal session).
---
# Panel Review (Blind 2-Round Debate)

Use the 4 reusable panel subagents (`minimalist`, `security`, `sre`, `maintainer`) to stress-test a design, architecture, repo, or decision without premature convergence.

## Procedure
1. **Gather the brief:** Confirm the target (topic, repo path, or brief file), hard constraints, and any optional single-purpose veto criterion (e.g., "cannot lose a shared life document").
2. **Round 1 — Blind proposals (parallel):**
   - Invoke `minimalist`, `security`, `sre`, and `maintainer` in parallel as subagents.
   - Do **not** let them see each other's output in Round 1.
   - Ask each for 3–5 terse, opinionated bullets from its own lens only (no polite filler).
   - If reviewing a real repo or folder, point them at it so critiques stay grounded in actual files.
3. **Round 2 — Cross-examination:**
   - Send each of the 4 existing subagents the other 3 agents' Round 1 findings.
   - Force each agent to answer in 3 terse bullets:
     1. **One concrete thing to CUT** (from another proposal or the current design) and why.
     2. **Biggest tension** with another auditor.
     3. **#1 Phase 1 fix.**
4. **Synthesize concisely:**
   - **Consensus Phase 1 fixes** (only what actually survived cross-examination).
   - **Explicitly Rejected** (items cut during Round 2 and why—if nothing was cut, the panel didn't actually debate).
   - **Consciously accepted trade-offs.**
5. Keep prose tight and avoid turning every objection into a bloated "kitchen sink" plan.
