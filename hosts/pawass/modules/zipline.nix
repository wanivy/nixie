{
  config,
  pkgs,
  ...
}: let
in {
  age = {
    identityPaths = ["/var/lib/agenix/pawass-host-key"];
    secrets.zipline-env = {
      file = ../../../secrets/pawass/zipline.env.age;
      owner = "root";
      group = "root";
      mode = "0400";
    };
  };

  services.zipline = {
    enable = true;
    package = pkgs.zipline;
    database.createLocally = true;
    environmentFiles = [config.age.secrets.zipline-env.path];

    settings = {
      CORE_HOSTNAME = "127.0.0.1";
      CORE_PORT = 3000;
      CORE_TRUST_PROXY = "true";
      CORE_TRUSTED_PROXIES = "127.0.0.1,::1";
      CORE_RETURN_HTTPS_URLS = "true";
      CORE_DEFAULT_DOMAIN = "elimy.taiwan1989.xyz";
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/zipline 0700 root root -"
  ];
}
