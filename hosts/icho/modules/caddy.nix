{config, ...}: {
  age.secrets.caddy-cloudflare-env = {
    file = ../../../secrets/icho/caddy-cloudflare-env.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };

  security.acme = {
    acceptTerms = true;
    defaults.email = "yanville@wanivy.com";
    certs."wanivy.com" = {
      domain = "*.wanivy.com";
      extraDomainNames = [
        "wanivy.com"
        "*.icho.wanivy.com"
      ];
      dnsProvider = "cloudflare";
      environmentFile = config.age.secrets.caddy-cloudflare-env.path;
      group = "caddy";
      reloadServices = ["caddy.service"];
    };
  };

  services.caddy = {
    enable = true;
    openFirewall = true;
    extraConfig = ''
      (trusted_only) {
        @blocked {
          not remote_ip 46.34.3.253 2a12:bec4:1821:61f::a 127.0.0.1 ::1
        }
        respond @blocked 403
      }
    '';
    virtualHosts."wanivy.com" = {
      serverAliases = [
        "icho.wanivy.com"
        "*.icho.wanivy.com"
      ];
      useACMEHost = "wanivy.com";
      extraConfig = ''
        respond "ok" 418
      '';
    };
  };
}
