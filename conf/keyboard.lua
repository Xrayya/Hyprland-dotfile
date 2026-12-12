-- ----------------------------------------------------- 
-- Keyboard layout and mouse (Lua)
-- ----------------------------------------------------- 

hl.config({
    input = {
        kb_layout = "us",
        kb_options = "caps:swapescape, altwin:swap_lalt_lwin",
        follow_mouse = 1,
        touchpad = {
            natural_scroll = true,
            scroll_factor  = 0.4,
        },
        sensitivity = 0.1, -- -1.0 - 1.0, 0 means no modification.
    },
})
