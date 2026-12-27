{ mod-root, pkgs, ... }:

let
  launcherDeps = pkgs.buildEnv {
    name = "yazi-launcher-dependencies";
    paths = with pkgs; [
      coreutils
      yazi
      gnused
      bashInteractive
      wl-clipboard
    ];
  };

  tokyoNight = pkgs.fetchFromGitHub {
    owner = "BennyOe";
    repo = "tokyo-night.yazi";
    rev = "8e6296f";
    hash = "sha256-LArhRteD7OQRBguV1n13gb5jkl90sOxShkDzgEf3PA0=";
  };
in
{
  imports = [
    (mod-root "dave" "packages/groups/xdg-portals.nix")
    (mod-root "dave" "packages/foot.nix")
  ];

  home.packages = [ pkgs.wl-clipboard ];

  programs.yazi = {
    enable = true;
    enableFishIntegration = true;
    shellWrapperName = "yy";
    settings = {
      mgr = {
        linemode = "custom";
        ratio = [ 1 4 3 ];
      };
    };
    settings = {
      open.prepend_rules = [
        { url = "*.{zip,rar,7z,tar,gz,xz,zst,bz2}"; use = [ "extract" "reveal" ]; }
      ];
    };
    initLua = ''
      local current_w = 80
      local old_layout = Tab.layout
      function Tab:layout()
        old_layout(self)
        if self._chunks and self._chunks[2] then
          current_w = self._chunks[2].w
        end
      end

      function Linemode:custom()
        local min_name = 22 -- minimum columns reserved for filenames + icon
        local avail = current_w - min_name
        if avail < 6 then
          return ""
        end

        local cha = self._file.cha
        local size = self._file:size()
        local size_str = size and ya.readable_size(size) or "-"
        local perm = cha:perm() or ""
        local user = ya.user_name(cha.uid) or tostring(cha.uid or "")
        local group = ya.group_name(cha.gid) or tostring(cha.gid or "")
        local mtime = math.floor(cha.mtime or 0)
        local time_str = mtime == 0 and "" or os.date("%d %b %H:%M", mtime)

        local full = string.format("%s %6s %s %s %s", perm, size_str, user, group, time_str)
        if #full <= avail then
          return full
        end

        local no_time = string.format("%s %6s %s %s", perm, size_str, user, group)
        if #no_time <= avail then
          return no_time
        end

        local perm_size = string.format("%s %6s", perm, size_str)
        if #perm_size <= avail then
          return perm_size
        end

        return string.format("%6s", size_str)
      end
    '';
    plugins = {
      wl-clipboard = pkgs.yaziPlugins.wl-clipboard;
      chmod = pkgs.yaziPlugins.chmod;
    };
    flavors = {
      tokyo-night = tokyoNight;
    };
    theme = {
      flavor = {
        dark = "tokyo-night";
      };
    };
    keymap = {
      mgr.prepend_keymap = [
        {
          on = [ "<C-c>" ];
          run = "plugin wl-clipboard";
          desc = "Copy files to system clipboard";
        }
        {
          on = [ "c" "m" ];
          run = "plugin chmod";
          desc = "Chmod on selected files";
        }
        {
          on = [ "c" "o" ];
          run = ''shell --block -- 'read -rp "chown (user:group): " owner && [ -n "$owner" ] && sudo chown -R "$owner" "$@"' '';
          desc = "Chown on selected files";
        }
      ];
    };
  };

  xdg.configFile."xdg-desktop-portal-termfilechooser/config" = {
    force = true;
    text = ''
      [filechooser]
      env=PATH='${launcherDeps}/bin'
      env=TERMCMD='${pkgs.foot}/bin/foot --class=file_chooser'
      cmd='${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh'
      default_dir=$HOME
      open_mode=suggested
      save_mode=last
    '';
  };

  xdg.desktopEntries.yazi = {
    name = "Yazi";
    exec = "${pkgs.foot}/bin/foot -e ${pkgs.yazi}/bin/yazi %u";
    icon = "yazi";
    terminal = false;
    mimeType = [ "inode/directory" ];
    categories = [ "System" "FileTools" "FileManager" ];
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "yazi.desktop" ];
    };
  };
}
