{
  config,
  lib,
  pkgs,
  ...
}: let
  toothpickRepo = "${config.home.homeDirectory}/repos/toothpick";
in {
  # 1. Packages ONLY needed because you are using Toothpick
  # Note: wireplumber, playerctl, brightnessctl, and pavucontrol are already
  # installed in your `modules/hyprland.nix`.
  home.packages = with pkgs; [
    quickshell # The QtQuick Wayland shell engine
    wallust    # Palette generator used by Toothpick's ConfigManager
    awww       # Wayland wallpaper daemon used by Toothpick
  ];

  # 2. Declarative out-of-store symlink to ~/.config/quickshell/toothpick
  home.file.".config/quickshell/toothpick".source =
    config.lib.file.mkOutOfStoreSymlink "${toothpickRepo}/quickshell";

  # 3. Seed initial mutable configuration (~/.config/toothpick/config.json)
  # Toothpick's GUI settings panel saves back to this file, so we do not use
  # home.file."...".text (which would create a read-only /nix/store symlink).
  # This activation script creates it with defaults only if it doesn't already exist.
  home.activation.seedToothpickConfig = lib.hm.dag.entryAfter ["writeBoundary"] ''
    CONFIG_DIR="${config.home.homeDirectory}/.config/toothpick"
    CONFIG_FILE="$CONFIG_DIR/config.json"

    if [ ! -f "$CONFIG_FILE" ]; then
      $DRY_RUN_CMD mkdir -p "$CONFIG_DIR"
      $DRY_RUN_CMD cat << 'EOF' > "$CONFIG_FILE"
    {
      "isAutoColorEnabled": true,
      "barHeight": 42,
      "uiPillHeight": 32,
      "uiFontSize": 13,
      "uiIconSize": 18,
      "barStyle": "floating",
      "barSeparateSections": false,
      "barMarginTop": 8,
      "barMarginHorizontal": 12,
      "barRadius": 12
    }
    EOF
      echo "Seeded initial Toothpick configuration at $CONFIG_FILE"
    fi
  '';

  # 4. Autostart Quickshell as a systemd user service on graphical login
  systemd.user.services.quickshell = {
    Unit = {
      Description = "Quickshell desktop shell";
      PartOf = ["graphical-session.target"];
      After = ["graphical-session.target"];
    };
    Service = {
      ExecStart = "${pkgs.quickshell}/bin/quickshell -c toothpick";
      Restart = "on-failure";
    };
    Install = {
      WantedBy = ["graphical-session.target"];
    };
  };
}
