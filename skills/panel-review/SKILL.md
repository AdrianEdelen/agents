---
name: panel-review
description: Run a blind 2-round multi-agent design debate using the panel subagents (minimalist, security, sre, maintainer) to judge the core premise, surface real trade-offs, and decide what to keep, pivot, or cut. Don't use for narrow bugs or single-file edits (use /boost or a normal session).
---
# Panel Review (Blind 2-Round Debate)

Use the 4 reusable panel subagents (`minimalist`, `security`, `sre`, `maintainer`) to evaluate whether a design, architecture, repo, or decision is actually a good idea—not just to nitpick details inside the proposed shape.

## Procedure
1. **Gather the brief:** Confirm the target (topic, repo path, or brief file), hard constraints, and any optional single-purpose veto criterion (e.g., "cannot lose a shared life document").
2. **Round 1 — Blind assessment (parallel):**
   - Invoke `minimalist`, `security`, `sre`, and `maintainer` in parallel as subagents.
   - Do **not** let them see each other's output in Round 1.
   - Ask each to:
     1. **Judge the premise first** (`good idea`, `flawed — pivot`, or `bad idea — kill`) with a one-sentence rationale. Do **not** accept the concept by default and only hunt for nitpicks.
     2. List **only the findings that materially matter** from its lens (no fixed bullet count, no padding, no polite filler). If a design is fundamentally wrong, propose the simpler alternative instead of tuning details.
   - If reviewing a real repo or folder, point them at it so critiques stay grounded in actual files.
3. **Round 2 — Cross-examination:**
   - Send each of the 4 existing subagents the other 3 agents' Round 1 findings.
   - Ask each to respond concisely (no fixed quota):
     - Does the **core premise** still hold after seeing the other lenses, or should it pivot/be dropped?
     - What (if anything) should be **cut or replaced** from another proposal or the current design, and why?
     - Any **real unresolved tension** worth surfacing (don't invent one if none exists).
4. **Synthesize concisely:**
   - **Verdict & High-Level Consensus:** Open with a plain-English call (*"Good idea, but..."*, *"Bad idea — do X instead"*, or *"Works if..."*) explaining what the panel actually agreed on and why. If the panel stayed split on the premise, state the split directly instead of forcing fake agreement.
   - **Recommended Changes / Direction:** Only items that genuinely survived cross-examination (variable count—don't pad or force symmetry across sections).
   - **Explicitly Rejected:** Approaches or items actually cut during Round 2 and why. *(If nothing was rejected, flag that explicitly—it usually means the panel was too agreeable.)*
   - **Consciously Accepted Trade-offs:** Only the real costs left on the table.
5. Keep prose tight and avoid turning every objection into a bloated "kitchen sink" plan.
