{ ... } : {
  flake.nixosModules.syncthing = {...} : {
    services.syncthing = {
      enable = true;
      user = "bunny";
      dataDir = "/home/bunny";
      configDir = "/home/bunny/.config/syncthing";
    };
  };
}
