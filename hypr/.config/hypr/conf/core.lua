hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "intl",
        kb_options = "lv3:ralt_alt,caps:escape",
        follow_mouse = 1,

        touchpad = {
            natural_scroll = true,
        },
    },

    cursor = {
        no_warps = true,
    },

    general = {
        gaps_in = 10,
        gaps_out = 10,
        layout = "dwindle",
        border_size = 1,
    },

    dwindle = {
        preserve_split = true,
        force_split = 2,
    },

    decoration = {
        rounding = 11,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
          enabled = false,
          range = 8,
          render_power = 2,
        },

        blur = {
            enabled = false,
            size = 8,
            passes = 2,
            new_optimizations = true,
        },
    },

    misc = {
        focus_on_activate = true,
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})
