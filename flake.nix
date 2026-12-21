{
  description = "Portable AI behavior rules, panel subagents, and skills";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      homeManagerModules.default =
        { config, lib, ... }:
        let
          cfg = config.programs.antigravityAgents;
        in
        {
          options.programs.antigravityAgents = {
            enable = lib.mkEnableOption "Antigravity global rules, agents, and skills";

            vaultPath = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              example = "~/Obsidian/MainVault";
              description = "Path to the Obsidian vault (use ~/ for paths under HOME). Null skips generating obsidian.md.";
            };
          };

          config = lib.mkIf cfg.enable {
            home.file = lib.mkMerge [
              {
                ".gemini/AGENTS.md".source = "${self}/rules/global.md";
                ".gemini/config/agents".source = "${self}/agents";
                ".gemini/config/skills".source = "${self}/skills";
              }
              (lib.mkIf (cfg.vaultPath != null) {
                ".gemini/config/rules/obsidian.md".text =
                  builtins.replaceStrings [ "{{VAULT_PATH}}" ] [ cfg.vaultPath ] (
                    builtins.readFile "${self}/rules/obsidian.md.tmpl"
                  );
              })
            ];
          };
        };

      checks = forAllSystems (pkgs: {
        structure = pkgs.runCommand "agents-structure-check" { } ''
          test -f "${self}/rules/global.md"
          test -f "${self}/rules/obsidian.md.tmpl"
          grep -q '{{VAULT_PATH}}' "${self}/rules/obsidian.md.tmpl"
          test -d "${self}/agents"
          test -d "${self}/skills"
          touch "$out"
        '';
      });
    };
}
