{pkgs, ...}: {
  boot = {
    supportedFilesystems = ["ntfs-3g"];
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      efi.canTouchEfiVariables = true;
      timeout = 5;
    };
  };

  networking = {
    networkmanager.enable = true;
    firewall.enable = true;
  };

  time.timeZone = "Europe/Warsaw";

  nix = {
    settings = {
      max-jobs = 2;
      cores = 6;
      auto-optimise-store = true;

      trusted-users = ["yanville"];

      extra-substituters = [
        "https://freesmlauncher.cachix.org"
        "https://freshgram-nix.cachix.org"
      ];
      extra-trusted-public-keys = [
        "freesmlauncher.cachix.org-1:hX0BqSt13djXVbhagJ6toEEBA15xxZPWwKGpYksuiQ0="
        "freshgram-nix.cachix.org-1:ecq4K1oaPvsfhbdVsaU8lp6jpCzGID3obEWF2wpfqZE="
      ];

      min-free = 3 * 1024 * 1024 * 1024;
      max-free = 8 * 1024 * 1024 * 1024;
    };

    daemonCPUSchedPolicy = "batch";
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  systemd.services.nix-daemon.serviceConfig = {
    CPUWeight = 50;
    IOWeight = 50;
  };

  zramSwap = {
    enable = true;
    memoryPercent = 25;
  };
  services.fstrim.enable = true;

  programs = {
    mtr.enable = true;
    nix-ld.enable = true;
    nh = {
      enable = true;
      flake = "/home/yanville/nixos";
    };
  };

  environment.systemPackages = with pkgs; [
    pciutils
    usbutils
    lm_sensors
    nwipe
  ];
}
