require("environment")
require("monitors")
require("windows")
require("layers")
require("input")
require("animations")

hl.on("hyprland.start", function()
    hl.exec_cmd("/home/aaronhnsy/.local/share/cargo/bin/wayle panel start")
    hl.exec_cmd("cursor-clip --daemon")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("openrgb --startminimized --config /home/aaronhnsy/.config/OpenRGB")
    hl.exec_cmd("hyprpm reload")
end)

hl.config({
    general    = {
        -- window gaps
        gaps_in  = 4,
        gaps_out = 8,
        -- window borders
        border_size       = 2,
        col               = {
            active_border = {
                colors = {
                    "rgba(33ccffee)",
                    "rgba(00ff99ee)"
                },
                angle = 45
            },
            inactive_border = "rgba(1e1e2eaa)",
        },
        -- window resizing
        resize_on_border     = true,
        hover_icon_on_border = true,
        -- layout
        layout = "scrolling",
    },
    decoration = {
        -- window rounding
        rounding       = 8,
        rounding_power = 4.0,
        -- window opacity
        fullscreen_opacity = 1.0,
        active_opacity     = 1.0,
        inactive_opacity   = 1.0,
        -- window dimming
        dim_modal    = false,
        dim_inactive = false,
        dim_strength = 0.5,
        dim_special  = 0.2,
        dim_around   = 0.4,
        -- window blur
        blur = {
            enabled            = true,
            size               = 2,
            passes             = 3,
            popups             = true,
            popups_ignorealpha = 0.14,
        },
        -- window shadow
        shadow = {
            enabled = false,
        },
    },
    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        force_default_wallpaper  = 0,
    },
    ecosystem = {
        no_update_news      = true,
        no_donation_nag     = true,
        enforce_permissions = false,
    },
    -- layouts
    scrolling = {
        fullscreen_on_one_column = true,
        column_width             = 0.975,
        focus_fit_method         = 0,
        follow_focus             = 1,
        follow_min_visible       = 0.4,
        explicit_column_widths   = "0.3375, 0.4875, 0.6375, 0.975",
        wrap_focus               = true,
        wrap_swapcol             = true,
        direction                = "right",
    },
    plugin = {
        overview = {
           showEmptyWorkspace = false,
           showNewWorkspace   = false,
           exitOnSwitch       = true,
        },
    },
})
