{ pkgs, ... }:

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
    ./pgr-xdg_portals.nix
    ./pkg-foot.nix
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
    initLua = ''
      function Linemode:custom()
        local cha = self._file.cha
        local perm = cha:perm() or ""

        local size = self._file:size()
        local size_str = size and ya.readable_size(size) or "-"

        local user = ya.user_name(cha.uid) or tostring(cha.uid or "")
        local group = ya.group_name(cha.gid) or tostring(cha.gid or "")

        local mtime = math.floor(cha.mtime or 0)
        local time_str = mtime == 0 and "" or os.date("%d %b %H:%M", mtime)

        return string.format("%s %6s %s %s %s", perm, size_str, user, group, time_str)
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
}
