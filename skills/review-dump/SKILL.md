---
name: review-dump
description: Lightly clean up my main info-dump / mega note (typos, formatting, readability) without altering my voice, and surface actionable TODOs, open questions, and items ready to graduate to their own notes. Propose-only with concrete diffs until approved. Don't use for whole-vault health audits (use review-note) or end-of-session delta updates (use sync-notes).
---
# Review Main Info-Dump Note (`review-dump`)

Process my central intake / mega note to make it easier to scan and pull out actionable items—without turning it into an over-structured AI rewrite.

## Procedure
1. **Locate the main dump note:** Ask if ambiguous (do not guess across multiple notes). Follow `<vault>/AGENTS.md` for style and linking rules.
2. **Pre-flight safety check:** Check for Obsidian Sync conflict files around the note before proposing edits. If conflicted, stop and flag it.
3. **Pass A — Light cleanup (formatting & readability):**
   - Fix obvious typos, broken Markdown/list indentation, duplicate blank lines, and messy paste formatting.
   - **Preserve my voice and raw thoughts.** Do not rewrite phrasing, add summaries, invent section trees, or complain that the note is messy/long.
   - Note any verbatim duplicates inside the dump note itself.
4. **Pass B — Surface TODOs & actionable items:**
   - Pull out concrete **TODOs** (missing checkboxes, implied next steps, unfinished tasks).
   - Pull out **open questions / decisions** worth capturing or investigating.
   - Flag **graduation candidates**: items that look ready to move into a dedicated host/project/topic note (only the highest-value few, not every bullet).

## Output Format
Do **not** modify any files on disk until I approve. Return:
1. **Proposed cleanup diff:** A concise unified `diff` (` ```diff `) showing only the formatting/typo edits with minimal surrounding context.
2. **Actionable items found:** Short, grouped lists for:
   - **TODOs**
   - **Open questions / decisions**
   - **Graduation candidates** (which note they'd move to or link from)

End by asking whether to apply the cleanup diff and which items (if any) to extract or convert to checkboxes.
