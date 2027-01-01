{
  imports = [
    ./hardware.nix
    ./modules/base.nix
    ./modules/nvidia.nix
    ./modules/power.nix
    ./modules/secure-boot.nix
    ./modules/gnome.nix
    ./modules/pipewire.nix
    ./modules/peripherals.nix
    ./modules/obs.nix
    ./modules/users.nix
    ./modules/gaming.nix
    ./modules/bettbox.nix
    ./modules/localsend.nix
    ./modules/openrgb.nix
    ./modules/transmission.nix
  ];

  networking.hostName = "momiji";
  system.stateVersion = "26.05";
  services.bootvine.enable = true;

  programs.zsh.enable = true;
  programs.zsh.ohMyZsh.theme = "clean";
  programs.zsh.interactiveShellInit = ''
    if [[ $USER == yanville ]]; then
      secret() (EDITOR="''${EDITOR:-nano}" agenix -e "$1" -i "$2")
      alias deploy-icho="nh os switch path:/home/yanville/nixos --hostname icho --target-host icho --elevation-strategy passwordless --ask"
    fi
  '';

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    users.yanville = import ./home;
  };
}
