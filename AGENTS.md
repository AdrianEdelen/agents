# Alignment & Agents Repo

This repo is the single source of truth for reusable AI behavior rules, custom subagents, and skills across all projects and machines (cloned globally at `~/src/agents` locally, or attached directly in Remote Agents).

## Purpose of This Project (`Alignment`)
- Brainstorm and refine new agents, skills, and workflows.
- Work through alignment and behavior corrections (voice, tone, verbosity, decision style) back and forth until a rule is sharp.
- Keep everything terse, portable, and tool-agnostic where possible.

## Where Changes Go
- **`rules/global.md`** — cross-project behavior, voice, constraints, and working style (pulled in by `~/.gemini/AGENTS.md`).
- **`agents/<name>.md`** — reusable, domain-agnostic subagent definitions.
- **`skills/<name>/SKILL.md`** — reusable multi-step workflows.
- **`SETUP.md`** — plain-English bootstrap instructions for wiring a new machine.
- **Not here:** Obsidian-only note formatting conventions belong in `<vault>/AGENTS.md`. Repo-specific build/test commands belong in each project's `<repo>/AGENTS.md`.

## Working Conventions
- **Branching:** Small tweaks made inside `Alignment` can go directly to `main` (show a concise diff first). Use a branch and PR for larger refactors or changes coming from other projects.
- **Shared blast radius:** Changes to `main` affect every project once pulled (`git -C ~/src/agents pull` locally, `nix flake update agents` on NixOS, or fresh clone in Remote Agents).
- **Stay terse:** Every line added here competes for context across every project.
