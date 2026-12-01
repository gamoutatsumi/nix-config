{ pkgs, config, ... }: {
  services = {
    colima = {
      enable = true;
      limaHomeDir = "${config.xdg.dataHome}/lima";
      profiles = {
        default = {
          isActive = true;
          isService = true;
          setDockerHost = true;
        };
      };
    };
    gpg-agent = {
      pinentry = {
        package = pkgs.pinentry_mac;
      };
    };
  };
}
