# SPDX-FileCopyrightText: 2023-2026 Dom 'shymega' Rodriguez <shymega@shymega.org.uk>
#
# SPDX-License-Identifier: Apache-2.0
#
# What Bash, Fish and Zsh have in common: environment, aliases, functions,
# prompt and navigation.
{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) getExe;
  colors = config.lib.stylix.colors.withHashtag;

  # Sends a notification when a command that ran for 30 seconds or more ends.
  # Fish uses its `done` plugin instead.
  notifyDone = pkgs.writeShellScript "notify-done" ''
    code=$1 secs=$2 cmd=$3
    (( secs >= 30 )) || exit 0
    prog=''${cmd%% *}
    case ''${prog##*/} in
      agy|atuin|bat|btop|cat|claude|emacs*|fg|htop|less|lvi|lvim|man|ncmpcpp|neomutt|nvi|nvim|opencode|pi|s|se|ssh|sshs|sudoedit|ta|tmux|ts|vi|vim|watch|zellij) exit 0 ;;
    esac
    result=Finished
    (( code )) && result="Failed ($code)"
    ${getExe pkgs.libnotify} -a "Shell" -- "$result after $(( secs / 60 ))m $(( secs % 60 ))s" "''${cmd:0:80}" &>/dev/null &
  '';

  # Picks a host from the SSH config, then leaves once the session ends.
  sshPicker = "${getExe pkgs.sshs} --config ~/.ssh/config --sort-fancy --exit";

  posixFunctions = ''
    # `s` alone opens the host picker; with arguments it's plain `ssh`.
    s() {
      if [ $# -eq 0 ]; then
        ${sshPicker}
      else
        ssh "$@"
      fi
    }

    ts() {
      tmux new-session -n "$1" -s "$1" ''${2:+"$2"}
    }

    tsd() {
      tmux new-session -n "$1" -s "$1" -d ''${2:+"$2"}
    }

    # Kept out of the 1Password shell plugins, which would also wrap it in
    # shells that can't answer the unlock prompt.
    gh() {
      op plugin run -- gh "$@"
    }
  '';

  # Restarts the shell inside Atuin's proxy. `atuin init` does this too, but
  # only after everything before it has run, which then runs again.
  ptyProxy = shell: ''
    eval "$(${getExe config.programs.atuin.package} pty-proxy init ${shell})"
  '';

  # Only for interactive shells, as running `rustc` slows down every script.
  posixRust = ''
    if [[ -z $RUST_SRC_PATH ]] && _sysroot=$(rustc --print sysroot 2>/dev/null); then
      export RUST_SRC_PATH=$_sysroot/lib/rustlib/src/rust/src
    fi
    unset _sysroot
  '';

  # Bash gets these hook arrays from bash-preexec, which Atuin loads first.
  posixNotify = ''
    _notify_preexec() {
      _notify_cmd=$1 _notify_start=$SECONDS
    }
    _notify_precmd() {
      local code=$?
      [[ -n $_notify_start ]] || return 0
      ${notifyDone} "$code" "$(( SECONDS - _notify_start ))" "$_notify_cmd"
      _notify_start=
    }
    preexec_functions+=(_notify_preexec)
    precmd_functions+=(_notify_precmd)
  '';
in {
  home = {
    # Highest priority first.
    sessionPath = [
      "$HOME/.wasmtime/bin"
      "$HOME/.dotnet/tools"
      "$HOME/.fly/bin"
      "$HOME/.local/share/flatpak/exports/bin"
      "$HOME/.config/emacs/bin"
      "$HOME/.cargo/bin"
      "$HOME/go/bin"
      "$HOME/.npm-packages/bin"
      "$HOME/.mix"
      "/usr/local/bin"
      "$HOME/.local/bin"
      "$HOME/.bin"
    ];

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

      XDG_DESKTOP_DIR = "$HOME/Documents/.desktop/$(hostname -s)";
      XDG_DOCUMENTS_DIR = "$HOME/Documents";
      XDG_DOWNLOAD_DIR = "$HOME/Documents/Downloads/$(hostname -s)";
      XDG_MUSIC_DIR = "$HOME/Multimedia/Music/";
      XDG_PICTURES_DIR = "$HOME/Multimedia/Pictures";
      XDG_TEMPLATES_DIR = "$HOME/.Templates";
      XDG_VIDEOS_DIR = "$HOME/Multimedia/Videos";
    };

    shellAliases = {
      adbi = "adb shell input text";
      cat = "bat";
      cls = "clear";
      git = "hub";
      lvi = "vi";
      lvim = "vim";
      md = "mkdir -pv";
      ncmpcpp = "ncmpcpp -q";
      nvi = "vi";
      se = "sudoedit";
      t = "task";
      vi = "vim";
      vim = "nvim";
      z = "cd";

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
  };

  programs = {
    # Only shows what needs attention: where you are, unsaved Git work,
    # and anything slow or failed.
    starship = {
      enable = true;
      settings = {
        format = "$hostname$directory$git_branch$git_state$git_status$nix_shell$line_break$jobs$character";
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
    };

    # Replaces `cd`, rather than aliasing it, so `cd` can't call itself.
    zoxide = {
      enable = true;
      options = ["--cmd" "cd"];
    };

    fzf = {
      enable = true;
      defaultOptions = [
        "--height=40%"
        "--layout=reverse"
        "--border=rounded"
        "--info=inline"
      ];
      # Stylix dims every unselected line.
      colors.fg = lib.mkForce colors.base05;
      # Only the binary and its theme; no key bindings or `**` completion.
      enableBashIntegration = false;
      enableFishIntegration = false;
      enableZshIntegration = false;
    };

    zsh.initContent = lib.mkMerge [
      (lib.mkOrder 110 (ptyProxy "zsh"))
      posixFunctions
      posixRust
      "compdef s=ssh"
      (lib.mkOrder 1500 posixNotify)
    ];

    # Bash only reads the session variables in login shells by default.
    bash.bashrcExtra = ''
      . "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh"
    '';

    bash.initExtra = lib.mkMerge [
      (lib.mkOrder 110 (ptyProxy "bash"))
      posixFunctions
      posixRust
      ''
        # Leave history to Atuin: Bash only keeps the current session in memory.
        unset HISTFILE
      ''
      (lib.mkOrder 1500 posixNotify)
    ];

    fish = {
      interactiveShellInit = ''
        set -g __done_min_cmd_duration 30000
        # Leave history to Atuin: Fish only keeps the current session in memory.
        set -g fish_history ""
        # Only for interactive shells, as running `rustc` slows down every script.
        if not set -q RUST_SRC_PATH; and set -l sysroot (rustc --print sysroot 2>/dev/null)
          set -gx RUST_SRC_PATH $sysroot/lib/rustlib/src/rust/src
        end
      '';
      functions = {
        gh = {
          wraps = "gh";
          # Fish autoloads this in scripts too, unlike Bash and Zsh.
          body = ''
            if status is-interactive
              op plugin run -- gh $argv
            else
              command gh $argv
            end
          '';
        };
        s = {
          wraps = "ssh";
          body = ''
            if test (count $argv) -eq 0
              ${sshPicker}
            else
              ssh $argv
            end
          '';
        };
        ts = "tmux new-session -n $argv[1] -s $argv[1] $argv[2..]";
        tsd = "tmux new-session -n $argv[1] -s $argv[1] -d $argv[2..]";
      };
    };
  };

  stylix.targets.fzf.enable = true;
}
