{pkgs, ...}: {
  # --- Steam & Gamescope ---
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  # --- Gaming Packages & Compatibility Layers ---
  environment.systemPackages = with pkgs; [
    # Platforms & Launchers
    (lutris.override {
      extraPkgs = p: [
        p.vulkan-tools
        p.vulkan-loader
        p.vulkan-validation-layers
        p.mesa-demos
        p.pciutils
        p.libva
      ];
    })
    protonup-qt # Download Proton-GE / Wine-GE layers

    # Performance Monitoring & Overlay
    mangohud
    goverlay
    vulkan-tools

    # Windows / Wine Layer
    wineWow64Packages.stable
    winetricks
  ];
}

