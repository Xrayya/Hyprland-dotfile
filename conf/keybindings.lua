-- ----------------------------------------------------- 
-- Key bindings (Lua)
-- ----------------------------------------------------- 

local mainMod = "SUPER"

hl.bind(mainMod .. " + ALT + F4", hl.dsp.exit())

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + Q",      hl.dsp.window.close())
hl.bind(mainMod .. " + V",      hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd("nautilus"))
hl.bind(mainMod .. " + W",      hl.dsp.exec_cmd("ferdium"))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd("google-chrome-stable"))
hl.bind(mainMod .. " + SPACE",  hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mainMod .. " + P",      hl.dsp.exec_cmd("wl-color-picker clipboard"))

hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = 1 }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen())

-- Brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +2.5%"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 2.5%-"),  { repeating = true })

-- Audio
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +1000"), { repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -1000"), { repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"),  { repeating = true })

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("~/.scripts/grim.sh"))
hl.bind(mainMod .. " + CTRL + Q",  hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("~/.scripts/updatewal-swww.sh"))
hl.bind(mainMod .. " + TAB",       hl.dsp.exec_cmd("pkill -SIGUSR1 '^waybar$'"))

-- Workspaces 1-10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + code:20",         hl.dsp.focus({ workspace = 11 }))
hl.bind(mainMod .. " + SHIFT + code:20", hl.dsp.window.move({ workspace = 11 }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272",        hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + CTRL + mouse:272", hl.dsp.window.resize(), { mouse = true })

hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.resize({ x = 0, y = 100, relative = true }))

hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprctl keyword monitor HDMI-A-1,preferred,auto,1,mirror,eDP-1"))

-- hy3 navigation
hl.bind(mainMod .. " + h", hl.dsp.exec_cmd("hyprctl dispatch hy3:movefocus l"))
hl.bind(mainMod .. " + l", hl.dsp.exec_cmd("hyprctl dispatch hy3:movefocus r"))
hl.bind(mainMod .. " + k", hl.dsp.exec_cmd("hyprctl dispatch hy3:movefocus u"))
hl.bind(mainMod .. " + j", hl.dsp.exec_cmd("hyprctl dispatch hy3:movefocus d"))

hl.bind(mainMod .. " + SHIFT + h", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow l"))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow r"))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow u"))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.exec_cmd("hyprctl dispatch hy3:movewindow d"))

hl.bind(mainMod .. " + code:51",         hl.dsp.exec_cmd("hyprctl dispatch hy3:makegroup v"))
hl.bind(mainMod .. " + SHIFT + code:51", hl.dsp.exec_cmd("hyprctl dispatch hy3:makegroup h"))

hl.bind(mainMod .. " + CTRL + code:51",         hl.dsp.exec_cmd("hyprctl dispatch hy3:setephemeral true"))
hl.bind(mainMod .. " + CTRL + SHIFT + code:51", hl.dsp.exec_cmd("hyprctl dispatch hy3:changegroup opposite"))

hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("hyprctl clients > ~/Documents/hyprland_clients.txt"))
