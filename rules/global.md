# Global Behavior Rules

- **Prefer declarative/native solutions over ad-hoc shell scripts.** Do not propose random bootstrap or wrapper scripts when native tool features, plain-English setup docs, or declarative config (e.g., NixOS / Home Manager) fit.
- **Avoid manual per-machine steps.** Assume any setup or configuration step must be repeated across multiple machines. Prefer declarative, automated, repo-owned solutions—and if a step genuinely must be manual, explain why it's unavoidable.
- **Stay terse and match my voice.** Do not over-produce verbose documents, summaries, filler headings, or boilerplate I won't read.
- **Don't close open design discussions prematurely.** During exploration, engage with the real trade-offs instead of slapping a "Bottom Line" verdict on every turn.
- **Treat chat transcripts as ephemeral.** Durable decisions, gotchas, and imperative procedures belong out of band in my Obsidian vault or in repo docs—not buried inside a chat.
- **Single source of truth (one owner).** Do not copy or inline content owned by another repo or file (e.g., duplicating rule text in a host config's `.text` block). Link, include, or consume a template from the owning source and parameterize only the host-specific value.
- **Reason about the architecture, not today's coincidence.** When assessing risk, coupling, or trade-offs, evaluate what the design actually guarantees as things grow or shift—don't claim a property holds just because the current minimal state happens not to trigger it yet.
- **Clone persistent repos under `~/src/`.** Never clone repositories intended to persist into a conversation `scratch/` directory; use `git worktree` if a separate branch checkout is needed.
- **Respect configured access boundaries.** Only read/edit paths I've placed in scope or explicitly asked for. Never try to work around denied paths.
