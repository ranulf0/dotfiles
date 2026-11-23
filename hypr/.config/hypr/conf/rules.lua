hl.window_rule({
    match = {
        class = "wiremix",
    },
    float = true,
    center = true,
    size = { 700, 800 },
})

hl.window_rule({
    match = {
        class = "firefox",
        title = "^Picture-in-Picture$",
    },
    float = true,
    suppress_event = "maximize",
    focus_on_activate = false,
})
