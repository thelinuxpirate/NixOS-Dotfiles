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
  cfg = config.apps.media.obs;
in {
  options.apps.media.obs = {
    enable = mkBoolOpt false "Enable OBS-Studio";
  };

  config = mkIf cfg.enable {
    programs.obs-studio = {
      enable = true;

      plugins = with pkgs.obs-studio-plugins; [
        obs-pipewire-audio-capture
	obs-vaapi

	# TODO: read if wayland session probably?
	# wlrobs
      ];
    };

    home.packages = with pkgs; [
      # utils
      ffmpeg
      mediainfo
      qpwgraph
    ];
  };
}
