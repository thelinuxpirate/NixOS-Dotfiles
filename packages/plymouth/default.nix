{
  pkgs,
  name,
}:

pkgs.stdenvNoCC.mkDerivation {
  pname = "plymouth-theme-${name}";
  version = "1.0";

  src = ../../assets/plymouth + "/${name}.mp4";
  dontUnpack = true;

  nativeBuildInputs = with pkgs; [
    ffmpeg
  ];

  buildPhase = ''
    runHook preBuild

    mkdir -p frames

    ffmpeg -loglevel error \
      ${pkgs.lib.optionalString (name == "flower") "-ss 1.25"} \
      -i "$src" \
      -an \
      -vf "fps=15,scale=960:540" \
      frames/frame-%d.png

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    themeDir="$out/share/plymouth/themes/${name}"

    mkdir -p "$themeDir"

    mv frames/frame-*.png "$themeDir/"

    frameCount=$(find "$themeDir" -name 'frame-*.png' | wc -l)

    test "$frameCount" -gt 0

    substitute ${./plymouth-theme.script} "$themeDir/${name}.script" \
      --replace-fail FRAME_COUNT_PLACEHOLDER "$frameCount"

    cat > "$themeDir/${name}.plymouth" << EOF
    [Plymouth Theme]
    Name=${name}
    Description=Video boot splash
    ModuleName=script

    [script]
    ImageDir=$themeDir
    ScriptFile=$themeDir/${name}.script
    EOF

    runHook postInstall
  '';
}
