{
  # AI agent configs are Linked Dotfiles: the agents rewrite these files themselves (see docs/adr/0003)
  flake.homeModules.agents =
    {
      lib,
      config,
      dotfiles,
      ...
    }:
    let
      link = path: { source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}"; };
    in
    {
      home.file = lib.mapAttrs (_: link) {
        ".claude/settings.json" = "claude/settings.json";
        ".claude/CLAUDE.md" = "claude/CLAUDE.md";
        ".claude/keybindings.json" = "claude/keybindings.json";
        ".claude/ponytail-statusline.sh" = "claude/ponytail-statusline.sh";
        ".claude/skills" = "agents/skills";

        ".agents/skills" = "agents/skills";
        "skills-lock.json" = "agents/skills-lock.json";

        ".pi/agent/settings.json" = "pi/settings.json";
        ".pi/agent/skills" = "pi/skills";
        ".pi/agent/extensions/subagent/config.json" = "pi/extensions/subagent/config.json";

        ".codex/config.toml" = "codex/config.toml";
        ".codex/config.json" = "codex/config.json";
        ".codex/hooks.json" = "codex/hooks.json";
        ".codex/instructions.md" = "codex/instructions.md";
      };

      xdg.configFile."opencode" = link "opencode";
    };
}
