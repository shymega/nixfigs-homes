# SPDX-FileCopyrightText: 2023-2026 Dom 'shymega' Rodriguez <shymega@shymega.org.uk>
#
# SPDX-License-Identifier: Apache-2.0
{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) getExe getExe';
  colors = config.lib.stylix.colors.withHashtag;

  # Only shows what needs attention: where you are, unsaved Git work, the
  # active task, and anything slow or failed.
  starshipConfig = (pkgs.formats.toml {}).generate "starship-zsh.toml" {
    format = "$hostname$directory$git_branch$git_state$git_status$nix_shell\${custom.task}$line_break$jobs$character";
    right_format = "$status$cmd_duration$time";

    character = {
      success_symbol = "[❯](bold ${colors.base0C})";
      error_symbol = "[✗](bold ${colors.base08})";
    };
    cmd_duration = {
      min_time = 2000;
      format = "[took $duration]($style) ";
      style = colors.base0A;
    };
    custom.task = {
      description = "Active Taskwarrior task";
      command = "${getExe' pkgs.taskwarrior2 "task"} rc.verbose=nothing rc.gc=off rc.hooks=off rc.confirmation=off +ACTIVE _unique description </dev/null | head -n1 | cut -c1-50";
      when = true;
      shell = [(getExe pkgs.bash) "--noprofile" "--norc"];
      format = "([▶ $output]($style) )";
      style = "bold ${colors.base09}";
    };
    directory = {
      format = "[$path]($style)[$read_only]($read_only_style) ";
      read_only = " (read-only)";
      style = "bold ${colors.base0D}";
    };
    git_branch = {
      format = "[$branch]($style) ";
      style = colors.base0E;
    };
    git_status = {
      format = "([$all_status$ahead_behind]($style))";
      style = colors.base0A;
      ahead = "↑\${count} ";
      behind = "↓\${count} ";
      conflicted = "conflicts:\${count} ";
      deleted = "deleted:\${count} ";
      diverged = "↑\${ahead_count}↓\${behind_count} ";
      modified = "changed:\${count} ";
      renamed = "renamed:\${count} ";
      staged = "staged:\${count} ";
      stashed = "stashed:\${count} ";
      untracked = "new:\${count} ";
    };
    hostname.format = "[$hostname]($style) ";
    nix_shell = {
      format = "[nix]($style) ";
      style = colors.base0C;
    };
    status = {
      disabled = false;
      format = "[exit $status]($style) ";
      style = colors.base08;
    };
    time = {
      disabled = false;
      format = "[$time]($style)";
      style = colors.base04;
      time_format = "%H:%M";
    };
  };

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

      FZF_DEFAULT_OPTS = lib.concatStringsSep " " [
        "--height=40% --layout=reverse --border=rounded --info=inline"
        "--color=bg+:${colors.base01},fg:${colors.base05},fg+:${colors.base05},border:${colors.base03}"
        "--color=hl:${colors.base0A},hl+:${colors.base0A},header:${colors.base0D},info:${colors.base04}"
        "--color=marker:${colors.base0C},pointer:${colors.base0C},prompt:${colors.base0C},spinner:${colors.base0C}"
      ];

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

      ls = "eza --icons=auto";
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

        zstyle ':completion:*' menu no # fzf-tab draws the menu
        zstyle ':completion:*' auto-description 'specify: %d'
        zstyle ':completion:*' completer _expand _complete _correct _approximate
        zstyle ':completion:*' format '[%d]'
        zstyle ':completion:*' group-name '''
        zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
        zstyle ':completion:*' matcher-list ''' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' '+l:|?=** r:|?=**'
        zstyle ':completion:*' rehash true
        zstyle ':completion:*:hosts' known-hosts-files ~/.ssh/data/known_hosts
        zstyle ':completion:*:(scp|ssh|rsync):*' tag-order ' hosts:-ipaddr:ip\ address hosts:-host:host files'
        zstyle ':completion:*:(ssh|scp|rsync):*:hosts-host' ignored-patterns '*(.|:)*' loopback ip6-loopback localhost ip6-localhost broadcasthost
        zstyle ':completion:*:(ssh|scp|rsync):*:hosts-ipaddr' ignored-patterns '^(<->.<->.<->.<->|(|::)([[:xdigit:].]##:(#c,2))##(|%*))' '127.0.0.<->' '255.255.255.255' '::1' 'fe80::*'
        zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
        zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'
      '')

      # After compinit, before anything that wraps widgets.
      (lib.mkOrder 600 ''
        zstyle ':fzf-tab:*' use-fzf-default-opts yes
        zstyle ':fzf-tab:*' switch-group '<' '>'
        zstyle ':fzf-tab:complete:(cd|z|__zoxide_z):*' fzf-preview 'eza -1 --icons=always --color=always $realpath'
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      '')

      # Before Atuin's integration, which should keep Ctrl-R.
      (lib.mkOrder 900 ''
        source <(${getExe pkgs.fzf} --zsh)
        source ${pkgs.zsh-completion-sync}/share/zsh-completion-sync/zsh-completion-sync.plugin.zsh
        source ${pkgs.zsh-nix-shell}/share/zsh/plugins/zsh-nix-shell/nix-shell.plugin.zsh
      '')

      ''
        # Leave history to Atuin: Zsh only keeps the current session in memory.
        unset HISTFILE

        export STARSHIP_CONFIG=${starshipConfig}
        eval "$(${getExe pkgs.starship} init zsh)"
        eval "$(${getExe pkgs.zoxide} init zsh)"

        # Home, End and Delete are unbound by default.
        bindkey '^[[H' beginning-of-line
        bindkey '^[OH' beginning-of-line
        bindkey '^[[F' end-of-line
        bindkey '^[OF' end-of-line
        bindkey '^[[3~' delete-char

        # Name each terminal after what it's doing, and send a notification
        # when a command that ran for 30 seconds or more finishes.
        zmodload zsh/datetime
        autoload -Uz add-zsh-hook
        _attention_preexec() {
          _attention_cmd=$1 _attention_start=$EPOCHSECONDS
          _attention_prog=''${''${(z)2}[1]:t}
          print -rn -- $'\e]2;'"''${(V)1[1,60]}"$'\a'
        }
        _attention_precmd() {
          local code=$? secs
          print -rn -- $'\e]2;'"''${(V)''${(%):-%1~}}"$'\a'
          [[ -n $_attention_start ]] || return 0
          (( secs = EPOCHSECONDS - _attention_start ))
          _attention_start=
          (( secs >= 30 )) || return 0
          case $_attention_prog in
            atuin|bat|btop|claude|emacs*|fg|htop|less|man|ncmpcpp|neomutt|nvim|opencode|ssh|sudoedit|tmux|watch|zellij) return 0 ;;
          esac
          local result="Finished"
          (( code )) && result="Failed ($code)"
          ${getExe pkgs.libnotify} -a zsh -- "$result after $(( secs / 60 ))m $(( secs % 60 ))s" "''${_attention_cmd[1,80]}" &>/dev/null &!
        }
        add-zsh-hook preexec _attention_preexec
        add-zsh-hook precmd _attention_precmd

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

      # After Atuin's integration, which defines the widget.
      (lib.mkOrder 1050 ''
        bindkey '^P' atuin-up-search
      '')
    ];
  };
}
