{config, ...}: let
  website = ''
    root * /opt/alpine/html
    request_body {
      max_size 64MB
    }

    header X-Frame-Options ""
    header Content-Security-Policy "frame-ancestors *;"
    header Access-Control-Allow-Origin *
    header Access-Control-Allow-Methods "GET, POST, OPTIONS"

    @html {
      path *.html *.htm /
    }
    header @html {
      Cache-Control "no-cache, no-store, must-revalidate"
      Pragma "no-cache"
      Expires "0"
    }

    @static {
      path *.png *.jpg *.jpeg *.gif *.ico
    }
    header @static {
      Cache-Control "public, max-age=86400"
    }

    @fonts {
      path *.woff *.woff2 *.ttf *.eot *.svg
    }
    header @fonts {
      Cache-Control "public, max-age=604800"
    }

    @phpFiles path *.php

    @pubDirectories path_regexp pubDirectories ^/(?:[^/]+/)*ntwk/pub/(?:(.+)/)?$
    handle @pubDirectories {
      rewrite * /_ntwk-pub-index.php?path={re.pubDirectories.1}
      php_fastcgi unix//run/phpfpm/website.sock
    }

    @pubIndexHelper path /_ntwk-pub-index.php
    handle @pubIndexHelper {
      respond 404
    }

    handle {
      try_files {path} {path}.html {path}.htm
      php_fastcgi @phpFiles unix//run/phpfpm/website.sock {
        try_files {path} =404
      }
      file_server {
        index index.html index.htm
      }
    }

    handle_errors {
      @notFound expression {http.error.status_code} == 404
      rewrite @notFound /404.htm
      file_server {
        index index.html index.htm
      }
    }

    log {
      output file /var/log/caddy/taiwan1989_access.log
    }
  '';
in {
  services.caddy = {
    enable = true;
    globalConfig = ''
      servers {
        trusted_proxies static 173.245.48.0/20 103.21.244.0/22 103.22.200.0/22 103.31.4.0/22 141.101.64.0/18 108.162.192.0/18 190.93.240.0/20 188.114.96.0/20 197.234.240.0/22 198.41.128.0/17 162.158.0.0/15 104.16.0.0/13 104.24.0.0/14 172.64.0.0/13 131.0.72.0/22 2400:cb00::/32 2606:4700::/32 2803:f800::/32 2405:b500::/32 2405:8100::/32 2a06:98c0::/29 2c0f:f248::/32
        client_ip_headers CF-Connecting-IP
      }
    '';

    virtualHosts = {
      "taiwan1989.xyz".extraConfig = website;
      "www.taiwan1989.xyz".extraConfig = website;
      "wcf.taiwan1989.xyz".extraConfig = website;
      "elimy.taiwan1989.xyz".extraConfig = ''
        handle {
          reverse_proxy 127.0.0.1:3000 {
            header_up Host {host}
            header_up X-Real-IP {remote_host}
            header_up X-Forwarded-For {remote_host}
            header_up X-Forwarded-Proto {scheme}
          }
        }
      '';
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/log/caddy 0755 caddy caddy -"
  ];

  systemd.services.caddy.serviceConfig = {
    AmbientCapabilities = ["CAP_NET_BIND_SERVICE"];
    CapabilityBoundingSet = ["CAP_NET_BIND_SERVICE"];
  };

  systemd.services.caddy = {
    wants = ["phpfpm-website.service"];
    after = ["phpfpm-website.service"];
  };
}
