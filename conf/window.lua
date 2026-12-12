-- ----------------------------------------------------- 
-- General window layout and colors (Lua)
-- ----------------------------------------------------- 

hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 10,
        border_size = 1,
        col = {
            active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(ffffff40)",
        },
        layout = "hy3",
    },
})
