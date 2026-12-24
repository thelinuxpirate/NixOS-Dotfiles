{
  config,
  lib,
  pkgs,
  caribbean,
  osConfig,
  ...
}:

with lib;
with caribbean;

let
  cfg      = config.shells.zsh;
  hostname = osConfig.networking.hostName;
  flake    = "/etc/nixos#${hostname}";
in {
  options.shells.zsh = {
    enable = mkBoolOpt false "Enable Zsh";
    krabby = mkBoolOpt false "Display a random Pokemon on shell startup";
  };

  config = mkIf cfg.enable {
    programs.zsh = {
      enable = true;

      # pokemon upon startup
      initContent = mkIf cfg.krabby ''
        if [[ -o interactive && -t 1 && -z "$IN_NIX_SHELL" ]]; then
          krabby random
        fi
      '';

      dotDir = config.home.homeDirectory;

      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      history = {
        size = 10000;
        save = 10000;
        ignoreDups = true;
        ignoreSpace = true;
        share = true;
      };

      shellAliases = {
        d = "doas";

        # utils
        ls  = "eza --icons=auto";
        ll  = "eza -lah --icons=auto";
        t   = "eza --tree --icons=auto";
        cat = "bat --paging=never";

        # NixOS
        nixconf      = "cd /etc/nixos";
        nixosrebuild = "nixos-rebuild switch --flake ${flake} --sudo";
        nixosboot    = "nixos-rebuild boot --flake ${flake} --sudo";
        nixostest    = "nixos-rebuild test --flake ${flake} --sudo";

        nixcheck     = "nix flake check /etc/nixos --no-build"; # if error remove nobuild flag
        nixlock      = "nix flake lock /etc/nixos";
        nixupdate    = "nix flake update --flake /etc/nixos";

        # nix maintenance
        nixgens  = "doas nixos-rebuild list-generations";
        nixgc    = "doas nix-collect-garbage";
        nixclean = "doas nix-collect-garbage --delete-older-than 4d";
        nixpurge = "doas nix-collect-garbage -d && doas /run/current-system/bin/switch-to-configuration boot";
        nixopt   = "doas nix-store --optimise";

        # diagnostics
        nixsize = "nix path-info -Sh /run/current-system";
        nixdiff = "nix store diff-closures /run/booted-system /run/current-system";

        # ChadWM
        chadconf = "cd ~/.config/chadwm";
        chadbuild = ''
          nix build "$HOME/.config/chadwm#chadwm" -o "$XDG_RUNTIME_DIR/chadwm-dev"
        '';
        chadreset = ''
          rm -f "$XDG_RUNTIME_DIR/chadwm-dev"
        '';
        chadupdate = "nix flake update chadwm --flake /etc/nixos";        

        # Git utils
        gs = "git status";
        ga = "git add";
        gc = "git commit";
        gp = "git push";
      };
    };

    home.packages = optional cfg.krabby pkgs.krabby;
  };
}
