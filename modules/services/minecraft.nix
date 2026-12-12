{ inputs, ... }: {
  flake.nixosModules.minecraft = { pkgs, ... }: {
    imports = [ inputs.nix-minecraft.nixosModules.minecraft-servers ];
    nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];

    services.minecraft-servers = {
      enable = true;
      eula = true;
      openFirewall = true;

      
      managementSystem.tmux.enable = false;
      managementSystem.systemd-socket.enable = true;

      servers.bunny = {
        enable = true;
        package = pkgs.fabricServers.fabric-26_1_2.override{
          jre_headless =pkgs.openjdk25_headless;
        };
        jvmOpts = "-Xms4G -Xmx6G";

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
  };
}
