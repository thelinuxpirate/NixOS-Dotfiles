{
  config,
  lib,
  pkgs,
  inputs,
  caribbean,
  ...
}:

with lib;
with caribbean;

let
  cfg = config.apps.media.spotify;

  spicePkgs =
    inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in {
  options.apps.media.spotify = {
    enable = mkBoolOpt false "Enable Spotify with Spicetify";
    extensions = mkBoolOpt true "Enable personal Spotify extensions";
    customApps = mkBoolOpt true "Enable personal Spotify applications";
  };

  config = mkIf cfg.enable {
    programs.spicetify = {
      enable = true;

      # Theme managed by Stylix

      enabledCustomApps = optionals cfg.customApps
        (with spicePkgs.apps; [
          localFiles
          lyricsPlus
        ]);

      enabledExtensions = optionals cfg.extensions
        (with spicePkgs.extensions; [
          shuffle
          webnowplaying
          groupSession
          playlistIcons
          fullAlbumDate
          fullAppDisplayMod
          goToSong
          songStats
          showQueueDuration
          copyToClipboard
          lastfm
        ]);
    };

    stylix.targets.spicetify.enable = true;
  };
}
