{
  config,
  pkgs,
  ...
}: let
  dotfilesDir = "${config.home.homeDirectory}/dotfiles/home-manager/dotfiles";
in {
  imports = [
    ./modules/mpd.nix
    ./modules/terminal.nix
    ./modules/apps.nix
    ./modules/defaults.nix
    ./modules/hyprland.nix
    ./modules/yazi.nix
    ./modules/network.nix
    ./modules/quickshell.nix
    ./modules/dev.nix
    ./modules/desktop.nix
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "ravenousbyte";
  home.homeDirectory = "/home/ravenousbyte";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # User packages are modularized in modules/dev.nix, modules/desktop.nix, etc.
  home.packages = [];

  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.file = {
    # # Building this configuration will create a copy of 'dotfiles/screenrc' in
    # # the Nix store. Activating the configuration will then make '~/.screenrc' a
    # # symlink to the Nix store copy.
    # ".screenrc".source = dotfiles/screenrc;

    # # You can also set the file content immediately.
    # ".gradle/gradle.properties".text = ''
    #   org.gradle.console=verbose
    #   org.gradle.daemon.idletimeout=3600000
    # '';
    ".config/hypr".source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/hypr";
    ".config/nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/nvim";
    ".config/kitty".source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/kitty";
    ".config/waybar".source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/waybar";
    ".config/wallust".source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/wallust";
  };
}
