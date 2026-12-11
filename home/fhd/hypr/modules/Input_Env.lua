        -- INPUT -- 

hl.config({                                                                                      
    input = {                                                                                    
        kb_layout  = "de",                                                                       
        sensitivity = 0,                                                                         
        accel_profile= "flat",                                                                   
        repeat_rate = 25,                                                                        
        repeat_delay = 250,                                                                      
    },                                                                                           
})


        -- Env --

hl.env("XCURSOR_SIZE", "24")                                                                     
hl.env("HYPRCURSOR_SIZE", "24")                                                                  
hl.env("HYPRCURSOR_THEME", "Notwaita-Black")                                                     
hl.env("XCURSOR_THEME", "Notwaita-Black")                                                        
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")                                                        
hl.env("XDG_SESSION_TYPE", "wayland")                                                            
hl.env("XDG_SESSION_DESKTOP", "Hyprland")    
