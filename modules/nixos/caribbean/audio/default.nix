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
  cfg = config.caribbean.audio;
in {
  options.caribbean.audio = {
    enable = mkBoolOpt false "Enable Caribbean audio configuration";
    bluetooth = mkBoolOpt true "Enable Bluetooth support";
  };

  config = mkIf cfg.enable {
    # realtime scheduling
    security.rtkit = enabled;

    services = {
      pulseaudio = disabled;

      pipewire = {
        enable = true;

        wireplumber = enabled;

        alsa = {
          enable = true;
          support32Bit = true;
        };

        pulse = enabled;
      };
    };

    # bluetooth
    hardware.bluetooth = mkIf cfg.bluetooth {
      enable = true;
      powerOnBoot = true;
    };

    # audio utils
    environment.systemPackages = with pkgs; [
      pamixer
      pwvucontrol
      playerctl
    ];
  };
}
