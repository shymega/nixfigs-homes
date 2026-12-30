# SPDX-FileCopyrightText: 2023-2026 Dom 'shymega' Rodriguez <shymega@shymega.org.uk>
#
# SPDX-License-Identifier: Apache-2.0
{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) getExe;

  # Highest priority first; `(N)` drops directories that don't exist.
  pathInit = ''
    typeset -U path
    path=(
      ~/.wasmtime/bin(N)
      ~/.dotnet/tools(N)
      ~/.fly/bin(N)
      ~/.local/share/flatpak/exports/bin(N)
      ~/.config/emacs/bin(N)
      ~/.cargo/bin(N)
      ~/go/bin(N)
      ~/.npm-packages/bin(N)
      ~/.mix(N)
      /usr/local/bin(N)
      ~/.local/bin(N)
      ~/.bin(N)
      $path
    )
  '';
in {
  programs.zsh = {
    enable = false;
    dotDir = config.home.homeDirectory;
    defaultKeymap = "emacs";
    autocd = true;

    sessionVariables = {
      EDITOR = "nvim";
      GIT_EDITOR = "nvim";
      SUDO_EDITOR = "nvim";
      VISUAL = "nvim";

      CARGO_HOME = "$HOME/.cargo";
      GOBIN = "$HOME/go/bin";
      GOPATH = "$HOME/go";
      MATES_DIR = "$HOME/.contacts/personal/contacts/";
      NPM_PACKAGES = "$HOME/.npm-packages";
      WASMTIME_HOME = "$HOME/.wasmtime";

      QT_WAYLAND_FORCE_DPI = "physical";
      WLR_NO_HARDWARE_CURSORS = 1;

      XDG_CACHE_HOME = "$HOME/.cache";
      XDG_CONFIG_HOME = "$HOME/.config";
      XDG_DATA_HOME = "$HOME/.local/share";
      XDG_DESKTOP_DIR = "$HOME/Documents/.desktop/\${HOST%%.*}";
      XDG_DOCUMENTS_DIR = "$HOME/Documents";
      XDG_DOWNLOAD_DIR = "$HOME/Documents/Downloads/\${HOST%%.*}";
      XDG_MUSIC_DIR = "$HOME/Multimedia/Music/";
      XDG_PICTURES_DIR = "$HOME/Multimedia/Pictures";
      XDG_TEMPLATES_DIR = "$HOME/.Templates";
      XDG_VIDEOS_DIR = "$HOME/Multimedia/Videos";
    };

    envExtra = ''
      ${pathInit}
      if RUST_SRC_PATH="$(rustc --print sysroot 2>/dev/null)"; then
        export RUST_SRC_PATH="$RUST_SRC_PATH/lib/rustlib/src/rust/src"
      else
        unset RUST_SRC_PATH
      fi
    '';
    # /etc/zprofile can reset $PATH in login shells, so apply it again.
    profileExtra = pathInit;

    history = {
      path = "${config.home.homeDirectory}/.zsh_history";
      size = 90000;
      expireDuplicatesFirst = true;
      extended = true;
      findNoDups = true;
      ignoreAllDups = true;
      saveNoDups = true;
    };
    setOptions = [
      "AUTO_PUSHD"
      "HIST_REDUCE_BLANKS"
      "HIST_VERIFY"
      "INTERACTIVE_COMMENTS"
      "PUSHD_IGNORE_DUPS"
    ];

    syntaxHighlighting.enable = true;
    # Bound after Atuin's integration, so these win the arrow keys.
    historySubstringSearch = {
      enable = true;
      searchUpKey = ["^[[A" "^[OA" "^P"];
      searchDownKey = ["^[[B" "^[OB" "^N"];
    };

    shellAliases = {
      adbi = "adb shell input text";
      cat = "bat";
      cd = "z";
      cls = "clear";
      git = "hub";
      lvi = "vi";
      lvim = "vim";
      md = "mkdir -pv";
      ncmpcpp = "ncmpcpp -q";
      nvi = "vi";
      s = "ssh";
      se = "sudoedit";
      t = "task";
      vi = "vim";
      vim = "nvim";

      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      sc = "sudo systemctl --no-pager";
      scd = "sc daemon-reload";
      scu = "systemctl --user --no-pager";
      scud = "scu daemon-reload";

      g = "git";
      ga = "git add";
      gaa = "git add .";
      gc = "git commit";
      gca = "git commit --amend";
      gcm = "git commit -m";
      gco = "git checkout";
      gd = "git diff";
      glo = "git log --oneline";
      gplo = "git pull origin";
      gplu = "git pull upstream";
      gpo = "git push origin";
      gpod = "gpo develop";
      gpoma = "gpo master";
      gpomi = "gpo main";
      gs = "git status";
      gst = "gs";

      ta = "tmux attach -t";
      tl = "tmux list-sessions";

      ls = "eza";
      l = "ls -l --all --group-directories-first --git";
      ll = "ls -l --all --all --group-directories-first --git";
      lt = "ls -T --git-ignore --level=2 --group-directories-first";
      lT = "ls -T --git-ignore --level=4 --group-directories-first";
      llt = "ls -lT --git-ignore --level=2 --group-directories-first";
    };

    initContent = lib.mkMerge [
      # Before compinit.
      (lib.mkOrder 550 ''
        fpath+=(~/.zfunc(N))

        zstyle ':completion:*' menu select
        zstyle ':completion:*' auto-description 'specify: %d'
        zstyle ':completion:*' completer _expand _complete _correct _approximate
        zstyle ':completion:*' format 'Completing %d..'
        zstyle ':completion:*' group-name '''
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        zstyle ':completion:*' matcher-list ''' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' '+l:|?=** r:|?=**'
        zstyle ':completion:*' rehash true
        zstyle ':completion:*' select-prompt '%SScrolling active: current selection at %p%s'
        zstyle ':completion:*:hosts' known-hosts-files ~/.ssh/data/known_hosts
        zstyle ':completion:*:(scp|ssh|rsync):*' tag-order ' hosts:-ipaddr:ip\ address hosts:-host:host files'
        zstyle ':completion:*:(ssh|scp|rsync):*:hosts-host' ignored-patterns '*(.|:)*' loopback ip6-loopback localhost ip6-localhost broadcasthost
        zstyle ':completion:*:(ssh|scp|rsync):*:hosts-ipaddr' ignored-patterns '^(<->.<->.<->.<->|(|::)([[:xdigit:].]##:(#c,2))##(|%*))' '127.0.0.<->' '255.255.255.255' '::1' 'fe80::*'
        zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
        zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'
      '')

      # Before Atuin's integration, which should keep Ctrl-R.
      (lib.mkOrder 900 ''
        source <(${getExe pkgs.fzf} --zsh)
        source ${pkgs.zsh-completion-sync}/share/zsh-completion-sync/zsh-completion-sync.plugin.zsh
        source ${pkgs.zsh-nix-shell}/share/zsh/plugins/zsh-nix-shell/nix-shell.plugin.zsh
      '')

      ''
        eval "$(${getExe pkgs.starship} init zsh)"
        eval "$(${getExe pkgs.zoxide} init zsh)"

        # Home, End and Delete are unbound by default.
        bindkey '^[[H' beginning-of-line
        bindkey '^[OH' beginning-of-line
        bindkey '^[[F' end-of-line
        bindkey '^[OF' end-of-line
        bindkey '^[[3~' delete-char

        ts() {
          tmux new-session -n "$1" -s "$1" ''${2:+"$2"}
        }

        tsd() {
          tmux new-session -n "$1" -s "$1" -d ''${2:+"$2"}
        }

        # gh is deliberately excluded from the 1Password shell plugins because
        # op's biometric unlock only caches per long-lived interactive shell.
        # Non-interactive callers get a fresh shell per command and would be
        # prompted every time, so route them to the standalone gh.
        gh() {
          if [[ -o interactive ]]; then
            op plugin run -- gh "$@"
          else
            command gh "$@"
          fi
        }
      ''
    ];
  };
}
