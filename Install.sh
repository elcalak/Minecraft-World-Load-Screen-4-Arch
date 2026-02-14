#!/bin/bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd ) #Get the script route

# Script for create the folder
FOLDER="$HOME/MinecraftLoadScreen4Arch"

if [ ! -d "$FOLDER" ]; then
    mkdir -p "$FOLDER"
    echo "Path '$FOLDER' created successfully."
else
    echo "Path '$FOLDER' already exists."
fi

# Script for copy the video
SOURCE="$SCRIPT_DIR/Minecraft_Create_World.mp4"

DESTINATION="$FOLDER/Minecraft_Create_World.mp4"

if [ ! -f "$DESTINATION" ]; then
    cp "$SOURCE" "$DESTINATION"
    echo "File '$DESTINATION' copied successfully."
else
    echo "File '$DESTINATION' already exists."
fi

# Script for copy the splash screen
SOURCE_SPLASH="$SCRIPT_DIR/mc_splash.sh"

DESTINATION_SPLASH="$FOLDER/mc_splash.sh"

if [ ! -f "$DESTINATION_SPLASH" ]; then
    cp "$SOURCE_SPLASH" "$DESTINATION_SPLASH"
    echo "File '$DESTINATION_SPLASH' copied successfully."
else
    echo "File '$DESTINATION_SPLASH' already exists."
fi

# Script to modify the hyprland.conf
HYPRLAND_CONF="$HOME/.config/hypr/hyprland.conf"
EXEC_LINE="exec-once = sh $FOLDER/mc_splash.sh"

if [ -f "$HYPRLAND_CONF" ]; then
    if ! grep -qF "$EXEC_LINE" "$HYPRLAND_CONF"; then
        echo "$EXEC_LINE" >> "$HYPRLAND_CONF"
        echo "Line added to '$HYPRLAND_CONF' successfully."
    else
        echo "Line already exists in '$HYPRLAND_CONF'."
    fi
else
    echo "File '$HYPRLAND_CONF' does not exist."
fi

echo "Installation completed successfully."
echo "Do you want to reboot now? (y/n)"
read -r REBOOT_CHOICE

if [ "$REBOOT_CHOICE" == "y" ]; then
    echo "Rebooting..."
    reboot
fi