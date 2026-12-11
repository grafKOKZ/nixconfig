        -- extrabinds --

hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true }) 
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

        -- monitor --

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60Hz",
    position = "0x0",
    scale    = 1,
    vrr = 0,
})

        -- autostart --

hl.on("hyprland.start", function ()                                                                                                                
    hl.exec_cmd("hyprpaper")                                                                 
    hl.exec_cmd("waybar")
    hl.exec_cmd("easyeffects --gapplication-service")
 end)
