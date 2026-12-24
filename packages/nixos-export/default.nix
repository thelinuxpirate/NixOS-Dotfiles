{
  writeShellApplication,
  coreutils,
  gnugrep,
  diffutils,
}:

writeShellApplication {
  name = "nixos-export";

  runtimeInputs = [
    coreutils
    gnugrep
    diffutils
  ];

  text = builtins.readFile ./export.sh;
}
