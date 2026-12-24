{
  config,
  lib,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.shells.starship;
in {
  options.shells.starship = {
    enable = mkBoolOpt false "Enable Starship";
  };

  config = mkIf cfg.enable {
    programs.starship = {
      enable = true;
      enableZshIntegration = true;
      enableBashIntegration = false;

      settings = {
        add_newline = true;

        format = "$username$hostname$directory$git_branch$git_status$nix_shell$cmd_duration$line_break$character";

        right_format = "$time";

	# TODO: modify according to selected theme? | variables?
        username = {
          show_always = true;
          style_user = "bold #7aa2f7";
          style_root = "bold #f7768e";
          format = "[$user]($style)";
        };

        hostname = {
          ssh_only = false;
          style = "bold #bb9af7";
          format = "[@$hostname]($style) ";
        };

        directory = {
          style = "bold #7dcfff";
          truncation_length = 3;
          truncate_to_repo = false;
          read_only = " ";
        };

        git_branch = {
          symbol = " ";
          style = "bold #bb9af7";
        };

        git_status = {
          style = "bold #f7768e";
        };

        nix_shell = {
          symbol = " ";
          style = "bold #7aa2f7";
          format = "[$symbol$state]($style) ";
        };

        cmd_duration = {
          min_time = 2000;
          style = "#e0af68";
          format = "[$duration]($style) ";
        };

        character = {
          success_symbol = "[❯](bold #9ece6a)";
          error_symbol = "[✗](bold #f7768e)";
          vimcmd_symbol = "[❮](bold #bb9af7)";
        };

        time = {
          disabled = false;
          time_format = "%I:%M %p";
          style = "#565f89";
          format = "[$time]($style)";
        };
      };
    };
  };
}
