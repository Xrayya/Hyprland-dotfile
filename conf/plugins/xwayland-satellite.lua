-- ----------------------------------------------------- 
-- Xwayland Satellite Plugin Config (Lua)
-- ----------------------------------------------------- 

hl.on("hyprland.start", function()
    hl.exec_cmd("xwayland-satellite")
end)

-- Fix Java apps on Wayland; required for xwayland-satellite to work properly
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
