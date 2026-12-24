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
  cfg = config.caribbean.graphics;
in {
  options.caribbean.graphics = {
    enable = mkBoolOpt false "Enable hardware acceleration";
    amd    = mkBoolOpt false "Enable AMD graphics support";
  };

  config = mkIf cfg.enable {
    # OpenGL & Vulkan
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    # I use an AMD Radeon RX 580 2048SP 
    boot.initrd.kernelModules = 
      mkIf cfg.amd [ "amdgpu" ];

    services.xserver.videoDrivers =
      mkIf cfg.amd [ "amdgpu" ];

    # graphics debug/diagnostics
    environment.systemPackages = with pkgs; [
      mesa-demos
      vulkan-tools
      libva-utils
    ];
  };
}
