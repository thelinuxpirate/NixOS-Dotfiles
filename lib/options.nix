{ lib, ... }:

rec {
  # create the generic 'option'
  mkOpt = type: default: description:
    lib.mkOption {
      inherit type default description;
    };
  # default.nix?
  mkDotfile = config: name:
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/dotfiles/${name}"; 

  mkBoolOpt = mkOpt lib.types.bool;
  mkStrOpt = mkOpt lib.types.str;
  mkIntOpt = mkOpt lib.types.int;

  # enable & disable helpers
  enabled = {
    enable = true;
  };

  disabled = {
    enable = false;
  };
}
