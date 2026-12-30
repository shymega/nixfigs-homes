# SPDX-FileCopyrightText: 2023-2026 Dom 'shymega' Rodriguez <shymega@shymega.org.uk>
#
# SPDX-License-Identifier: Apache-2.0
#
# Completes commands that don't come with completions of their own.
#
# Carapace's own shell integration replaces every completion it knows, some
# with worse ones: its `task` is go-task, not Taskwarrior. Here it's only used
# when the shell finds nothing else, and isn't loaded until then.
{
  config,
  lib,
  pkgs,
  ...
}: let
  completions =
    pkgs.runCommand "carapace-fallback-completions" {
      nativeBuildInputs = [config.programs.carapace.finalPackage config.programs.fish.package pkgs.writableTmpDirAsHomeHook];
    } ''
      mkdir -p $out/fish $out/zsh

      # Without the helpers and the $PATH entry, which are for custom specs.
      snippet() {
        carapace _carapace "$1" | sed -E '
          /^(export PATH=|fish_add_path |(function )?(get|set|unset)-env )/d
          s|xargs carapace |xargs ${lib.getExe config.programs.carapace.finalPackage} |'
      }

      snippet zsh > zsh
      {
        sed -n 's/^compdef _carapace_completer /#compdef /p' zsh
        sed '/^compdef /d' zsh
        echo '_carapace_completer "$@"'
      } > $out/zsh/_carapace

      snippet bash | sed -E 's/^complete .*-F _carapace_completer (.*)$/_carapace_commands=" \1 "/' > $out/bash

      snippet fish > fish
      sed '/^complete /d' fish > $out/carapace.fish
      # Fish has these built in, and looks there last.
      fish --no-config -c 'status list-files completions' | sed 's|.*/||; s|\.fish$||' | sort > builtin
      sed -n 's/^complete -c \([^ ]*\) .*/\1/p' fish | sort | comm -23 - builtin | while read -r cmd; do
        {
          echo "source $out/carapace.fish"
          grep -F "complete -c $cmd " fish
        } > "$out/fish/$cmd.fish"
      done

      # Fail if Carapace changes the format of its snippets.
      grep -q '^#compdef .* claude ' $out/zsh/_carapace
      grep -q '^_carapace_commands=" .* claude ' $out/bash
      test -n "$(ls $out/fish)"
      grep -q 'xargs /nix/store' $out/zsh/_carapace
      grep -q 'xargs /nix/store' $out/bash
      grep -q 'xargs /nix/store' $out/carapace.fish
    '';
in {
  programs = {
    carapace = {
      enable = true;
      enableBashIntegration = false;
      enableFishIntegration = false;
      enableZshIntegration = false;
      # Ignore case.
      environment.CARAPACE_MATCH = true;
    };

    # Before compinit, which keeps the first completion it finds.
    zsh.initContent = lib.mkOrder 560 ''
      fpath+=(${completions}/zsh)
    '';

    # Goes before the completions generated from man pages, which only know
    # options.
    fish.interactiveShellInit = lib.mkAfter ''
      if set -l i (contains -i -- ${config.xdg.dataHome}/fish/home-manager/generated_completions $fish_complete_path)
        set fish_complete_path $fish_complete_path[1..(math $i - 1)] ${completions}/fish $fish_complete_path[$i..]
      else
        set -a fish_complete_path ${completions}/fish
      end
    '';

    # After bash-completion, whose loader this wraps.
    bash.initExtra = lib.mkOrder 1400 ''
      _carapace_fallback() {
        _comp_load -- "$1" && return 124
        [[ -v _carapace_commands ]] || source ${completions}/bash
        if [[ $_carapace_commands == *" ''${1##*/} "* ]]; then
          complete -o noquote -F _carapace_completer -- "$1" && return 124
        fi
        _comp_complete_load "$@"
      }
      complete -D -F _carapace_fallback
    '';

    readline = {
      enable = true;
      variables = {
        colored-completion-prefix = true;
        completion-ignore-case = true;
        show-all-if-ambiguous = true;
      };
    };
  };
}
