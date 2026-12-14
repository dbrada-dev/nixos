{ mod-root, pkgs, ... }: {
  imports = [
    (mod-root "dave" "packages/groups/lua.nix")
    (mod-root "dave" "packages/neovim.nix")
  ];

  programs.nixvim = { lib, ... }: {
    globals = {
      tex_flavor = "latex";
    };

    plugins = {
      lsp = {
        enable = true;
        servers = {
          lua_ls = {
            enable = true;
            settings = {
              Lua = {
                diagnostics = {
                  globals = [ "tex" ];
                };
              };
            };
          };

          texlab = {
            enable = true;
            onAttach.function = ''
              local ok, otter = pcall(require, "otter")
              if ok then
                pcall(otter.activate, { "lua" }, true, true, nil)
              end
            '';
            settings = {
              texlab = {
                build = {
                  executable = "latexmk";
                  args = [ "-lualatex" "-interaction=nonstopmode" "-synctex=1" "%f" ];
                  onSave = false;
                };
                forwardSearch = {
                  executable = "zathura";
                  args = [ "--synctex-forward" "%l:1:%c" "%p" ];
                };
              };
            };
          };
        };
      };

      treesitter = {
        enable = true;
        highlight.enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          latex
          bibtex
        ];
      };

      vimtex = {
        enable = true;
        texlivePackage = pkgs.texlive.withPackages (tl: [
          tl.scheme-full
        ]);
        settings = {
          view_method = "zathura";
          view_automatic = 0;
          compiler_method = "latexmk";
          compiler_latexmk_engines = {
            _ = "-lualatex";
          };
          compiler_latexmk = {
            aux_dir = "build";
            out_dir = "build";
            options = [
              "-verbose"
              "-file-line-error"
              "-synctex=1"
              "-interaction=nonstopmode"
            ];
          };
        };
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<localleader>ll";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexCompile";
        options.desc = "VimtexCompile";
      }
      {
        mode = "n";
        key = "<localleader>lv";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexView";
        options.desc = "VimtexView";
      }
      {
        mode = "n";
        key = "<localleader>lc";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexCompileSS";
        options.desc = "VimtexCompileSS";
      }
      {
        mode = "n";
        key = "<localleader>le";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexErrors";
        options.desc = "VimtexErrors";
      }
      {
        mode = "n";
        key = "<localleader>lo";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexOutput";
        options.desc = "VimtexOutput";
      }
      {
        mode = "n";
        key = "<localleader>ls";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexStop";
        options.desc = "VimtexStop";
      }
      {
        mode = "n";
        key = "<localleader>lS";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexStopAll";
        options.desc = "VimtexStopAll";
      }
      {
        mode = "n";
        key = "<localleader>li";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexInfo";
        options.desc = "VimtexInfo";
      }
      {
        mode = "n";
        key = "<localleader>lT";
        action = lib.nixvim.mkRaw "vim.cmd.VimtexTocOpen";
        options.desc = "VimtexTocOpen";
      }
    ];

    autoCmd = [
      {
        event = "BufWritePost";
        pattern = "*.tex";
        desc = "Auto-compile LaTeX on save";
        callback = lib.nixvim.mkRaw ''
          function()
            if vim.b.vimtex ~= nil then
              vim.cmd("silent! VimtexCompileSS")
            end
          end
        '';
      }
      {
        event = "User";
        pattern = "VimtexEventCompileSuccess";
        callback = lib.nixvim.mkRaw ''
          function()
            if not vim.b.vimtex then return end
            
            local root = vim.b.vimtex.root
            local name = vim.fn.fnamemodify(vim.b.vimtex.tex, ":t:r")

            local build_pdf = root .. "/build/" .. name .. ".pdf"
            local root_pdf = root .. "/" .. name .. ".pdf"

            if vim.fn.filereadable(build_pdf) == 1 then
              vim.fn.system(string.format('cp "%s" "%s"', build_pdf, root_pdf))
              vim.notify("Copied " .. name .. ".pdf to root", vim.log.levels.INFO)
            end
          end
        '';
      }
    ];
  };
}
