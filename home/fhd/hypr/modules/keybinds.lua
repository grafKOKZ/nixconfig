
        -- keybinds --



local mainMod = "SUPER" -- Sets "Windows" key as main modifier                                               
                                                                                                             
-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more                              
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("kitty"))                                                        
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())                                    
-- closeWindowBind:set_enabled(false)                                                                        
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))                                                                                
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("pcmanfm"))                                                     
hl.bind(mainMod .. " + G", hl.dsp.window.float({ action = "toggle" }))                                       
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("pavucontrol"))                                                   
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("blueman-manager"))                                               
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show drun"))                                                            
--hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())                                                         
--hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only                                
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("firefox"))                                                       
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("prismlauncher"))                                                 
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("discord"))                                                       
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("spotify"))                                                       
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())                                                       
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("pkill waybar; sleep; waybar"))                                   
                                                                                                             
                                                                                                             
-- Move focus with mainMod + arrow keys                                                                      
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))                                         
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))                                        
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))                                           
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))                                         
                                                                                                             
-- Switch workspaces with mainMod + [0-9]                                                                    
-- Move active window to a workspace with mainMod + SHIFT + [0-9]                                            
for i = 1, 10 do                                                                                             
local key = i % 10 -- 10 maps to key 0                                                                       
hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))                                 
hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))                          
end  

hl.bind("SUPER + O", function()                                                                              
  if hl.get_config("general.gaps_out").top == 14 then                                                        
    hl.config({                                                                                              
      general = {                                                                                            
        gaps_in  = 0,                                                                                        
        gaps_out = 0,                                                                                        
      },                                                                                                     
    })                                                                                                       
  else                                                                                                       
    hl.config({                                                                                              
       general = {                                                                                           
         gaps_in  = 7,                                                                                       
         gaps_out = 14,                                                                                      
       },                                                                                                    
    })                                                                                                       
  end                                                                                                        
end) 

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- multimedia keys 
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("F8", hl.dsp.exec_cmd("~/nixconfig/scripts/gsr-clip.sh 30"))
hl.bind("F9", hl.dsp.exec_cmd("~/nixconfig/scripts/gsr-clip.sh full"))
