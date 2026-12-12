-- =====================================================
-- Hyprland DMS Preset Configuration (Lua)
-- https://wiki.hypr.land/Configuring/Start/
-- =====================================================

------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "eDP-1",
    mode     = "2880x1800@90.001",
    position = "0x0",
    scale    = 1.8,
    bitdepth = 10,
    cm       = "dcip3",
})

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user start hyprland-session.target")
end)

----------------------
---- INPUT CONFIG ----
----------------------

hl.config({
    input = {
        kb_layout          = "us",
        kb_options         = "altwin:swap_lalt_lwin",
        numlock_by_default = true,
        touchpad = {
            natural_scroll = true,
        },
    },
})

------------------------
---- GENERAL LAYOUT ----
------------------------

hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 5,
        border_size = 2,
        layout      = "dwindle",
    },
})

--------------------
---- DECORATION ----
--------------------

hl.config({
    decoration = {
        rounding         = 12,
        active_opacity   = 1.0,
        inactive_opacity = 0.98,

        shadow = {
            enabled      = true,
            range        = 30,
            render_power = 5,
            offset       = { 0, 5 },
            color        = "rgba(00000070)",
        },

        blur = {
            enabled  = true,
            size     = 5,
            passes   = 5,
            vibrancy = 0.1696,
        },
    },
})

--------------------
---- ANIMATIONS ----
--------------------

hl.config({
    animations = {
        enabled = true,
    },
})

hl.animation({ leaf = "windowsIn",   enabled = true, speed = 3, curve = "default" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3, curve = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 5, curve = "default" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, curve = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 3, curve = "default" })
hl.animation({ leaf = "border",      enabled = true, speed = 3, curve = "default" })

-----------------
---- LAYOUTS ----
-----------------

hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        mfact = 0.5,
    },
})

--------------
---- MISC ----
--------------

hl.config({
    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        vrr                      = 1,
    },
})

------------------------------------
---- WINDOW RULES & LAYER RULES ----
------------------------------------

hl.window_rule({ match = { class = "^(org\\.wezfurlong\\.wezterm)$" }, tile = true })
hl.window_rule({ match = { class = "^(org\\.gnome\\.)" }, rounding = 12 })
hl.window_rule({ match = { class = "^(gnome-control-center)$" }, tile = true })
hl.window_rule({ match = { class = "^(pavucontrol)$" }, tile = true })
hl.window_rule({ match = { class = "^(nm-connection-editor)$" }, tile = true })
hl.window_rule({ match = { class = "^(gnome-calculator)$" }, float = true })
hl.window_rule({ match = { class = "^(galculator)$" }, float = true })
hl.window_rule({ match = { class = "^(blueman-manager)$" }, float = true })
hl.window_rule({ match = { class = "^(org\\.gnome\\.Nautilus)$" }, float = true })
hl.window_rule({ match = { class = "^(steam)$" }, float = true })
hl.window_rule({ match = { class = "^(xdg-desktop-portal)$" }, float = true })
hl.window_rule({ match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" }, float = true })
hl.window_rule({ match = { class = "^(zoom)$" }, float = true })

hl.layer_rule({ match = { namespace = "^(quickshell)$" }, no_anim = true })

------------------
---- XWAYLAND ----
------------------

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-----------------
---- IMPORTS ----
-----------------

require("dms.colors")
require("dms.outputs")
require("dms.layout")
require("dms.cursor")
require("dms.binds")
