{...}: {
  services.adguardhome = {
    enable = true;
    openFirewall = false;
    mutableSettings = true;
    settings = {
      http = {
        address = "127.0.0.1:3000";
        doh.insecure_enabled = true;
      };
      dns = {
        bind_hosts = ["0.0.0.0"];
        port = 5353;
        upstream_dns = [
          "https://9.9.9.9/dns-query"
          "https://1.1.1.1/dns-query"
          "https://doh.opendns.com/dns-query"
        ];
        fallback_dns = [];
        bootstrap_dns = [
          "9.9.9.9"
          "1.1.1.1"
          "208.67.222.222"
        ];
      };
      tls = {
        enabled = true;
        server_name = "dns.icho.wanivy.com";
        port_https = 0;
        port_dns_over_tls = 853;
        port_dns_over_quic = 0;
        certificate_path = "/run/credentials/adguardhome.service/cert.pem";
        private_key_path = "/run/credentials/adguardhome.service/key.pem";
      };
    };
  };

  systemd.services.adguardhome = {
    after = ["acme-wanivy.com.service"];
    wants = ["acme-wanivy.com.service"];
    serviceConfig.LoadCredential = [
      "cert.pem:/var/lib/acme/wanivy.com/fullchain.pem"
      "key.pem:/var/lib/acme/wanivy.com/key.pem"
    ];
  };

  security.acme.certs."wanivy.com".reloadServices = ["adguardhome.service"];

  networking.firewall.allowedTCPPorts = [853];

  services.caddy.virtualHosts = {
    "dns.icho.wanivy.com" = {
      useACMEHost = "wanivy.com";
      extraConfig = ''
        handle /dns-query* {
          reverse_proxy 127.0.0.1:3000
        }
        respond 404
      '';
    };

    "adguard.icho.wanivy.com" = {
      useACMEHost = "wanivy.com";
      extraConfig = ''
        import trusted_only
        reverse_proxy 127.0.0.1:3000
      '';
    };
  };
}
