        -- appearance --

hl.config({                                                                                                  
    general = {                                                                                              
        gaps_in  = 7,                                                                                        
        gaps_out = 14,                                                                                       
                                                                                                             
        border_size = 0,                                                                                     
                                                                                                             
        col = {                                                                                              
            active_border   = { colors = { "#BA68C8", "#AB47BC" }, angle = 45 },                             
            inactive_border   = "#0F0F0F",                                                                   
        },                                                                                                   
                                                                                                             
        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps               
        resize_on_border = true,                                                                             
                                                                                                             
        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on  
        allow_tearing = false,                                                                               
                                                                                                             
        layout = "dwindle",                                                                                  
    },                                                                                                       
                                                                                                             
    decoration = {                                                                                           
        rounding       = 0,                                                                                  
                                                                                                             
        -- Change transparency of focused and unfocused windows                                              
        active_opacity   = 1,                                                                                
        inactive_opacity = 1,                                                                                
                                                                                                             
        blur = {                                                                                             
            enabled   = false,                                                                               
            size      = 4,                                                                                   
            passes    = 2,                                                                                   
            new_optimizations = true,                                                                        
        },                                                                                                   
    },                                                                                                       
                                                                                                             
    animations = {                                                                                           
        enabled = true,                                                                                      
    },                                                                                                       
})        
    
        -- animations --

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })
hl.curve("easeIn",         { type = "bezier", points = { {0.32, 0},    {0.67, 0}    } })
hl.curve("easeOut",        { type = "bezier", points = { {0.33, 1},    {0.68, 1}    } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 3,    bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 3,    bezier = "almostLinear" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 3,    bezier = "easeIn", style = "popin 60%"})
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 3,    bezier = "easeOut"     })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 2,    bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 2,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 2,    bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 2, bezier = "easeInOutCubic",style = "slidefade 20%" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 2, bezier = "easeInOutCubic",style = "slidefade 20%" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 3,    bezier = "easeInOutCubic", style = "fade" })

hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})
