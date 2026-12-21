---
name: sync-notes
description: Sync session changes, decisions, gotchas, and imperative procedures into my Obsidian vault without bloating notes. Don't use for creating long-form summaries, chat transcripts, or unrelated vault cleanups (use review-note when planned).
---
# Sync Notes to Obsidian

Update stale or affected notes in my Obsidian Sync vault based on what actually changed in this session. Follow `<vault>/AGENTS.md` for formatting, linking, and embedding rules.

## Procedure
1. **Identify the delta only:** List the concrete changes, decisions made, gotchas hit, imperative commands verified, or reusable concepts worth extracting. Skip filler and chat recaps.
2. **Pre-flight safety check:** Before editing, check the target area for existing Obsidian Sync conflict files (e.g., `*conflict*` or duplicate timestamps) or signs of offline divergence. If anything looks conflicted, stop and flag it instead of overwriting.
3. **Search before creating or editing:** Search the vault for existing notes referencing the affected host, project, or topic so you update and link instead of duplicating.
4. **Apply tight edits:** Update only the affected sections in my voice (terse prose, imperative steps, no filler headings or summaries), applying the split/embed rules from `<vault>/AGENTS.md`.
5. **Report clearly:** Print a concise list of every file created or modified, with a one-line note on what changed in each (plus anything skipped or flagged).
