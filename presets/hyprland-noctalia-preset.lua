-- =====================================================
-- Hyprland Noctalia Preset Configuration (Lua)
-- https://wiki.hypr.land/Configuring/Start/
-- =====================================================

------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "eDP-1",
    mode     = "2880x1800@90",
    position = "0x0",
    scale    = 1.8,
    bitdepth = 10,
})
-- hl.monitor({ output = "eDP-1", mode = "1920x1200@90", position = "0x0", scale = 1.2, bitdepth = 10 })
-- hl.monitor({ output = "eDP-1", mode = "1280x800@90", position = "0x0", scale = 1 })

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- Wayland
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- Applications
local home_dir = os.getenv("HOME") or ""
hl.env("XDG_DATA_DIRS", home_dir .. "/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/usr/local/share:/usr/share")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Themes
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_USE_PORTAL", "1")
hl.env("XDG_MENU_PREFIX", "plasma-")

local term_app = "kitty -1"
hl.env("TERM", term_app)
hl.env("CHROME_EXECUTABLE", "google-chrome-stable")

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "24")

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user import-environment QT_QPA_PLATFORMTHEME")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    hl.exec_cmd("xhost +SI:localuser:root") -- allow X apps requiring root to access user space Wayland
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprsunset")
    -- hl.exec_cmd("hyprpm reload -n")

    -- Secret Portal: KDE Wallet
    hl.exec_cmd("/usr/lib/pam_kwallet_init")
    hl.exec_cmd("qdbus6 org.kde.kwalletd6 /modules/kwalletd6 org.kde.KWallet.open kdewallet 0 login")

    hl.exec_cmd("qs -c noctalia-shell -d")

    hl.exec_cmd("udiskie &")
    hl.exec_cmd("warp-taskbar &")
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
        gaps_in     = 3,
        gaps_out    = 6,
        border_size = 0,
        layout      = "dwindle",
    },
})

--------------------
---- DECORATION ----
--------------------

hl.config({
    decoration = {
        rounding         = 7,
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

----------------------------------
---- WINDOW RULES & LAYER RULES ----
----------------------------------

hl.window_rule({
    match = { class = "^(xdg-desktop-portal)$" },
    float = true,
})

hl.window_rule({
    match = { class = "org.freedesktop.impl.portal.desktop.kde" },
    float = true,
    size  = { "monitor_w*.60", "monitor_h*.65" },
})

hl.window_rule({
    match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" },
    float = true,
})

-- DMS windows floating by default (disabled)
-- hl.window_rule({ match = { class = "^(org.quickshell)$" }, float = true })

hl.layer_rule({
    match   = { namespace = "^(quickshell)$" },
    no_anim = true,
})

hl.layer_rule({
    name         = "noctalia",
    match        = { namespace = "noctalia-background-.*$" },
    ignore_alpha = 0.5,
    blur         = true,
    blur_popups  = true,
})

------------------
---- XWAYLAND ----
------------------

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})

-------------------------
---- BASICS KEYBINDS ----
-------------------------

local mainMod = "SUPER"

-- Window control
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.float({ action = "toggle" }))

-- Workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Focus movement
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + H",     hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + J",     hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + K",     hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + L",     hl.dsp.focus({ direction = "r" }))

-- Swap windows
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.swap({ direction = "d" }))
hl.bind(mainMod .. " + SHIFT + H",     hl.dsp.window.swap({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + L",     hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + K",     hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J",     hl.dsp.window.swap({ direction = "d" }))

-- Focus monitor
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.focus({ monitor = "r" }))
hl.bind(mainMod .. " + CTRL + H",     hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + CTRL + J",     hl.dsp.focus({ monitor = "d" }))
hl.bind(mainMod .. " + CTRL + K",     hl.dsp.focus({ monitor = "u" }))
hl.bind(mainMod .. " + CTRL + L",     hl.dsp.focus({ monitor = "r" }))

-- Move window to monitor
hl.bind(mainMod .. " + SHIFT + CTRL + left",  hl.dsp.window.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + CTRL + down",  hl.dsp.window.move({ monitor = "d" }))
hl.bind(mainMod .. " + SHIFT + CTRL + up",    hl.dsp.window.move({ monitor = "u" }))
hl.bind(mainMod .. " + SHIFT + CTRL + right", hl.dsp.window.move({ monitor = "r" }))
hl.bind(mainMod .. " + SHIFT + CTRL + H",     hl.dsp.window.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + CTRL + J",     hl.dsp.window.move({ monitor = "d" }))
hl.bind(mainMod .. " + SHIFT + CTRL + K",     hl.dsp.window.move({ monitor = "u" }))
hl.bind(mainMod .. " + SHIFT + CTRL + L",     hl.dsp.window.move({ monitor = "r" }))

-- Workspace relative cycle
hl.bind(mainMod .. " + Page_Down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + Page_Up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + U",         hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + I",         hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + up",   hl.dsp.window.move({ workspace = "e-1" }))
hl.bind(mainMod .. " + SHIFT + U",    hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + SHIFT + I",    hl.dsp.window.move({ workspace = "e-1" }))

-- Gestures
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Applications
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(term_app))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("~/.config/hypr/scripts/open-default-browser.sh"))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd("~/.config/hypr/scripts/open-default-file-manager.sh"))

-- Mouse actions
hl.bind(mainMod .. " + mouse:272",        hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + CTRL + mouse:272", hl.dsp.window.resize(), { mouse = true })

-- Screenshot
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)" -t ppm - | satty --filename - --output-filename ~/Pictures/Screenshots/Screenshot-$(date '+%Y%m%d-%H:%M:%S').png]]))

-- Noctalia shell IPC binds
local ipc = "qs -c noctalia-shell ipc call"

-- Core binds
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(ipc .. " launcher toggle"))
hl.bind(mainMod .. " + S",     hl.dsp.exec_cmd(ipc .. " controlCenter toggle"))
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd(ipc .. " settings toggle"))

-- Media keys
hl.bind("XF86AudioRaiseVolume",   hl.dsp.exec_cmd(ipc .. " volume increase"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",   hl.dsp.exec_cmd(ipc .. " volume decrease"),   { locked = true, repeating = true })
hl.bind("XF86AudioMute",          hl.dsp.exec_cmd(ipc .. " volume muteOutput"), { locked = true })
hl.bind("XF86MonBrightnessUp",    hl.dsp.exec_cmd(ipc .. " brightness increase"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",  hl.dsp.exec_cmd(ipc .. " brightness decrease"), { locked = true, repeating = true })

hl.bind(mainMod .. " + Escape",   hl.dsp.exec_cmd(ipc .. " sessionMenu toggle"))
hl.bind(mainMod .. " + M",        hl.dsp.exec_cmd(ipc .. " systemMonitor toggle"))
hl.bind(mainMod .. " + Tab",      hl.dsp.exec_cmd(ipc .. " bar toggle"))
hl.bind(mainMod .. " + W",        hl.dsp.exec_cmd(ipc .. " wallpaper random"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(ipc .. " wallpaper toggle"))
hl.bind(mainMod .. " + V",        hl.dsp.exec_cmd(ipc .. " launcher clipboard"))
hl.bind(mainMod .. " + N",        hl.dsp.exec_cmd(ipc .. " notifications toggleHistory"))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd(ipc .. " notifications toggleDND"))

-----------------
---- IMPORTS ----
-----------------

require("conf.plugins.hyprscrolling")
require("conf.windowrules")
require("noctalia.noctalia-colors")
