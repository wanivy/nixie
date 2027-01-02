{pkgs, ...}: let
  keys = import ../keys.nix;
in {
  imports = [
    ./hardware.nix
    ./networking.nix
    ./modules/adguardhome.nix
    ./modules/archisteamfarm.nix
    ./modules/beszel.nix
    ./modules/caddy.nix
    ./modules/mpc-bot.nix
    ./modules/mariadb.nix
    ./modules/postgresql.nix
    ./modules/rustdesk.nix
  ];

  boot.loader = {
    grub = {
      enable = true;
      efiSupport = false;
    };

    systemd-boot.enable = false;
    efi.canTouchEfiVariables = false;
  };

  networking.hostName = "icho";

  i18n.defaultLocale = "C.UTF-8";

  users.users.yanville = {
    isNormalUser = true;
    extraGroups = ["wheel"];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [keys.yanville];
  };

  programs.zsh.enable = true;

  programs.zsh.ohMyZsh.theme = "clean";

  security.sudo.wheelNeedsPassword = false;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      KbdInteractiveAuthentication = false;
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      X11Forwarding = false;
    };
  };

  services.qemuGuest.enable = true;
  services.fstrim.enable = true;
  services.iperf3 = {
    enable = true;
    openFirewall = true;
  };

  nix.settings = {
    trusted-users = ["yanville"];
  };

  system.stateVersion = "26.11";
}
