#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
VIDEO="$SCRIPT_DIR/Minecraft_Create_World.mp4" #Get the video route

mpv \
  --fullscreen \
  --no-border \
  --ontop \
  --no-input-default-bindings \
  --no-osc \
  --vf=fade=t=out:st=4:d=1 \
  "$VIDEO"

#To execute: chmod +x ~/MinecraftLoad4Arch/mc_splash.sh

#To configure, go to ~/.config/hypr/hyprland.conf and write:
#exec-once = ~/MinecraftLoadScreen4Arch/mc_splash.sh
#--vf=fade=t=in:st=0:d=1,fade=t=out:st=5:d=1
