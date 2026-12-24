{ lib }:

let
  directories = lib.filterAttrs
    (name: type:
      type == "directory"
      && builtins.pathExists (./. + "/${name}/flake.nix"))
    (builtins.readDir ./.);

  mkTemplate = name: _: {
    path = ./. + "/${name}";
    description = "${name} development environment";
  };
in
  lib.mapAttrs mkTemplate directories
