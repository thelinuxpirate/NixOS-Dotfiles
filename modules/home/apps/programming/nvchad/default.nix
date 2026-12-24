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
  cfg   = config.apps.programming.nvchad;
in {
  options.apps.programming.nvchad = {
    enable = mkBoolOpt false "Enable NvChad";
  };

  config = mkIf cfg.enable {
    programs.nvchad = {
      enable = true;
      
      hm-activation = true;
      backup = true;

      # project environment integration
      extraPlugins = ''
        return {
          {
            "actionshrimp/direnv.nvim",
            lazy = false,
            priority = 1000,
            opts = {
              async = false,
            },
          },
        }
      '';

      extraPackages = with pkgs; [
        # utils
        ripgrep
	fd
	tree-sitter
	gnumake

	# lua
	lua-language-server
	stylua

	# nix
	nil
	nixfmt
      ];
    };
  };
}
