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
  # fix screenshare audio capture
  equibop = pkgs.symlinkJoin {
    name = "equibop-wrapped";
    paths = [ pkgs.equibop ];

    nativeBuildInputs = [ pkgs.makeWrapper ];

    postBuild = ''
      wrapProgram "$out/bin/equibop" \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
          pkgs.pipewire
          pkgs.libpulseaudio
        ]}
    '';
  };

  appimage = osConfig.programs.appimage.package;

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
    root       = mkBoolOpt false "Enable alternative Discord client: Root";
    official   = mkBoolOpt false "Enable official Discord client";
    horizontal = mkBoolOpt true "Use the horizontal server list theme";
    hyperbeam  = mkBoolOpt false "Enable Hyperbeam Watch Party";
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

    # root messaging client | make sure to download AppImage \
    # TODO: fetch AppImage in Nix
    xdg.desktopEntries.rootapp = mkIf cfg.root {
      name = "Root";
      genericName = "Alternative Discord Messaging Client";

      exec = "${pkgs.writeShellScript "rootapp" ''
        app="$HOME/System/Applications/Root/Root.AppImage"

        if [ -f "$app" ]; then
          exec ${appimage}/bin/appimage-run "$app"
        else
          exec ${pkgs.xdg-utils}/bin/xdg-open https://web.rootapp.com
        fi
      ''}";

      icon = "internet-chat";
      terminal = false;
      categories = [ 
        "Network" 
        "InstantMessaging" 
      ];
    };

    # Hyperbeam | Watch Party
    xdg.desktopEntries.hyperbeam = mkIf cfg.hyperbeam {
      name = "Hyperbeam";
      genericName = "Watch Party";
      comment = "Browse and watch together";

      exec = "${pkgs.writeShellScript "hyperbeam" ''
        app="$HOME/System/Applications/Hyperbeam/Hyperbeam.AppImage"

        if [ -f "$app" ]; then
          exec ${appimage}/bin/appimage-run "$app"
        else
          exec ${pkgs.xdg-utils}/bin/xdg-open https://watch.hyperbeam.com/
        fi
      ''}";

      icon = "video-x-generic";
      terminal = false;

      categories = [
        "Network"
        "AudioVideo"
        "Video"
      ];
    };

    # official discord client (backup)
    home.packages = optional cfg.official pkgs.discord;
  };
}
