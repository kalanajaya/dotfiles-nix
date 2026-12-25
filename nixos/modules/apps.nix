{
  config,
  pkgs,
  ...
}: {
  # Allow unfree packages and explicitly sign off on the standard Google Android SDK licenses
  nixpkgs.config = {
    allowUnfree = true;
    android_sdk.accept_license = true;

    permittedInsecurePackages = [
      "librewolf-bin-151.0.1-2"
      "librewolf-bin-unwrapped-151.0.1-2"
    ];
  };

  # Enable appimage support
  programs.appimage.enable = true;

  # Core system-level utilities (User GUI apps & dev tools live in Home Manager)
  environment.systemPackages = with pkgs; [
    asusctl # Command-line tool for ASUS features
    hyprlauncher
    wl-clipboard # System-wide clipboard provider
  ];

  # --- LOCAL SEARXNG INSTANCE ---

  # 1. Automate the generation and hardening of the secret file
  system.activationScripts.searxng-secret = {
    text = ''
      if [ ! -f /var/lib/secrets/searxng.env ]; then
        ${pkgs.coreutils}/bin/mkdir -p /var/lib/secrets
        echo "SEARXNG_SECRET_KEY=$(${pkgs.openssl}/bin/openssl rand -hex 32)" > /var/lib/secrets/searxng.env
        ${pkgs.coreutils}/bin/chmod 600 /var/lib/secrets/searxng.env
      fi
    '';
  };
  services.searx = {
    enable = true;
    environmentFile = "/var/lib/secrets/searxng.env";
    package = pkgs.searxng;
    settings = {
      server = {
        port = 8888;
        bind_address = "127.0.0.1";
        secret_key = "@SEARXNG_SECRET_KEY@";
      };
      ui = {
        theme = "oscar";
      };
    };
  };

  # Ollama

  #services.ollama = {
  # enable = true;
  # package = pkgs.ollama-cuda; # Forced GPU acceleration
  # loadModels = [
  #  "qwen3.5:9b" # Swap to the 3.5 agent-native generation
  # ];
  # environmentVariables = {
  #   CUDA_CACHE_PATH = "/var/lib/ollama/.nv";
  # };
  #};
}
