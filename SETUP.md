# SETUP (Machine Bootstrap)

Instructions for an AI agent (or human) wiring this repo onto a new workstation.

## NixOS / Home Manager (declarative)
Consume this repo as a flake input (`github:AdrianEdelen/agents`) and import `inputs.agents.homeManagerModules.default`:

```nix
programs.antigravityAgents = {
  enable = true;
  vaultPath = "~/Obsidian/MainVault"; # optional; null skips obsidian.md
};
```

Do not duplicate rule content in your Home Manager config—the module links files directly from this repo and renders `rules/obsidian.md.tmpl` with `vaultPath`.

For live local iteration before committing, pass `--override-input agents path:~/src/agents`.

## Non-NixOS (Debian / Bazzite / macOS)
1. Clone this repo globally at `~/src/agents` (or `git -C ~/src/agents pull` if already present).
2. Symlink directly from the repo (single source of truth—no wrapper copies):
   - `~/.gemini/AGENTS.md` → `~/src/agents/rules/global.md`
   - `~/.gemini/config/agents` → `~/src/agents/agents`
   - `~/.gemini/config/skills` → `~/src/agents/skills`
3. If using an Obsidian vault, render `~/src/agents/rules/obsidian.md.tmpl` to `~/.gemini/config/rules/obsidian.md`, replacing `{{VAULT_PATH}}` with your vault path (use `~/` if under `$HOME`). Verify `<vault>/AGENTS.md` exists first.

## Rules & Safety Checks
- **Allow vault access in the sandbox:** `obsidian.md` only tells the agent *where* the vault is—it does not mount it inside the terminal sandbox. Add an `Allow` rule in `/permissions` (or Settings → Permissions) using the **absolute path** (not `~/`):
  - `write_file(<abs-vault-path>)` for reading, searching, and editing notes (implicitly grants `read_file`), or
  - `read_file(<abs-vault-path>)` for read/search only.
- **No clobbering:** If `~/.gemini/AGENTS.md`, `agents`, or `skills` already exists with unrelated content, stop and ask before replacing it.
- **Hard access boundaries:** For any private folder you want walled off, configure an explicit `Deny` rule on `read_file(<abs-path>)` in `/permissions` (and keep the terminal sandbox enabled) rather than relying on prompt rules.
- **Keep `<vault>/AGENTS.md` intact:** Do not overwrite it during bootstrap.

## Verification
1. Confirm `~/.gemini/AGENTS.md`, `agents`, and `skills` resolve cleanly (and `rules/obsidian.md` if configured).
2. Run `/agents` in `agy` and verify `minimalist`, `security`, `sre`, and `maintainer` appear.
3. Confirm `/permissions` and `/config` reflect your intended deny rules and sandbox mode.
4. Report every file created, linked, or skipped—plus any gaps to follow up on.

## Portability Notes (Other Tools)
- For Claude Code, `~/.claude/CLAUDE.md` can reference `~/src/agents/rules/global.md` and `<vault>/AGENTS.md`.
- Check YAML frontmatter keys (`subagent: true`, `mainAgent: false`) before linking `agents/*.md` into tools with strict schemas.
