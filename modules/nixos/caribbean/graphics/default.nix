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
    lact   = mkBoolOpt false "Enable LACT GPU management";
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

    services = {
      xserver.videoDrivers =
        mkIf cfg.amd [ "amdgpu" ];

      lact.enable = cfg.lact;
    };

    # graphics debug/diagnostics
    environment.systemPackages = with pkgs; [
      mesa-demos
      vulkan-tools
      libva-utils
    ];
  };
}
