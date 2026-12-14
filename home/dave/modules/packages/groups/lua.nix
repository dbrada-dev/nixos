{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "dave" "packages/neovim.nix")
  ];

  programs.nixvim = { lib, ... }: {
    extraPackages = with pkgs; [
      stylua
    ];

    plugins = {
      conform-nvim = {
        enable = true;
        settings = {
          formatters_by_ft = {
            lua = [ "stylua" ];
          };
        };
      };

      lsp = {
        enable = true;
        servers = {
          lua_ls = {
            enable = true;
            settings = {
              Lua = {
                diagnostics = {
                  globals = [ "vim" ];
                };
              };
            };
            extraOptions = {
              filetypes = [ "lua" ];
              on_init = lib.nixvim.mkRaw ''
                function(client)
                  local buf_path = vim.api.nvim_buf_get_name(0)
                  if buf_path:match("hypr") then
                    client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua or {}, {
                      workspace = {
                        library = { "/run/current-system/sw/share/hypr/stubs" },
                      },
                    })
                    client.rpc.notify("workspace/didChangeConfiguration", { settings = client.config.settings })
                  end
                end
              '';
            };
          };
        };
      };

      otter.enable = true;

      treesitter = {
        enable = true;
        highlight.enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          lua
        ];
      };
    };
  };
}
