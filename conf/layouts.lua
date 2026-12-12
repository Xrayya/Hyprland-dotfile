-- ----------------------------------------------------- 
-- Layouts (Lua)
-- ----------------------------------------------------- 

hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})
