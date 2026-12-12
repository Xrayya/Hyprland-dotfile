-- ----------------------------------------------------- 
-- Hyprscrolling Plugin Config (Lua)
-- ----------------------------------------------------- 

hl.config({
    general = {
        layout = "scrolling",
    },
    scrolling = {
        fullscreen_on_one_column = false,
        column_width = 0.667,
    },
})

-- Unbind navigation keys used by scrolling layout
hl.unbind("SUPER + SHIFT + H")
hl.unbind("SUPER + SHIFT + J")
hl.unbind("SUPER + SHIFT + K")
hl.unbind("SUPER + SHIFT + L")

hl.unbind("SUPER + code:20")
hl.unbind("SUPER + code:21")

-- Column movement and swap
hl.bind("SUPER + code:34", hl.dsp.layout("move -col"))
hl.bind("SUPER + code:35", hl.dsp.layout("move +col"))
hl.bind("SUPER + SHIFT + code:34", hl.dsp.layout("swapcol l"))
hl.bind("SUPER + SHIFT + code:35", hl.dsp.layout("swapcol r"))

-- Move window in direction
hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "d" }))
hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "r" }))

-- Column resizing
hl.bind("SUPER + code:20", hl.dsp.layout("colresize -conf"))
hl.bind("SUPER + code:21", hl.dsp.layout("colresize +conf"))
