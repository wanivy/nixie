{pkgs, ...}: {
  programs = {
    gamescope = {
      enable = true;
      capSysNice = false;
    };
    steam = {
      enable = true;
      extraCompatPackages = with pkgs; [
        proton-ge-bin
        proton-cachyos-bin
      ];
      package = pkgs.steam.override {
        extraLibraries = packages: [
          packages.gamemode.lib
          packages.mangohud
        ];
      };
    };
    gamemode.enable = true;
  };
  users.users.yanville.extraGroups = ["gamemode"];

  environment.systemPackages = with pkgs; [
    protontricks
    winetricks
  ];
}
