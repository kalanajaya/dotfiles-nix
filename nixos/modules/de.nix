{pkgs, ...}: {
  ################################################################################
  #######################    KDE     #############################################
  ################################################################################

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  ################################################################################
  #######################    Hyprland     ########################################
  ################################################################################

  # Enable Hyprland Core Backend (Automagically adds xdg-desktop-portal-hyprland)
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Optional, hint Electron apps to use Wayland:
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Consolidated XDG Desktop Portals
  xdg.portal = {
    enable = true;
    config = {
      hyprland = {
        default = [
          "hyprland"
          "kde"
        ];
      };
    };
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
    ];
  };
}
