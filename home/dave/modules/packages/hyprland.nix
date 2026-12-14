{ config, mod-root, pkgs, ... }:

let
  mainmod = "SUPER";
  screenshotPath = "${config.home.homeDirectory}/Pictures/Screenshots/img_$(${date} +%Y-%m-%d_%H-%M-%S).png";

  # Nonspecific calls
  app-runner = "${pkgs.rofi}/bin/rofi -show drun";
  bar = "${pkgs.waybar}/bin/waybar";
  browser = "${pkgs.firefox}/bin/firefox";
  files = "${terminal} -e ${pkgs.yazi}/bin/yazi";
  lockscreen = "${pkgs.hyprlock}/bin/hyprlock";
  terminal = "${pkgs.foot}/bin/foot";

  # ---
  dbus-update-env = "${pkgs.dbus}/bin/dbus-update-activation-environment";
  systemctl = "${pkgs.systemd}/bin/systemctl";
  hyprctl = "${pkgs.hyprland}/bin/hyprctl";
  hyprshutdown = "${pkgs.hyprshutdown}/bin/hyprshutdown";

  wl-copy = "${pkgs.wl-clipboard}/bin/wl-copy";
  wl-paste = "${pkgs.wl-clipboard}/bin/wl-paste";
  wlsunset = "${pkgs.wlsunset}/bin/wlsunset";
  swayosd-server = "${pkgs.swayosd}/bin/swayosd-server";
  swayosd-client = "${pkgs.swayosd}/bin/swayosd-client";
  swaync = "${pkgs.swaynotificationcenter}/bin/swaync";
  swaync-client = "${pkgs.swaynotificationcenter}/bin/swaync-client";
  notify-send = "${pkgs.libnotify}/bin/notify-send";
  swaybg = "${pkgs.swaybg}/bin/swaybg";

  grimblast = "${pkgs.grimblast}/bin/grimblast";
  swappy = "${pkgs.swappy}/bin/swappy";

  sh = "${pkgs.bash}/bin/sh";
  pkill = "${pkgs.procps}/bin/pkill";
  find = "${pkgs.findutils}/bin/find";
  shuf = "${pkgs.coreutils}/bin/shuf";
  date = "${pkgs.coreutils}/bin/date";
