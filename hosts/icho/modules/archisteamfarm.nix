{
  config,
  lib,
  pkgs,
  ...
}: let
  hasBotSecrets =
    builtins.pathExists ../../../secrets/icho/asf-steam-login.age
    && builtins.pathExists ../../../secrets/icho/asf-steam-password.age;
  hasIpcSecret = builtins.pathExists ../../../secrets/icho/asf-ipc-password.age;
in {
  age.secrets =
    lib.optionalAttrs hasBotSecrets {
      asf-steam-login = {
        file = ../../../secrets/icho/asf-steam-login.age;
        owner = "archisteamfarm";
        group = "archisteamfarm";
        mode = "0400";
      };

      asf-steam-password = {
        file = ../../../secrets/icho/asf-steam-password.age;
        owner = "archisteamfarm";
        group = "archisteamfarm";
        mode = "0400";
      };
    }
    // lib.optionalAttrs hasIpcSecret {
      asf-ipc-password = {
        file = ../../../secrets/icho/asf-ipc-password.age;
        owner = "archisteamfarm";
        group = "archisteamfarm";
        mode = "0400";
      };
    };

  services.archisteamfarm = {
    enable = true;
    web-ui.enable = true;
    ipcPasswordFile = lib.mkIf hasIpcSecret config.age.secrets.asf-ipc-password.path;

    settings = {
      Statistics = false;
    };

    bots = lib.mkIf hasBotSecrets {
      main = {
        username = "#steamLogin#";
        passwordFile = config.age.secrets.asf-steam-password.path;
      };
    };
  };

  systemd.services.archisteamfarm.preStart = lib.mkIf hasBotSecrets (
    lib.mkAfter ''
      ${lib.getExe pkgs.replace-secret} '#steamLogin#' '${config.age.secrets.asf-steam-login.path}' config/main.json
    ''
  );

  services.caddy.virtualHosts."asf.icho.wanivy.com" = {
    useACMEHost = "wanivy.com";
    extraConfig = ''
      import trusted_only
      reverse_proxy 127.0.0.1:1242
    '';
  };
}
