{
  config,
  pkgs,
  ...
}: {
  # Dependencies for quickshell configuration toothpick
  environment.systemPackages = with pkgs; [
    bluez
    dbus
    networkmanagerapplet # <--- This provides nm-connection-editor

    wallust # automatic color generation based on wallpaper
    awww # wallpaper manager
  ];
}
