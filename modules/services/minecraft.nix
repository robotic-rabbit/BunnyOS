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
        jvmOpts = builtins.concatStringsSep " " [
          "-Xms6G" "-Xmx6G"
          "-XX:+UseG1GC"
          "-XX:+ParallelRefProcEnabled"
          "-XX:MaxGCPauseMillis=200"
          "-XX:+UnlockExperimentalVMOptions"
          "-XX:+DisableExplicitGC"
          "-XX:+AlwaysPreTouch"
          "-XX:G1NewSizePercent=30"
          "-XX:G1MaxNewSizePercent=40"
          "-XX:G1HeapRegionSize=8M"
          "-XX:G1ReservePercent=20"
          "-XX:G1HeapWastePercent=5"
          "-XX:G1MixedGCCountTarget=4"
          "-XX:InitiatingHeapOccupancyPercent=15"
          "-XX:G1MixedGCLiveThresholdPercent=90"
          "-XX:G1RSetUpdatingPauseTimePercent=5"
          "-XX:SurvivorRatio=32"
          "-XX:+PerfDisableSharedMem"
          "-XX:MaxTenuringThreshold=1"
          "-XX:+UseCompactObjectHeaders"
        ];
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
