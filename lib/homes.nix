{
  inputs,
  lib,
  caribbean,
  ...
}:

{
  # profile constructor
  mkHome = {
    username,
    hostname,
  }: {
    imports = [
      (../homes + "/${username}@${hostname}")
    ];

    home = {
      inherit username;
      homeDirectory = "/home/${username}";
    };
  };
}
