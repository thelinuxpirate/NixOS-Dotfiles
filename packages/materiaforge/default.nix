{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  copyDesktopItems,
  makeDesktopItem,
  unzip,
  bash,
  coreutils,
  sqlite,
  dbus,
  zenity,
  xdg-utils,
}:

stdenv.mkDerivation rec {
  pname = "materiaforge";
  version = "0.5.0-0";

  src = fetchurl {
    url = "https://github.com/dotaxis/MateriaForge-rs/releases/download/0.5.0/MateriaForge-v${version}.zip";
    hash = "sha256-YAaOmJIsfZq1S17o+OuRBm3TSLvDqW9jBxnkO2Ku4fI=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    copyDesktopItems
    unzip
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    sqlite
    dbus
  ];

  runtimeDependencies = [
    (lib.getLib dbus)
  ];

  sourceRoot = ".";

  dontBuild = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall

    # preserve both upstream binaries
    mkdir -p "$out/libexec/materiaforge"
    mkdir -p "$out/bin"

    install -Dm755 MateriaForge \
      "$out/libexec/materiaforge/MateriaForge"

    install -Dm755 launcher \
      "$out/libexec/materiaforge/launcher"

    # writable runtime directory
    cat > "$out/bin/materiaforge" <<'EOF'
    #!${bash}/bin/bash
    set -euo pipefail

    export PATH="${lib.makeBinPath [
      coreutils
      zenity
      xdg-utils
    ]}:$PATH"

    directory="''${XDG_DATA_HOME:-$HOME/.local/share}/materiaforge"

    mkdir -p "$directory"

    for binary in MateriaForge launcher; do
      source="${placeholder "out"}/libexec/materiaforge/$binary"

      if ! cmp -s "$source" "$directory/$binary"; then
        install -m755 "$source" "$directory/$binary"
      fi
    done

    cd "$directory"
    exec ./MateriaForge "$@"
    EOF

    chmod +x "$out/bin/materiaforge"

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "materiaforge";
      desktopName = "MateriaForge";
      genericName = "Final Fantasy Mod Manager";
      comment = "Install and manage Final Fantasy mod loaders";
      exec = "materiaforge";
      icon = "applications-games";
      terminal = true;
      categories = [ "Game" "Utility" ];
    })
  ];

  meta = {
    description = "Final Fantasy mod loader installer for Linux";
    homepage = "https://github.com/dotaxis/MateriaForge-rs";
    platforms = [ "x86_64-linux" ];
    mainProgram = "materiaforge";
  };
}
