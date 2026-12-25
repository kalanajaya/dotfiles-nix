{
  pkgs,
  ...
}: {
  # Toothpick / Quickshell System-level integration
  #
  # Note: Bluetooth (BlueZ), NetworkManager, and nm-applet are already
  # configured in your `modules/network.nix`.
  #
  # Add here only system-wide packages or services uniquely required
  # for the shell that aren't already covered in your base system.
  environment.systemPackages = with pkgs; [
    # Kept clean - base services are managed in their respective modules.
  ];
}
