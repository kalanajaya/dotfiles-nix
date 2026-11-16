{pkgs, ...}: {
  home.packages = with pkgs; [
    # --- Internet & Communication ---
    librewolf-bin
    discord
    qbittorrent

    # --- Productivity & Office ---
    obsidian
    onlyoffice-desktopeditors
    xournalpp
    gnome-clocks

    # --- Multimedia & Creative ---
    vlc
    audacity
    handbrake
    kdePackages.kdenlive
    krita
    aseprite
    godot_4

    # --- Archiving & Utilities ---
    kdePackages.ark
    unrar
    fastfetch
    (btop.override {cudaSupport = true;})
  ];
}

