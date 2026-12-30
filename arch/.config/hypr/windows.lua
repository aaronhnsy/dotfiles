hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "discord-white-border",
    match = {
        class = "^com.discordapp.Discord$"
    },
    border_color = "rgb(ffffff)",
})

hl.window_rule({
    name  = "firefox-float-picture-in-picture",
    match = {
        class = "^firefox$",
        title = "^Picture-in-Picture$"
    },
    float             = true,
    pin               = true,
    keep_aspect_ratio = true,
})

local pinned = {
  ["com.discordapp.Discord"] = "special:discord",
  ["sh.cider.cider"]         = "special:cider",
}

for class, home in pairs(pinned) do
  hl.window_rule({
    match = {
        class = "^" .. class:gsub("%.", "[.]") .. "$"
    },
    workspace = home .. " silent",
  })
end

hl.bind("SUPER + SHIFT + S", function()
  for _, w in ipairs(hl.get_windows()) do
    local home = pinned[w.class]
    if home then
      hl.dispatch(hl.dsp.window.move({ workspace = home, window = w, follow = false }))
    end
  end
end)
