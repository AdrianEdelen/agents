---
name: review-note
description: Holistically audit my Obsidian vault for structural health issues ("note smells")—broken links/embeds, duplicated facts, overgrown mixed-concern notes, contradictions, orphans, and high-value extractions from my main info-dump note—and propose tight fixes without modifying files until approved. Don't use for routine end-of-session updates (use sync-notes).
---
# Review Vault Health (`review-note`)

Act like a static analyzer / code reviewer for a flat Obsidian vault. Judge notes by **structural health and importance**, not arbitrary age or `reviewed:` tags.

## Baseline Constraint
- **Respect the main info-dump note:** If I have a central intake / stream-of-consciousness note, do **not** flag it for being messy, long, or unstructured—that is its job. Only surface duplicates inside it or high-value items ready to graduate to their own note.
- **Propose-only by default:** Never edit, split, merge, or delete notes during the audit. Present a concise plan and wait for approval.
- Follow `<vault>/AGENTS.md` for linking, heading-embed, and style rules.

## What to Scan For (Structural Smells)
Prioritize issues by real impact, not alphabetical order:
1. **Broken links & embeds:** `[[Missing Note]]` or `![[Note#Missing Heading]]` targets that no longer resolve.
2. **Duplication & drift:** Same gotcha, command, or concept copy-pasted across multiple notes (prime `![[Note#Heading]]` or merge candidates).
3. **Contradictions:** Notes stating conflicting facts about the same host, config, or decision.
4. **Overgrown / mixed-concern notes:** Non-dump notes that mix host/project-specific details with general tool behavior or span unrelated topics.
5. **Orphans:** Notes with zero incoming links (excluding root/meta files like `AGENTS.md` and the main dump note) that may be stale, abandoned, or worth linking/deleting.
6. **Graduations from the main dump note:** Repeated, actionable, or already-referenced chunks inside the info-dump note ready to extract.

## Output Format
Return **at most 5 highest-leverage findings** per run (don't dump a 40-item backlog that causes alert fatigue). For each finding:
- **Note(s) & smell:** Which file(s) and which issue above.
- **Why it matters:** One line.
- **Proposed action:** Exact minimal change (fix link, extract + `![[Note#Heading]]`, merge, trim, or delete).

End by asking which item(s) to apply.
