{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "dave" "packages/neovim.nix")
  ];

  programs.nixvim = { lib, ... }: {
    extraPackages = with pkgs; [
      dart-sass
      prettier
    ];

    plugins = {
      conform-nvim = {
        enable = true;
        settings = {
          formatters_by_ft = {
            css = [ "prettier" ];
            html = [ "prettier" ];
          };
        };
      };

      lsp = {
        enable = true;
        servers = {
          html.enable = true;
          cssls.enable = true;
          ts_ls.enable = true;
        };
      };

      treesitter = {
        enable = true;
        highlight.enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          html
          css
          tsx
          javascript
        ];
      };

      ts-autotag = {
        enable = true;
        settings = {
          opts = {
            enable_close = true;
            enable_rename = true;
            enable_close_on_slash = false;
          };
        };
      };
    };

    autoCmd = [
      {
        event = "BufWritePost";
        pattern = "*.scss";
        desc = "Compile SCSS to CSS on save";
        callback = lib.nixvim.mkRaw ''
          function()
            local input = vim.fn.expand("%:p")
            local filename = vim.fn.fnamemodify(input, ":t")

            if filename:sub(1, 1) == "_" then
              local dir = vim.fn.fnamemodify(input, ":h")
              local style = dir .. "/style.scss"
              if vim.fn.filereadable(style) == 1 then
                input = style
              else
                local scss_root = input:match("^(.-/scss)/")
                if scss_root and vim.fn.filereadable(scss_root .. "/style.scss") == 1 then
                  input = scss_root .. "/style.scss"
                else
                  return
                end
              end
            end

            local src_dir = vim.fn.fnamemodify(input, ":h")
            local stem = vim.fn.fnamemodify(input, ":t:r")
            local out_dir

            if vim.fn.fnamemodify(src_dir, ":t") == "scss" then
              out_dir = vim.fn.fnamemodify(src_dir, ":h") .. "/css"
            else
              out_dir = src_dir .. "/css"
            end

            vim.fn.mkdir(out_dir, "p")

            local out_name = stem .. ".css"
            local output = out_dir .. "/" .. out_name

            vim.fn.jobstart({ "sass", input, output }, {
              on_exit = function(_, code)
                if code == 0 then
                  vim.notify("Compiled: " .. out_name, vim.log.levels.INFO)
                else
                  vim.notify("SCSS compilation failed", vim.log.levels.ERROR)
                end
              end,
            })
          end
        '';
      }
    ];
  };
}
