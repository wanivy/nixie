{...}: {
  services.beszel.hub = {
    enable = true;
    host = "127.0.0.1";
    port = 8090;
  };

  services.beszel.agent = {
    enable = true;
    environment = {
      LISTEN = "127.0.0.1:45876";
      KEY = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIESDjSWuocSKvGZ+X6GjRX4Oo3pIlf872HTpDIrnV9Pt";
    };
  };

  services.caddy.virtualHosts."beszel.icho.wanivy.com" = {
    useACMEHost = "wanivy.com";
    extraConfig = ''
      import trusted_only
      reverse_proxy 127.0.0.1:8090
    '';
  };
}
