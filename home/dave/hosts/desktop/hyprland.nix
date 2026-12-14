{ ... }: {
  wayland.windowManager.hyprland.extraLuaFiles.z-specific = ''
    hl.monitor({output = "DP-2", mode = "1920x1080@165", position = "0x0", scale = 1})
    hl.monitor({output = "DP-3", mode = "1920x1080@165", position = "1920x0", scale = 1})
    hl.monitor({output = "DP-1", mode = "1920x1080@165", position = "3840x0", scale = 1})

    hl.workspace_rule({workspace = "1", monitor = "DP-3", persistent = true, default = true})
    hl.workspace_rule({workspace = "2", monitor = "DP-3", persistent = true})
    hl.workspace_rule({workspace = "3", monitor = "DP-3", persistent = true})
    hl.workspace_rule({workspace = "4", monitor = "DP-3", persistent = true})
    hl.workspace_rule({workspace = "5", monitor = "DP-3", persistent = true})
    hl.workspace_rule({workspace = "6", monitor = "DP-3", persistent = true})

    hl.workspace_rule({workspace = "7", monitor = "DP-2", persistent = true, default = true})
    hl.workspace_rule({workspace = "8", monitor = "DP-2", persistent = true})

    hl.workspace_rule({workspace = "9", monitor = "DP-1", persistent = true, default = true})
    hl.workspace_rule({workspace = "10", monitor = "DP-1", persistent = true})
  '';
}
