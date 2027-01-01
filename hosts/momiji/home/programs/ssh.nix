{config, ...}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = ["~/.ssh/config.local"];
    settings = {
      "icho icho.wanivy.com" = {
        HostName = "icho.wanivy.com";
        User = "yanville";
        AddressFamily = "inet";
        IdentityFile = "${config.home.homeDirectory}/.ssh/id_ed25519";
        IdentitiesOnly = true;
      };
      "*" = {
        AddKeysToAgent = "yes";
        IdentitiesOnly = true;
        IdentityFile = "${config.home.homeDirectory}/.ssh/id_ed25519";
        ControlMaster = "auto";
        ControlPath = "~/.ssh/master-%C";
        ControlPersist = "5m";
        ServerAliveInterval = 60;
        ServerAliveCountMax = 3;
      };
    };
  };
}
