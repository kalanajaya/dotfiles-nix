{pkgs, ...}: {
  services.mysql = {
    enable = true;
    package = pkgs.mariadb; # MariaDB is often preferred, but pkgs.mysql80 works as well
  };
}
