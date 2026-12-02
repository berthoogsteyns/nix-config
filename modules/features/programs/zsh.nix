{
  flake.homeModules.zsh =
    { lib, pkgs, ... }:
    {
      programs.zsh = {
        enable = true;
        enableCompletion = true;
        autocd = true;
        autosuggestion = {
          enable = true;
          highlight = "fg=#7b8496";
        };
        syntaxHighlighting.enable = true;

        history = {
          size = 290000;
          save = 290000;
        };

        oh-my-zsh = {
          enable = true;
          plugins = [
            "git"
            "sudo"
            "kubectl"
            "colored-man-pages"
          ];
        };

        plugins = [
          {
            name = "you-should-use";
            src = pkgs.zsh-you-should-use;
            file = "share/zsh/plugins/you-should-use/you-should-use.plugin.zsh";
          }
        ];

        shellAliases = {
          ls = "lsd";
          cat = "bat";
          grep = "rg";
          cd = "z";
        };

        envExtra = ''
          # secrets live in an untracked file
          [ -f "$HOME/.secrets.zsh" ] && . "$HOME/.secrets.zsh"
        '';

        initContent = lib.mkMerge [
          (lib.mkOrder 550 "fpath+=~/.zfunc")
          ''
            zstyle ':completion:*' completer _complete _ignored _correct _approximate
            zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
            zstyle ':completion:*' menu select
            zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
            zstyle ':completion:*:*:docker:*' option-stacking yes
            zstyle ':completion:*:*:docker-*:*' option-stacking yes

            (( $+commands[docker] )) && source <(docker completion zsh 2>/dev/null)

            bindkey "\e[1;5C" forward-word         # Ctrl+right
            bindkey "\e[1;5D" backward-word        # Ctrl+left
            bindkey "\e[H"    beginning-of-line
            bindkey "\e[F"    end-of-line
            bindkey "\e[3;5~" kill-word            # Ctrl+delete
            bindkey "\e[3~"   delete-char
            bindkey '^H'      backward-kill-word   # Ctrl+backspace
            bindkey "\e[3;6~" kill-line            # Ctrl+shift+delete
          ''
          # after the aliases: agent shells (Claude Code sets CLAUDECODE) get plain POSIX-ish behaviour
          (lib.mkAfter ''
            if [[ -n $CLAUDECODE ]]; then
              setopt NO_NOMATCH SH_WORD_SPLIT
              unalias ls cat grep cd 2>/dev/null
            fi
          '')
          # zoxide must be initialised last, or `zoxide doctor` warns on every shell start
          (lib.mkOrder 2000 ''eval "$(${lib.getExe pkgs.zoxide} init zsh)"'')
        ];
      };

      home.sessionVariables = {
        EDITOR = "nvim";
        SUDO_EDITOR = "nvim";
        KUBE_EDITOR = "nvim";
        SYSTEMD_EDITOR = "nvim";
        ANSIBLE_HOST_KEY_CHECKING = "False";
        GEMINI_BASE_URL = "https://generativelanguage.googleapis.com/v1beta/openai/";
        ENABLE_LSP_TOOL = "1";
      };

      home.sessionPath = [
        "$HOME/.local/bin"
        "$HOME/.cargo/bin"
        "$HOME/go/bin"
        "$HOME/.bun/bin"
        "$HOME/.krew/bin"
        "$HOME/.opencode/bin"
      ];

      programs.starship = {
        enable = true;
        settings = lib.importTOML ./_starship.toml;
      };

      programs.atuin = {
        enable = true;
        settings = {
          enter_accept = true;
          sync.records = true;
        };
      };

      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
        config.global.load_dotenv = true;
      };

      programs.fzf = {
        enable = true;
        historyWidget.command = ""; # atuin owns Ctrl-R
      };
      programs.zoxide = {
        enable = true;
        enableZshIntegration = false; # initialised last in initContent instead
      };
    };
}
