{ den, inputs, ... }: {
  den.aspects.gaming = {
    nixos = { pkgs, ... }: {
      programs.steam = {
        enable = true;
        package = pkgs.steamWithMillennium;
        remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
        dedicatedServer.openFirewall = false; # Open ports for Source Dedicated Server hosting
        # Other general flags if available can be set here.
      };

      programs.gamescope = {
        enable = true;
        capSysNice = true;
      };

      programs.gamemode.enable = true;
      environment.systemPackages = [ pkgs.mangohud ];
    };
  };
}
