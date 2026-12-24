{
  config,
  lib,
  pkgs,
  caribbean,
  osConfig,
  ...
}:

with lib;
with caribbean;

let
  cfg   = config.apps.media.discord;
  theme = osConfig.caribbean.theme;

  dir = ../../../../../dotfiles/equibop;

  backup = builtins.fromJSON
    (builtins.readFile (dir + "/settings.json"));

  settings = backup.settings or backup;

  themeName = 
    # TODO: catpucin && nord themes
    if theme.everblush.enable then "everblush"
    else if theme.tokyonight.enable then "tokyonight"
    else if theme.dracula.enable then "dracula"
    else "default";

  css = dir + "/${themeName}.theme.css";
  hasTheme = builtins.pathExists css;

  horizontal =
    "https://raw.githubusercontent.com/DiscordStyles/HorizontalServerList/deploy/HorizontalServerList.theme.css";
 
in {
  options.apps.media.discord = {
    enable     = mkBoolOpt false "Enable Discord clients";
    equibop    = mkBoolOpt true "Enable Equibop";
    official   = mkBoolOpt false "Enable official Discord client";
    horizontal = mkBoolOpt true "Use the horizontal server list theme";
  };

  config = mkIf cfg.enable {
    programs.equibop = mkIf cfg.equibop {
      enable = true;

      equicord = {
        # load personal CSS
        extraQuickCss = optionalString hasTheme
          (builtins.readFile css);

        settings = settings // {
          useQuickCss = hasTheme;
          enabledThemes = [];

          # horizontal server list
          enableOnlineThemes = cfg.horizontal;
          themeLinks         = optional cfg.horizontal horizontal;
          enabledThemeLinks  = optional cfg.horizontal horizontal;
        };
    };
  };

    # official discord client (backup)
    home.packages = optional cfg.official pkgs.discord;
  };
}
