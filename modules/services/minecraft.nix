{...} : {
  flake.nixosModules.minecraft = {...} : {
    services.minecraft-server = {
      enable = true;
      eula = true;
      openFirewall = true; # Opens the port the server is running on (by default 25565 but in this case 43000)
      declarative = true;

      
      serverProperties = {
        server-port = 25565;
        gamemode = 0;
        max-players = 10;
        motd = "welcome to bunny's burrow!!";
        white-list = false;
        allow-cheats = false;
        online-mode = false;
      };
    };
  };
}
