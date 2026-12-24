{ lib, ... }:

{
  # reads any default.nix files from a directory (ease of automation) 
  importModules = directory:
    builtins.filter
      (path: builtins.baseNameOf path == "default.nix")
      (lib.filesystem.listFilesRecursive directory);
}
