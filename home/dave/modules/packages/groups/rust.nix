{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "dave" "packages/neovim.nix")
  ];

  programs.nixvim = { lib, ... }: {
    plugins = {
      lsp = {
        enable = true;
        servers = {
          rust_analyzer = {
            enable = true;
            installCargo = false;
            installRustc = false;
          };
        };
      };

      treesitter = {
        enable = true;
        highlight.enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          rust
        ];
      };
    };
  };

  home = {
    packages = with pkgs; [
      gcc
      rustup
    ];
    sessionPath = [
      "$HOME/.cargo/bin"
    ];
  };
}
