#!/bin/bash
<<comment
Minecraft Load Screen Installer for Arch Linux

created by:

▄▖  ▜   ▌    ▌    ▄▖  ▗       
▌ ▀▌▐ ▀▌▙▘  ▛▌█▌  ▌▌▛▘▜▘▛▌▛▘▀▌
▙▖█▌▐▖█▌▛▖  ▙▌▙▖  ▛▌▄▌▐▖▙▌▌ █▌

github: https://github.com/elcalak/

comment

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[OK]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd ) #Get the script route

echo -e "${BLUE}"
cat << "EOF"
▖  ▖▘          ▐▘▗ ▖      ▌▄▖          ▖▖▄▖    ▌ 
▛▖▞▌▌▛▌█▌▛▘▛▘▀▌▜▘▜▘▌ ▛▌▀▌▛▌▚ ▛▘▛▘█▌█▌▛▌▙▌▌▌▛▘▛▘▛▌
▌▝ ▌▌▌▌▙▖▙▖▌ █▌▐ ▐▖▙▖▙▌█▌▙▌▄▌▙▖▌ ▙▖▙▖▌▌ ▌▛▌▌ ▙▖▌▌
EOF
echo -e "${NC}"

echo -e "${GREEN}Welcome to the Minecraft Load Screen Installer for Arch Linux!${NC}"
echo -e "${BLUE}This script will set up a custom Minecraft loading screen using mpv and Hyprland.${NC}"
echo -e "${BLUE}Created by Calak de Astora. GitHub: https://github.com/elcalak/Minecraft-World-Load-Screen-4-Arch${NC}"

# Script for create the folder
FOLDER="$HOME/MinecraftLoadScreen4Arch"

if [ ! -d "$FOLDER" ]; then
    mkdir -p "$FOLDER"
    log_success "Path '$FOLDER' created successfully."
else
    log_info "Path '$FOLDER' already exists."
fi

# Function to handle file copying
install_file() {
    local src="$1"
    local dest="$2"
    if [ ! -f "$dest" ]; then
        if [ -f "$src" ]; then
            cp "$src" "$dest"
            log_success "File '$dest' copied successfully."
        else
            log_error "Source file '$src' not found."
            return 1
        fi
    else
        log_info "File '$dest' already exists."
    fi
}

# Install files
install_file "$SCRIPT_DIR/Minecraft_Create_World.mp4" "$FOLDER/Minecraft_Create_World.mp4"
install_file "$SCRIPT_DIR/mc_splash.sh" "$FOLDER/mc_splash.sh"
chmod +x "$FOLDER/mc_splash.sh"

# Script to modify the hyprland.conf
HYPRLAND_CONF="$HOME/.config/hypr/hyprland.conf"
EXEC_LINE="exec-once = $FOLDER/mc_splash.sh"

if [ -f "$HYPRLAND_CONF" ]; then
    if ! grep -q "mc_splash.sh" "$HYPRLAND_CONF"; then
        echo "$EXEC_LINE" >> "$HYPRLAND_CONF"
        log_success "Line added to '$HYPRLAND_CONF' successfully."
    else
        log_info "Line already exists in '$HYPRLAND_CONF'."
    fi
else
    log_error "File '$HYPRLAND_CONF' does not exist."
fi

log_success "Installation completed successfully."
echo -ne "${BLUE}Do you want to reboot now? (y/n): ${NC}"
read -r REBOOT_CHOICE

if [[ "$REBOOT_CHOICE" =~ ^[Yy]$ ]]; then
    log_info "Rebooting..."
    reboot
fi