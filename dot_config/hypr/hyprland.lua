---@module 'hl'

--###############
--## MONITORS ###
--###############
hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1200@60.0",
    position = "0x0",
    scale    = 1,
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1366x768@59.96400",
    position = "0x0",
    scale    = 1,
})

--##################
--## PERMISSIONS ###
--##################
-- ecosystem {
--   enforce_permissions = 1
-- }
-- permission = /usr/(bin|local/bin)/grim, screencopy, allow
-- permission = /usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland, screencopy, allow
-- permission = /usr/(bin|local/bin)/hyprpm, plugin, allow

--####################
--## LOOK AND FEEL ###
--####################

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 8,
        border_size = 1,
        resize_on_border = false, -- Set to true enable resizing windows by clicking and dragging on borders and gaps
        allow_tearing = false, -- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
        layout = "dwindle",
        col = {
            active_border = "rgba(ffffff66)",
            inactive_border = "rgba(ffffff33)",
        },
    },
    decoration = {
        rounding = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1a1a1aee)",
        },
        -- https://wiki.hyprland.org/Configuring/Variables/#blur
        blur = {
            enabled = false,
        },
    },
    dwindle = {
        -- pseudotile = true,  -- Master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
        preserve_split = true, -- You probably want this
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
        -- disable_splash_rendering = true,
        disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
    },

    --############
    --## INPUT ###
    --############
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
        sensitivity = -0.23, -- -1.0 - 1.0; 0 means no modification.
        touchpad = {
            natural_scroll = true,
        },
    },
    gestures = {
        -- workspace_swipe = false,
    },
})

-- ##################
-- ### ANIMATIONS ###
-- ##################
hl.config({animations = { enabled = true }})

hl.curve("smooth", {type = "bezier", points = { {0.23, 1}, {0.32, 1} }})
hl.curve("fast", {type = "bezier", points = { {0.15, 0}, {0.1, 1} }})
hl.curve("linear", {type = "bezier", points = { {0.0, 0}, {1, 1} }})

hl.animation({ leaf = "windows", enabled = 1, speed = 3, bezier = "smooth"})
hl.animation({ leaf = "windowsIn", enabled = 1, speed = 3, bezier = "smooth", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = 1, speed = 1.5, bezier = "fast"})
hl.animation({ leaf = "fade", enabled = 1, speed = 2, bezier = "fast" })
hl.animation({ leaf = "fadeIn", enabled = 1, speed = 1.5, bezier = "linear" })
hl.animation({ leaf = "fadeOut", enabled = 1, speed = 1.2, bezier = "linear" })
hl.animation({ leaf = "layers", enabled = 1, speed = 3, bezier = "smooth" })
hl.animation({ leaf = "layersIn", enabled = 1, speed = 2, bezier = "smooth", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = 1, speed = 1.5, bezier = "fast", style = "fade" })
hl.animation({ leaf = "workspaces", enabled = 1, speed = 2, bezier = "smooth", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = 1, speed = 1.2, bezier = "fast", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = 1, speed = 1.2, bezier = "fast", style = "fade" })
hl.animation({ leaf = "border", enabled = 1, speed = 4, bezier = "smooth" })



-- Ref https://wiki.hyprland.org/Configuring/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"

-- uncomment all if you wish to use that.
-- workspace = w[tv1], gapsout:0, gapsin:0
-- workspace = f[1], gapsout:0, gapsin:0
-- windowrule = bordersize 0, floating:0, onworkspace:w[tv1]
-- windowrule = rounding 0, floating:0, onworkspace:w[tv1]
-- windowrule = bordersize 0, floating:0, onworkspace:f[1]
-- windowrule = rounding 0, floating:0, onworkspace:f[1]

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

--#############################
--## WINDOWS AND WORKSPACES ###
--#############################
-- Fix some dragging issues with XWayland


-- local windowrules = require(windowrules)
local vars = require("vars")
local binds = require("binds")
local env = require("env")
local autostart = require("autostart")
