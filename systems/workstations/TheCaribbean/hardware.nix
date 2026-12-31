{ 
  config, 
  lib, 
  pkgs, 
  modulesPath, 
  ... 
}:

{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot = {
    initrd = {
      availableKernelModules = [ 
        "xhci_pci" 
        "ahci" 
        "usb_storage" 
        "usbhid" 
        "sd_mod" 
      ];

      kernelModules = [ ];
    };
    
    kernelModules = [ "kvm-amd" ];
    extraModulePackages = [ ];
  };

  # main system
  fileSystems."/" = { 
    device = "/dev/disk/by-uuid/a9ebc074-c28e-44df-97ea-c3b67535d48a";
    fsType = "ext4";
  };

  fileSystems."/boot" = { 
    device = "/dev/disk/by-uuid/B3B7-7977";
    fsType = "vfat";
      
    options = [ 
      "fmask=0077" 
      "dmask=0077" 
    ];
  };

  # I have 3 SSDs; one is for games
  fileSystems."/home/trong/System/Drives/Gaming" = {
    device = "/dev/disk/by-uuid/5d75d482-9bb2-4fd2-b5c2-c8988a3e0511";
    fsType = "ext4";

    options = [
      "defaults"
      "noatime"
      "nofail"
    ];
  };

  swapDevices = [ ];

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
