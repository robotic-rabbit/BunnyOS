{ inputs, ... }: {
  flake.nixosModules.minecraft = { pkgs, ... }: {
    imports = [ inputs.nix-minecraft.nixosModules.minecraft-servers ];
    nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];

    services.minecraft-servers = {
      enable = true;
      eula = true;
      openFirewall = true;

      servers.bunny = {
        enable = true;
        # Match the version from Step 1 (replace dots with underscores, e.g. fabric-1_21_4 or fabric-26_1_2)
        # Or just use `pkgs.fabricServers.fabric` for the latest version:
        package = pkgs.fabricServers.fabric-1_21_4;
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
