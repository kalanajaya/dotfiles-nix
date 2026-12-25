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
    qs -c toothpick ipc call themeService updateColors 2>/dev/null || true

    # 4. Live reload applications
    # Terminal (Kitty)
    killall -SIGUSR1 kitty 2>/dev/null || true

    # Hyprland window borders
    hyprctl reload 2>/dev/null || true

    # GTK applications (broadcast theme refresh)
    if command -v gsettings >/dev/null 2>&1; then
        gsettings set org.gnome.desktop.interface color-scheme 'prefer-light' 2>/dev/null
        gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null
    fi

    # KDE / Qt applications (Dolphin, Okular, etc.)
    if command -v plasma-apply-colorscheme >/dev/null 2>&1; then
        kwriteconfig6 --file kdeglobals --group General --key ColorScheme "" 2>/dev/null || true
        plasma-apply-colorscheme Wallust 2>/dev/null || true
    fi
fi
