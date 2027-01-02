{
  config,
  pkgs,
  ...
}: let
  installKey = suffix: ''
    ${pkgs.coreutils}/bin/install -m 0600 "$CREDENTIALS_DIRECTORY/id_ed25519" "/var/lib/rustdesk/id_ed25519.${suffix}.tmp"
    ${pkgs.coreutils}/bin/mv -f "/var/lib/rustdesk/id_ed25519.${suffix}.tmp" /var/lib/rustdesk/id_ed25519
  '';
in {
  age.secrets.rustdesk-key = {
    file = ../../../secrets/icho/rustdesk-key.age;
    mode = "0400";
  };

  services.rustdesk-server = {
    enable = true;
    openFirewall = true;

    signal = {
      enable = true;
      relayHosts = ["rustdesk.icho.wanivy.com"];
      extraArgs = ["-k" "_"];
    };

    relay = {
      enable = true;
      extraArgs = ["-k" "_"];
    };
  };

  systemd.services.rustdesk-signal = {
    preStart = installKey "signal";
    serviceConfig.LoadCredential = [
      "id_ed25519:${config.age.secrets.rustdesk-key.path}"
    ];
  };

  systemd.services.rustdesk-relay = {
    preStart = installKey "relay";
    serviceConfig.LoadCredential = [
      "id_ed25519:${config.age.secrets.rustdesk-key.path}"
    ];
  };
}
