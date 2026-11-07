---@module 'hl'

hl.window_rule({
    name = "windowrule-1",
    suppress_event = "maximize",
    match = { class = ".*" },
})

-- EDGE
hl.window_rule({
    name  = "edge-tile",
    match = { class = "^(microsoft-edge)$" },
    tile = true,
})

-- ZED основное окно
-- hl.window_rule({ match = { class = "^(zeditor)$" }, opacity = "0.95 0.95" })

-- ZED popup окна
-- hl.window_rule({ match = { class = "^(zeditor)", float = true }, opacity = "0.9 0.9" })

-- NEMO основное окно - floating mode for file manager
hl.window_rule({
    name   = "nemo-main",
    match  = { class = "^(nemo)$" },
    float  = true,
    center = true,
    size   = { 1200, 700 },
})

-- NEMO dialogs (Properties, Open With...)
hl.window_rule({
    name   = "nemo-dialog",
    match  = { class = "^(nemo)$", modal = true },
    float  = true,
    center = true,
})
