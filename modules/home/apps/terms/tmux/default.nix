{
  config,
  lib,
  pkgs,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.apps.terms.tmux;
in {
  options.apps.terms.tmux = {
    enable = mkBoolOpt false "Enable Tmux multiplexer";
  };

  config = mkIf cfg.enable {
    programs.tmux = {
      enable = true;

      # General
      mouse = true;
      secureSocket = true;
      clock24 = true;

      # Keybindings
      prefix = "C-x";
      keyMode = "vi";

      # Behaviour
      historyLimit = 10000;
      escapeTime = 10;
      resizeAmount = 2;

      # Terminal
      terminal = "tmux-256color";

      extraConfig = ''
        # True color support
        set -as terminal-features ",alacritty:RGB"

        # Start numbering at 1
        set -g base-index 1
        setw -g pane-base-index 1
        set -g renumber-windows on

        # Split panes in current directory
        bind | split-window -h -c "#{pane_current_path}"
        bind - split-window -v -c "#{pane_current_path}"

        # Vim-style navigation
        bind h select-pane -L
        bind j select-pane -D
        bind k select-pane -U
        bind l select-pane -R
      '';
    };
  };
}
