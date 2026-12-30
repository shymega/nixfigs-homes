# SPDX-FileCopyrightText: 2023-2026 Dom 'shymega' Rodriguez <shymega@shymega.org.uk>
#
# SPDX-License-Identifier: Apache-2.0
#
# Records the commands coding agents run in Atuin, next to the ones typed by
# hand. Search them with `atuin search --author '$all-agent'`.
{
  config,
  lib,
  pkgs,
  ...
}: let
  atuin = config.programs.atuin.package;

  # Atuin writes these itself, so generate them to match its version.
  hooks =
    pkgs.runCommand "atuin-agent-hooks" {
      nativeBuildInputs = [atuin config.programs.opencode.package pkgs.writableTmpDirAsHomeHook];
    } ''
      mkdir -p $out $HOME/.config/opencode $HOME/.gemini $HOME/.pi/agent
      atuin setup --only --agent-history --agents opencode,antigravity,pi </dev/null
      cp $HOME/.config/opencode/plugins/atuin.ts $out/opencode.ts
      cp $HOME/.gemini/config/hooks.json $out/antigravity.json
      cp $HOME/.pi/agent/extensions/atuin.ts $out/pi.ts
    '';

  # Claude Code's settings.json is managed by Home Manager, so its hooks have
  # to be written out here.
  claudeHook = {
    hooks = [
      {
        type = "command";
        command = "${lib.getExe atuin} hook claude-code";
      }
    ];
  };
  onTools = tools: [(claudeHook // {matcher = "^(${tools})$";})];
in {
  programs.claude-code.settings.hooks = {
    PreToolUse = onTools "Bash|PowerShell|Edit|Write|MultiEdit|NotebookEdit";
    PostToolUse = onTools "Bash|PowerShell|Edit|Write|MultiEdit|NotebookEdit";
    PostToolUseFailure = onTools "Bash|PowerShell";
    SessionStart = [claudeHook];
    UserPromptSubmit = [claudeHook];
    Stop = [claudeHook];
  };

  xdg.configFile."opencode/plugins/atuin.ts".source = "${hooks}/opencode.ts";
  home.file = {
    ".gemini/config/hooks.json".source = "${hooks}/antigravity.json";
    ".pi/agent/extensions/atuin.ts".source = "${hooks}/pi.ts";
  };
}
