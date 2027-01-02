{
  config,
  lib,
  pkgs,
  ...
}: {
  boot.loader.systemd-boot.enable = lib.mkDefault true;

  environment.systemPackages = with pkgs; [
    (
      if config.networking.hostName == "momiji"
      then btop-cuda
      else btop
    )
    curl
    dix
    dnsutils
    eza
    ethtool
    fastfetch
    git
    htop
    iperf3
    iproute2
    iputils
    mtr
    nano
    netcat-openbsd
    nftables
    openssl
    ouch
    ripgrep
    speedtest-cli
    tcpdump
    traceroute
    vim
    wget
    whois
  ];

  systemd.tmpfiles.rules = lib.optionals config.programs.zsh.enable (
    lib.concatLists (
      lib.mapAttrsToList (
        name: user:
          lib.optional (user.isNormalUser || name == "root")
          "f ${user.home}/.zshrc ${
            if name == "root"
            then "0600"
            else "0644"
          } ${name} ${user.group} - -"
      )
      config.users.users
    )
  );

  i18n = {
    defaultLocale = lib.mkDefault "en_US.UTF-8";
    extraLocaleSettings = lib.mkDefault {
      LC_ADDRESS = "en_US.UTF-8";
      LC_COLLATE = "en_US.UTF-8";
      LC_CTYPE = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MESSAGES = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };
  };

  nix = {
    settings = {
      auto-optimise-store = lib.mkDefault true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };

    gc = {
      automatic = lib.mkDefault true;
      dates = lib.mkDefault "weekly";
      options = lib.mkDefault "--delete-older-than 7d";
    };
  };

  nixpkgs.config.allowUnfree = lib.mkDefault true;

  zramSwap = {
    enable = lib.mkDefault true;
    memoryPercent = lib.mkDefault 25;
  };

  programs = {
    fzf = {
      fuzzyCompletion = true;
      keybindings = true;
    };

    zoxide.enable = true;

    zsh = {
      autosuggestions.enable = true;
      ohMyZsh = {
        enable = lib.mkDefault config.programs.zsh.enable;
        plugins = ["git"];
      };
      shellAliases = {
        egrep = "rg --color=auto --smart-case";
        fgrep = "rg --color=auto --smart-case --fixed-strings";
        grep = "rg --color=auto --smart-case";
        ll = "eza --icons=auto --group-directories-first -lah --git";
        ls = "eza --icons=auto --group-directories-first";
      };
      syntaxHighlighting.enable = true;
    };
  };

  time.timeZone = lib.mkDefault "UTC";
}
