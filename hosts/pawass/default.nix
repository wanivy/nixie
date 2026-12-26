{pkgs, ...}: let
  keys = import ../keys.nix;
in {
  imports = [
    ./hardware.nix
    ./networking.nix
    ./modules/zipline.nix
    ./modules/caddy
    ./modules/web.nix
  ];

  boot.loader = {
    grub = {
      enable = true;
      efiSupport = false;
    };

    systemd-boot.enable = false;
    efi.canTouchEfiVariables = false;
  };

  networking.hostName = "pawass";

  i18n.defaultLocale = "C.UTF-8";

  users = {
    mutableUsers = false;
    users.root = {
      hashedPassword = "$y$j9T$.8090qVZPCnP4lMpHrYvI/$ky3wRK0oBS2j.6VoCBwxJEvHcM6WxCZ.vlijy.IslU3";
      openssh.authorizedKeys.keys = [
        keys.yanville
      ];
      shell = pkgs.zsh;
    };
  };

  programs.zsh.enable = true;
  programs.zsh.ohMyZsh.theme = "clean";

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      KbdInteractiveAuthentication = false;
      PasswordAuthentication = true;
      PermitRootLogin = "yes";
      PubkeyAuthentication = true;
      X11Forwarding = false;
    };
  };

  services.qemuGuest.enable = true;
  services.fstrim.enable = true;

  system.stateVersion = "26.05";
}
