# agents

Portable home for reusable AI rules, panel debate agents, and skills—single source of truth across NixOS, non-Nix workstations, and Remote Agents.

## Setup
- **NixOS / Home Manager:** add `inputs.agents.url = "github:AdrianEdelen/agents";`, import `inputs.agents.homeManagerModules.default`, and set `programs.antigravityAgents.enable = true;` (see `SETUP.md`).
- **Non-NixOS:** open a local Antigravity session and say:
  > Clone `https://github.com/AdrianEdelen/agents.git` to `~/src/agents` and follow `SETUP.md`.

## Included
- `flake.nix` — Home Manager module (`homeManagerModules.default`) + structure check.
- `rules/global.md` — cross-project behavior rules.
- `rules/obsidian.md.tmpl` — parameterized `model_decision` pointer template (`{{VAULT_PATH}}`).
- `agents/` — `minimalist`, `security`, `sre`, `maintainer`.
- `skills/` — `sync-notes`, `panel-review`, `review-note`, `review-dump`.
- `SETUP.md` — NixOS and non-Nix bootstrap instructions.
