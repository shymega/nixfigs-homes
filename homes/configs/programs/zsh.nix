# SPDX-FileCopyrightText: 2023-2026 Dom 'shymega' Rodriguez <shymega@shymega.org.uk>
#
# SPDX-License-Identifier: Apache-2.0
{
  config,
  lib,
  pkgs,
  ...
}: let
  colors = config.lib.stylix.colors.withHashtag;
in {
  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    defaultKeymap = "emacs";
    autocd = true;

    # Atuin is the only persistent history; see `unset HISTFILE` below.
    history.share = false;
    setOptions = [
      "AUTO_PUSHD"
      "HIST_VERIFY"
      "INTERACTIVE_COMMENTS"
      "NO_BEEP"
      "PUSHD_IGNORE_DUPS"
    ];

    syntaxHighlighting.enable = true;
    # Atuin adds itself as the first source of suggestions.
    autosuggestion = {
      enable = true;
      highlight = "fg=${colors.base04}";
    };

    initContent = lib.mkMerge [
      # Coding agents source this file from non-interactive shells. Without
      # this they'd get `cat`, `cd` and `ls` aliased to something else.
      (lib.mkOrder 100 ''
        [[ -o interactive ]] || return 0
      '')

      # Before compinit.
      (lib.mkOrder 550 ''
        fpath+=(~/.zfunc(N))

        zstyle ':completion:*' menu no # fzf-tab draws the menu
        zstyle ':completion:*' auto-description 'specify: %d'
        zstyle ':completion:*' completer _expand _complete _correct _approximate
        zstyle ':completion:*' format '[%d]'
        zstyle ':completion:*' group-name '''
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        zstyle ':completion:*' matcher-list ''' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' '+l:|?=** r:|?=**'
        zstyle ':completion:*' rehash true
        zstyle ':completion:*:hosts' known-hosts-files ~/.ssh/data/known_hosts
        zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
        zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'
      '')

      # After compinit, before anything that wraps widgets.
      (lib.mkOrder 600 ''
        zstyle ':fzf-tab:*' use-fzf-default-opts yes
        zstyle ':fzf-tab:*' switch-group '<' '>'
        zstyle ':fzf-tab:complete:(cd|z|__zoxide_z):*' fzf-preview 'eza -1 --icons=always --color=always $realpath'
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh

        # Zsh's own version only reads the SSH config if nothing in /etc/hosts
        # matches, and offers each HostName next to its Host.
        _ssh_hosts() {
          local expl
          local -a config_hosts=(''${(f)"$(awk 'tolower($1) == "host" { for (i = 2; i <= NF; i++) if ($i !~ /[*?!]/) print $i }' ~/.ssh/config 2>/dev/null)"})
          _wanted hosts expl 'SSH host' compadd -M 'm:{a-zA-Z}={A-Za-z} r:|=*' "$@" -a config_hosts
        }
      '')

      (lib.mkOrder 900 ''
        source ${pkgs.zsh-completion-sync}/share/zsh-completion-sync/zsh-completion-sync.plugin.zsh
        source ${pkgs.zsh-nix-shell}/share/zsh/plugins/zsh-nix-shell/nix-shell.plugin.zsh
      '')

      ''
        # Leave history to Atuin: Zsh only keeps the current session in memory.
        unset HISTFILE

        # Home, End and Delete are unbound by default.
        bindkey '^[[H' beginning-of-line
        bindkey '^[OH' beginning-of-line
        bindkey '^[[F' end-of-line
        bindkey '^[OF' end-of-line
        bindkey '^[[3~' delete-char

        # Name each terminal after what it's doing.
        autoload -Uz add-zsh-hook
        _title_preexec() {
          print -rn -- $'\e]2;'"''${(V)1[1,60]}"$'\a'
        }
        _title_precmd() {
          print -rn -- $'\e]2;'"''${(V)''${(%):-%1~}}"$'\a'
        }
        add-zsh-hook preexec _title_preexec
        add-zsh-hook precmd _title_precmd
      ''

      # After Atuin's integration, which defines the widget.
      (lib.mkOrder 1050 ''
        bindkey '^P' atuin-up-search

        # Up always opens Atuin. Its own widget leaves multi-line prompts to
        # Zsh; Ctrl-P still does that, to move between lines.
        _atuin_up_always() {
          _atuin_search --shell-up-key-binding
        }
        zle -N atuin-up-always _atuin_up_always
        bindkey '^[[A' atuin-up-always
        bindkey '^[OA' atuin-up-always
      '')
    ];
  };
}
