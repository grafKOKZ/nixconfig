
hl.on("hyprland.start", function ()
   hl.exec_cmd("hyprpaper")
   hl.exec_cmd("waybar")
   hl.exec_cmd("easyeffects --gapplication-service")
   hl.exec_cmd("gpu-screen-recorder -w screen -f 60 -a default_output -r 120 -c mp4 -o ~/Videos/gsr-clips -df yes >> ~/.cache/gsr-replay.log 2>&1")
 end)
