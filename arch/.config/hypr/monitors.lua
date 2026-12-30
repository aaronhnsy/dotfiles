hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@165.0",
    position = "1920x0",
    scale    = 1,
    bitdepth = 10,
})
hl.workspace_rule({ monitor = "DP-1", workspace = "6", default = true })
hl.workspace_rule({ monitor = "DP-1", workspace = "7"  })
hl.workspace_rule({ monitor = "DP-1", workspace = "8"  })
hl.workspace_rule({ monitor = "DP-1", workspace = "9"  })
hl.workspace_rule({ monitor = "DP-1", workspace = "10" })

hl.monitor({
    output   = "DP-2",
    mode     = "1920x1080@165.0",
    position = "0x180",
    scale    = 1,
    bitdepth = 10,
})
hl.workspace_rule({ monitor = "DP-2", workspace = "1", default = true })
hl.workspace_rule({ monitor = "DP-2", workspace = "2"  })
hl.workspace_rule({ monitor = "DP-2", workspace = "3"  })
hl.workspace_rule({ monitor = "DP-2", workspace = "4"  })
hl.workspace_rule({ monitor = "DP-2", workspace = "5"  })