in
{
  imports = [
    (mod-root "dave" "packages/groups/xdg-portals.nix")
    (mod-root "dave" "packages/foot.nix")
    (mod-root "dave" "packages/hyprlock.nix")
    (mod-root "dave" "packages/rofi.nix")
    (mod-root "dave" "packages/swaync.nix")
    (mod-root "dave" "packages/waybar.nix")
    (mod-root "dave" "packages/yazi.nix")
  ];

  services.hyprpolkitagent.enable = true;

  home.packages = [
    pkgs.adwaita-icon-theme
    pkgs.brightnessctl
    pkgs.firefox
    pkgs.grimblast
    pkgs.hyprshutdown
    pkgs.playerctl
    pkgs.swappy
    pkgs.swaybg
    pkgs.swayosd
    pkgs.wl-clipboard
    pkgs.wlsunset
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    package = null;

    extraLuaFiles = {
      # █▀▀ █▄░█ █░█ 
      # ██▄ █░▀█ ▀▄▀ 
      env = ''
        hl.env("LIBVA_DRIVER_NAME", "nvidia")
        hl.env("GBM_BACKEND", "nvidia-drm")
        hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

        hl.env("XDG_SESSION_TYPE", "wayland")
        hl.env("XDG_CURRENT_DESKTOP", "Hyprland")

        hl.env("GTK_USE_PORTAL", "1")
        hl.env("GTK_THEME", "Adwaita:dark")

        hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

        hl.env("XCURSOR_THEME", "Adwaita")
        hl.env("XCURSOR_SIZE", "24")
        hl.env("HYPRCURSOR_THEME", "Adwaita")
        hl.env("HYPRCURSOR_SIZE", "24")
      '';

      # █▀▀ ▀▄▀ █▀▀ █▀▀ 
      # ██▄ █░█ ██▄ █▄▄
      exec = ''
        hl.on("hyprland.start", function()
          hl.exec_cmd("${dbus-update-env} --systemd --all")
          hl.exec_cmd("${systemctl} --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
          hl.exec_cmd("${systemctl} --user start hyprpolkitagent")
          hl.exec_cmd("${systemctl} --user start hyprland-session.target")
          hl.exec_cmd("${wl-paste} -p --watch ${wl-copy} -cp")
          hl.exec_cmd("${wlsunset} -S 8:00 -s 20:00 -t 5000")
          hl.exec_cmd("${swayosd-server}")
          hl.exec_cmd("${swaync}")
          hl.exec_cmd("${swaybg} -m fill -i ~/wallpapers/wp.jpg")
          hl.exec_cmd("${bar}")
        end)
      '';

      # █░░ ▄▀█ █▄█ █▀█ █░█ ▀█▀ 
      # █▄▄ █▀█ ░█░ █▄█ █▄█ ░█░
      layout = ''
        hl.config({
          dwindle = {
            preserve_split = true,
          },
          general = {
            allow_tearing = false,
            layout = "dwindle",
            resize_on_border = false,
          },
          master = {
            new_status = "master",
          },
          scrolling = {
            fullscreen_on_one_column = true,
          },
        })
      '';

      # █▄▀ █▀▀ █▄█ █▄▄ █ █▄░█ █▀▄ █▀ 
      # █░█ ██▄ ░█░ █▄█ █ █░▀█ █▄▀ ▄█ 
      keybinds = ''
        local function keys(...)
          local key_list = {...}
          local result = key_list[1]
          for i = 2,#key_list do
            result = result .. " + " .. key_list[i]
          end
          return result
        end

        -- general
        hl.bind(keys("${mainmod}", "M"), hl.dsp.exec_cmd("command -v ${hyprshutdown} >/dev/null 2>&1 && ${hyprshutdown} || ${hyprctl} dispatch 'hl.dsp.exit()'"), {locked = true})
        hl.bind(keys("${mainmod}", "ALT", "L"), function()
          local current_opts = hl.get_config("input.kb_options") or ""
          local new_opts = ""

          if current_opts:match("caps:swapescape") then
            new_opts = current_opts:gsub("caps:swapescape", "")
                                   :gsub(",,", ",")
                                   :gsub("^,", "")
                                   :gsub(",$", "")
            hl.dispatch(hl.dsp.exec_cmd("${notify-send} 'CapsLock' 'Caps_Lock capslocks' --icon dialog-information"))
          else
            if current_opts == "" then
              new_opts = "caps:swapescape"
            else
              new_opts = current_opts .. ",caps:swapescape"
            end
            hl.dispatch(hl.dsp.exec_cmd("${notify-send} 'CapsLock' 'Escape capslocks' --icon dialog-information"))
          end
          hl.config({input = {kb_options = new_opts}})
        end)

        -- apps
        hl.bind(keys("${mainmod}", "F1"), hl.dsp.exec_cmd("${lockscreen}"))
        hl.bind(keys("${mainmod}", "F2"), hl.dsp.exec_cmd([[${pkill} swaybg ; ${swaybg} -m fill -i "$(${find} ~/wallpapers -type f \( -name '*.jpg' -o -name '*.jpeg' -o -name '*.png' -o -name '*.webp' \) | ${shuf} -n1)"]]))
        hl.bind(keys("${mainmod}", "SHIFT", "return"), hl.dsp.exec_cmd("${terminal}"))
        hl.bind(keys("${mainmod}", "SHIFT", "T"), hl.dsp.exec_cmd("${terminal}"))
        hl.bind(keys("${mainmod}", "O"), hl.dsp.exec_cmd("${app-runner}"))
        hl.bind(keys("${mainmod}", "F"), hl.dsp.exec_cmd("${files}"))
        hl.bind(keys("${mainmod}", "E"), hl.dsp.exec_cmd("${files}"))
        hl.bind(keys("${mainmod}", "B"), hl.dsp.exec_cmd("${browser}"))
        hl.bind(keys("${mainmod}", "N"), hl.dsp.exec_cmd("${swaync-client} -t -sw || (${swaync} & sleep 0.2 && ${swaync-client} -t -sw)"))

        -- screenshots
        hl.bind(keys("${mainmod}", "SHIFT", "S"), hl.dsp.exec_cmd("${sh} -c '${grimblast} -f copysave area \"${screenshotPath}\"'"))
        hl.bind(keys("${mainmod}", "S"), hl.dsp.exec_cmd("${sh} -c '${grimblast} copysave active \"${screenshotPath}\"'"))
        hl.bind(keys("print"), hl.dsp.exec_cmd("${sh} -c '${grimblast} copysave output \"${screenshotPath}\"'"))
        hl.bind(keys("${mainmod}", "print"), hl.dsp.exec_cmd("${sh} -c '${grimblast} copysave screen \"${screenshotPath}\"'"))
        -- screenshots (copy and swappy)
        hl.bind(keys("${mainmod}", "CTRL", "SHIFT", "S"), hl.dsp.exec_cmd("${grimblast} copysave area '-' | ${swappy} -f -"))

        -- workspaces
        for i = 1, 10 do
          local key = (i == 10) and "0" or tostring(i)
          local ws = tostring(i)
          hl.workspace_rule({workspace = ws, persistent = true})
          hl.bind(keys("${mainmod}", key), hl.dsp.focus({workspace = ws}))
          hl.bind(keys("${mainmod}", "SHIFT", key), hl.dsp.window.move({workspace = ws, follow = false}))
        end
        hl.bind(keys("${mainmod}", "right"), hl.dsp.focus({workspace = "r+1"}))
        hl.bind(keys("${mainmod}", "left"), hl.dsp.focus({workspace = "r-1"}))
        hl.bind(keys("${mainmod}", "SHIFT", "right"), hl.dsp.window.move({workspace = "r+1", follow = false}))
        hl.bind(keys("${mainmod}", "SHIFT", "left"), hl.dsp.window.move({workspace = "r-1", follow = false}))

        hl.bind(keys("${mainmod}", "grave"), hl.dsp.workspace.toggle_special("generic"))
        hl.bind(keys("${mainmod}", "SHIFT", "grave"), hl.dsp.window.move({workspace = "special:generic", follow = false}))

        hl.bind(keys("${mainmod}", "CTRL", "grave"), hl.dsp.submap("special_workspaces"))
        hl.define_submap("special_workspaces", function()
          hl.bind(keys("escape"), hl.dsp.submap("reset"))
        end)

        -- mouse
        hl.bind(keys("${mainmod}", "mouse:272"), hl.dsp.window.drag(), {mouse = true})
        hl.bind(keys("${mainmod}", "mouse:273"), hl.dsp.window.resize(), {mouse = true})
        hl.bind(keys("${mainmod}", "mouse_up"), hl.dsp.focus({workspace = "e+1"}))
        hl.bind(keys("${mainmod}", "mouse_down"), hl.dsp.focus({workspace = "e-1"}))

        -- gestures
        hl.gesture({fingers = 3, direction = "horizontal", action = "workspace"})
        hl.gesture({fingers = 4, direction = "down", action = "close"})
        hl.gesture({fingers = 4, mods = keys("${mainmod}"), direction = "horizontal", action = "resize"})
        hl.gesture({fingers = 4, mods = keys("${mainmod}"), direction = "vertical", action = "resize"})
        hl.gesture({fingers = 4, mods = keys("${mainmod}", "SHIFT"), direction = "swipe", action = "move"})

        -- window management
        hl.bind(keys("ALT", "F4"), hl.dsp.window.close())
        hl.bind(keys("${mainmod}", "SHIFT", "C"), hl.dsp.window.close())
        hl.bind(keys("F11"), hl.dsp.window.fullscreen({action = "toggle"}))
        hl.bind(keys("${mainmod}", "V"), hl.dsp.window.fullscreen({action = "toggle"}))
        hl.bind(keys("${mainmod}", "T"), hl.dsp.window.float({action = "toggle"}))
        hl.bind(keys("${mainmod}", "CTRL", "space"), hl.dsp.layout("togglesplit"))
        hl.bind(keys("${mainmod}", "P"), hl.dsp.window.pseudo())

        hl.bind(keys("${mainmod}", "H"), hl.dsp.focus({direction = "l"}))
        hl.bind(keys("${mainmod}", "L"), hl.dsp.focus({direction = "r"}))
        hl.bind(keys("${mainmod}", "K"), hl.dsp.focus({direction = "u"}))
        hl.bind(keys("${mainmod}", "J"), hl.dsp.focus({direction = "d"}))

        hl.bind(keys("${mainmod}", "SHIFT", "H"), hl.dsp.window.move({direction = "l"}))
        hl.bind(keys("${mainmod}", "SHIFT", "L"), hl.dsp.window.move({direction = "r"}))
        hl.bind(keys("${mainmod}", "SHIFT", "K"), hl.dsp.window.move({direction = "u"}))
        hl.bind(keys("${mainmod}", "SHIFT", "J"), hl.dsp.window.move({direction = "d"}))

        hl.bind(keys("${mainmod}", "CTRL", "H"), hl.dsp.window.resize({x = -30, y = 0, relative = true}), {repeating = true})
        hl.bind(keys("${mainmod}", "CTRL", "L"), hl.dsp.window.resize({x = 30, y = 0, relative = true}), {repeating = true})
        hl.bind(keys("${mainmod}", "CTRL", "J"), hl.dsp.window.resize({x = 0, y = -30, relative = true}), {repeating = true})
        hl.bind(keys("${mainmod}", "CTRL", "K"), hl.dsp.window.resize({x = 0, y = 30, relative = true}), {repeating = true})

        -- media
        hl.bind(keys("XF86AudioRaiseVolume"), hl.dsp.exec_cmd("${swayosd-client} --output-volume raise"), {repeating = true, locked = true})
        hl.bind(keys("XF86AudioLowerVolume"), hl.dsp.exec_cmd("${swayosd-client} --output-volume lower"), {repeating = true, locked = true})
        hl.bind(keys("XF86AudioMute"), hl.dsp.exec_cmd("${swayosd-client} --output-volume mute-toggle"), {locked = true})
        hl.bind(keys("XF86AudioMicMute"), hl.dsp.exec_cmd("${swayosd-client} --input-volume mute-toggle"), {locked = true})

        hl.bind(keys("XF86AudioPlay"), hl.dsp.exec_cmd("${swayosd-client} --playerctl play-pause"), {locked = true})
        hl.bind(keys("XF86AudioPause"), hl.dsp.exec_cmd("${swayosd-client} --playerctl play-pause"), {locked = true})
        hl.bind(keys("XF86AudioNext"), hl.dsp.exec_cmd("${swayosd-client} --playerctl next"), {locked = true})
        hl.bind(keys("XF86AudioPrev"), hl.dsp.exec_cmd("${swayosd-client} --playerctl prev"), {locked = true})

        hl.bind(keys("XF86MonBrightnessDown"), hl.dsp.exec_cmd("${swayosd-client} --brightness lower"), {repeating = true, locked = true})
        hl.bind(keys("XF86MonBrightnessUp"), hl.dsp.exec_cmd("${swayosd-client} --brightness raise"), {repeating = true, locked = true})
      '';

      # █░█ █ █▀ █░█ ▄▀█ █░░ █▀
      # ▀▄▀ █ ▄█ █▄█ █▀█ █▄▄ ▄█
      visuals = ''
        hl.config({
          misc = {
            force_default_wallpaper = 0,
            disable_hyprland_logo = true,
            disable_splash_rendering = true,
          },
          general = {
            gaps_in = 5,
            gaps_out = 5,
            border_size = 1,
            col = {
              active_border = {colors = {"rgba(ff333377)", "rgba(99000077)"}, angle = 45},
              inactive_border = "rgba(59595977)",
            },
          },
          decoration = {
            rounding = 10,
            rounding_power = 2,
            active_opacity = 1.0,
            inactive_opacity = 1.0,
            shadow = {
              enabled = true,
              range = 4,
              render_power = 3,
              color = "0xee1a1a1a",
            },
            blur = {
              enabled = true,
              size = 3,
              passes = 1,
              vibrancy = 0.1696,
            },
          },
          animations = {
            enabled = false,
          },
        })
      '';

      # █░█░█ █ █▄░█ █▀▄ █▀█ █░█░█  █▀█ █░█ █░░ █▀▀ █▀
      # ▀▄▀▄▀ █ █░▀█ █▄▀ █▄█ ▀▄▀▄▀  █▀▄ █▄█ █▄▄ ██▄ ▄█
      window_rules = ''
        hl.window_rule({
            name  = "suppress-maximize-events",
            match = {class = ".*"},
            suppress_event = "maximize",
        })

        hl.window_rule({
          name = "fix-xwayland-drags",
          match = {class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false,},
          no_focus = true,
        })

        hl.window_rule({name = "float-file-progress", match = {title = "file_progress"}, float = true,})
        hl.window_rule({name = "float-confirm", match = {title = "confirm"}, float = true,})
        hl.window_rule({name = "float-dialog", match = {title = "dialog"}, float = true,})
        hl.window_rule({name = "float-download", match = {title = "download"}, float = true,})
        hl.window_rule({name = "float-notification", match = {title = "notification"}, float = true,})
        hl.window_rule({name = "float-error", match = {title = "error"}, float = true,})
        hl.window_rule({name = "float-splash", match = {title = "splash"}, float = true,})
        hl.window_rule({name = "float-confirmreset", match = {title = "confirmreset"}, float = true,})
        hl.window_rule({name = "rofi-rules", match = {title = "Rofi"}, float = true, animation = "none",})
        hl.window_rule({name = "float-media-viewer", match = {title = "^(Media viewer)$"}, float = true,})
        hl.window_rule({name = "float-pip", match = {title = "^(Picture-in-Picture)$"}, float = true,})
      '';

      # █ █▄░█ █▀█ █░█ ▀█▀ 
      # █ █░▀█ █▀▀ █▄█ ░█░ 
      input = ''
        hl.config({
          input = {
            kb_options = "caps:swapescape",
            kb_layout = "cz",
            kb_variant = "coder",
            follow_mouse = 1,
            sensitivity = 0,
            touchpad = {
              natural_scroll = false,
              disable_while_typing = false,
            },
            numlock_by_default = true,
          },
        })
      '';
    };
  };
}
