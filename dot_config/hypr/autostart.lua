---@module 'hl'

-- Liquid glass for dunst notifications (blur behind semi-transparent surfaces)
hl.layer_rule({
    match        = { namespace = "dunst|notifications" },
    blur         = true,
    ignore_alpha = 0.2,
})

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("waybar")
    hl.exec_cmd("vicinae server")
    hl.exec_cmd("wl-paste --watch cliphist store")
end)
