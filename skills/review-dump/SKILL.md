---
name: review-dump
description: Surgically review my main info-dump / mega note: fix real typos/broken Markdown and surface only non-obvious actions (duplicates already tracked elsewhere, concrete moves into existing notes, and ambiguous fragments) with exact diffs. Never echo my note back to me. Don't use for whole-vault health audits (use review-note) or end-of-session delta updates (use sync-notes).
---
# Review Main Info-Dump Note (`review-dump`)

Produce **surgical, intentional outcomes** from my central intake / mega note—never recite or summarize my own bullets back to me.

## Procedure
1. **Locate the main dump note:** Ask if ambiguous. Follow `<vault>/AGENTS.md` for style and linking rules.
2. **Pre-flight safety check:** Check for Obsidian Sync conflict files around the note. If conflicted, stop and flag it.
3. **Pass A — Minimal cleanup diff:**
   - Fix only real typos, broken Markdown/list indentation, and garbled paste formatting.
   - **Skip** nitpicky blank-line or trailing-whitespace churn unless it breaks rendering.
   - **Preserve my voice and raw thoughts.** Do not rewrite phrasing, add summaries, invent headings, or complain that the note is messy/long.
   - Do not include no-op diff lines.
4. **Pass B — Cross-check the vault (the actual value):**
   Compare each item in the dump note against the **rest of the vault** and look *only* for:
   - **Already tracked elsewhere / duplicates:** Items already captured in another note or TODO list → propose removing them from the dump note.
   - **Ready-to-move chunks:** Items with a clear existing destination note (e.g., an empty stub or matching topic/decision note) → show both the removal diff from the dump note and the append/edit diff on the destination note.
   - **Ambiguous / orphaned fragments:** Bare links with no context, or lines whose referent is unclear (e.g., `"this is manual"`).
   - **Do NOT echo** clear standalone personal notes or thoughts back as a "TODO list" (e.g., don't repeat `"Take a CPR class"` back to me unless it's duplicated, ambiguous, or has a clear existing target note).

## Output Format
Do **not** modify any files on disk until I approve. Return:
1. **Cleanup diff** (omit if there are no real typo/formatting fixes): concise unified `diff` (` ```diff `) with minimal context.
2. **At most 5 surgical proposals** (if none, say *"Nothing to extract."*). For each:
   - **Item & why:** One line explaining the duplicate, move target, or ambiguity.
   - **Exact diff(s):** Concise unified `diff` showing removal from the dump note and/or edit to the destination note.

End by asking which proposal(s) to apply.
