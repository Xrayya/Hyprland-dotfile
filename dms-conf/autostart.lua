-- ==================
-- AUTOSTART (Lua)
-- ==================

hl.on("hyprland.start", function()
    hl.exec_cmd("udiskie &")
    hl.exec_cmd("warp-taskbar &")
end)
