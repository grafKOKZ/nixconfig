        -- window rules --

local suppressMaximizeRule = hl.window_rule({                                                                
    -- Ignore maximize requests from all apps. You'll probably like this.                                    
    name  = "suppress-maximize-events",                                                                      
    match = { class = ".*" },                                                                                
                                                                                                             
    suppress_event = "maximize",                                                                             
})                                                                                                           
-- suppressMaximizeRule:set_enabled(false)                                                                   
                                                                                                             
hl.window_rule({                                                                                             
    -- Fix some dragging issues with XWayland                                                                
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

--persistent workspaces
--for i = 1, 5 do
--hl.workspace_rule({ workspace = i , persistent= true })
--end

hl.window_rule({
    name = "Center blueman",
    match = { class = "blueman-manager" },

    center = true,
    float = true,
    size = {1300, 800},
})

hl.window_rule({
    name = "Center volume control",
    match = { class = "org.pulseaudio.pavucontrol" },

    float = true,
    center = true,
    size = {1300, 800},
})

hl.layer_rule({
  match = { namespace = "swaync-control-center" },
  animation = "fade" -- Options: "slide right", "slide left", "popin", "fade", etc.
})

-- Rofi: floating + Popin-Animation beim Öffnen
hl.window_rule({
    name      = "rofi-popin",
    match     = { class = "^rofi$" },
    float     = true,
    animation = "popin",
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

--[[
hl.window_rule({
    match = { class = "^org.prismlauncher.PrismLauncher$" },
    workspace = 1,
})
hl.window_rule({
    match = { class = "^Spotify$" },
    workspace = 2,
})
hl.window_rule({
    match = { class = "^discord$" },
    workspace = 3,
})
hl.window_rule({
    match = { class = "^firefox$" },
    workspace = 4,
})
hl.window_rule({
    match = { class = "^kitty$" },
    workspace = 5,
})
hl.window_rule({
    match = { class = "^steam$" },
    workspace = 6,
})
hl.window_rule({
    match = { class = "^vlc$" },
    workspace = 7,
})
hl.window_rule({
    match = { class = "^pcmanfm$" },
    workspace = 8,
})
hl.window_rule({
    match = { class = "^com.github.PintaProject.Pinta$" },
    workspace = 9,
})
]]
