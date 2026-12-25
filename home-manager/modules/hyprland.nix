{
  config,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    hypridle
    hyprlock
    cliphist
    fuzzel
    wl-clipboard
    mpd-mpris
    rofi
    hyprshot
    grim
    slurp
    # Media and Hardware Control Utilities
    wireplumber # Provides 'wpctl' for audio control
    brightnessctl # Controls screen brightness levels
    playerctl # Controls MPRIS media players (like MPD, Spotify)
    pavucontrol

    # Optical Character Recognition (OCR)
    tesseract

    # Dependencies for custom scripts
    xdg-utils # provides xdg-open
  ];

  # programs.waybar = {
  #   enable = true;
  #   systemd = {
  #     enable = true;
  #     targets = ["hyprland-session.target"];
  #   };
  # };

  ##########################################
  #          hypridle
  ##########################################

  # Run hypridle as a systemd service, reading your live ~/.config/hypr/hypridle.conf
  systemd.user.services.hypridle = {
    Unit = {
      Description = "Hyprland idle daemon";
      PartOf = ["graphical-session.target"];
      After = ["graphical-session.target"];
    };
    Service = {
      ExecStart = "${pkgs.hypridle}/bin/hypridle";
      Restart = "on-failure";
    };
    Install = {
      WantedBy = ["graphical-session.target"];
    };
  };
}
