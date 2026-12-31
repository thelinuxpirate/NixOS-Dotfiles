# NOTE: about:config 'browser.tabs.inTitlebar' set to 0; if theres a \
# weird white border around your window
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
  cfg = config.apps.browsers.zen;
in {
  options.apps.browsers.zen = {
    enable = mkBoolOpt false "Enable Zen Browser";
    pwa = mkBoolOpt false "Enable progressive web app support";
  };

  config = mkIf cfg.enable {
    programs.zen-browser = {
      enable = true;

      nativeMessagingHosts = optional cfg.pwa pkgs.firefoxpwa;

      policies = {
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        DontCheckDefaultBrowser = true;
      };

      profiles.default = {
        id = 0;
        isDefault = true;

        settings = {
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
          "zen.view.experimental-no-window-controls" = true;
          # disables weird white border around window
          "browser.tabs.inTitlebar" = 0;
        };
      };
    };

    # zen follows system theme
    stylix.targets.zen-browser = {
      enable = true;
      enableCss = true;
      profileNames = [ "default" ];
    };

    home.sessionVariables = {
      BROWSER = "zen-beta";
    };
  };
}
