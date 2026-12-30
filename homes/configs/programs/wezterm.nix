{config, ...}: let
  # The stock integration also loads, slowly, in every other terminal.
  integration = ''
    if [[ $TERM_PROGRAM == WezTerm ]]; then
      source "${config.programs.wezterm.package}/etc/profile.d/wezterm.sh"
    fi
  '';
in {
  programs.bash.initExtra = integration;
  programs.zsh.initContent = integration;

  programs.wezterm = {
    enable = true;
    enableBashIntegration = false;
    enableZshIntegration = false;
    settings = {
      set_environment_variables = {
        TERM = "xterm-256color";
      };
    };
  };
}
