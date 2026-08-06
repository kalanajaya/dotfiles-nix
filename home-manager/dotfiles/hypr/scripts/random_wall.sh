#!/usr/bin/env bash

WALL_DIR="$HOME/Pictures/Wallpapers"
NEW_WALL=$(find "$WALL_DIR" -type f \( -name "*.jpg" -o -name "*.jpeg" -o -name "*.png" -o -name "*.webp" \) | shuf -n 1)

# Apply with a custom transition effect (outer, wave, wipe, grow, fade)
if [ -n "$NEW_WALL" ]; then
    # 1. Change the wallpaper
    awww img "$NEW_WALL" \
        --transition-type grow \
        --transition-pos top-right \
        --transition-duration 1.5 \
        --transition-fps 60

    # 2. Run Wallust on the randomly selected wallpaper
    wallust run -q "$NEW_WALL"

    # 3. Tell Quickshell to read the new colors
    # Note: Ensure 'toothpick' is the correct config name, or remove the '-c toothpick' part if needed.
    qs -c toothpick ipc call themeService updateColors

    # (Optional) Tell other apps to reload
    # killall -SIGUSR1 kitty # Reload Kitty colors
    # killall -SIGUSR2 waybar # Reload Waybar
fi
