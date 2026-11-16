{pkgs, ...}: {
  services.mysql = {
    enable = true;
    package = pkgs.mariadb; # MariaDB is often preferred, but pkgs.mysql80 works as well
  };

  # RIPES simulator and cross compiler
  environment.systemPackages = with pkgs; [
    ripes
    pkgsCross.riscv64-embedded.buildPackages.gcc
    pkgsCross.riscv32-embedded.buildPackages.gcc
    vscode-fhs
    protege-distribution
  ];

  #pre-compiled Linux binaries to just work out of the box
  programs.nix-ld.enable = true;
}
