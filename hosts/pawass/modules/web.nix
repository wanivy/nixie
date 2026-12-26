{pkgs, ...}: let
  documentRoot = "/opt/alpine/html";
  pubIndexScript = pkgs.writeText "ntwk-pub-index.php" ''
    <?php
    declare(strict_types=1);

    header('Content-Type: application/json; charset=utf-8');
    header('Access-Control-Allow-Origin: *');
    header('Access-Control-Allow-Methods: GET, HEAD, OPTIONS');

    if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
        http_response_code(204);
        exit;
    }

    if ($_SERVER['REQUEST_METHOD'] !== 'GET' && $_SERVER['REQUEST_METHOD'] !== 'HEAD') {
        http_response_code(405);
        exit;
    }

    $root = realpath('/opt/alpine/html/ntwk/pub');
    $relativePath = $_GET['path'] ?? "";

    if ($root === false || !is_string($relativePath) || str_contains($relativePath, "\0")) {
        http_response_code(404);
        echo '[]';
        exit;
    }

    $relativePath = trim(str_replace('\\', '/', $relativePath), '/');
    $directory = realpath($root . ($relativePath === "" ? "" : '/' . $relativePath));

    if (
        $directory === false
        || ($directory !== $root && !str_starts_with($directory, $root . DIRECTORY_SEPARATOR))
        || !is_dir($directory)
    ) {
        http_response_code(404);
        echo '[]';
        exit;
    }

    $entries = [];
    foreach (new DirectoryIterator($directory) as $entry) {
        if ($entry->isDot()) {
            continue;
        }

        $path = $entry->getPathname();
        $resolvedPath = realpath($path);
        if ($resolvedPath === false || ($resolvedPath !== $root && !str_starts_with($resolvedPath, $root . DIRECTORY_SEPARATOR))) {
            continue;
        }

        $item = [
            'name' => $entry->getFilename(),
            'type' => is_dir($path) ? 'directory' : 'file',
            'mtime' => gmdate('D, d M Y H:i:s \\G\\M\\T', (int) filemtime($path)),
        ];

        if (!is_dir($path)) {
            $item['size'] = (int) filesize($path);
        }

        $entries[] = $item;
    }

    echo json_encode($entries, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE | JSON_THROW_ON_ERROR);
  '';
in {
  services.phpfpm.pools.website = {
    user = "caddy";
    group = "caddy";
    phpOptions = {
      log_errors = "On";
      error_reporting = "E_ALL";
      display_errors = "Off";
      display_startup_errors = "Off";
      error_log = "/proc/self/fd/2";
      upload_max_filesize = "64M";
      post_max_size = "64M";
      memory_limit = "256M";
      max_execution_time = "300";
      max_input_time = "300";
      "opcache.enable" = "1";
    };
    settings = {
      "pm" = "ondemand";
      "pm.max_children" = "8";
      "pm.process_idle_timeout" = "10s";
      "listen.owner" = "caddy";
      "listen.group" = "caddy";
      "catch_workers_output" = "yes";
    };
    phpEnv.PATH = "${pkgs.ffmpeg}/bin:/run/current-system/sw/bin";
  };

  systemd.tmpfiles.rules = [
    "d /opt/alpine 0755 root root -"
    "d /opt/alpine/html 0755 root caddy -"
    "L+ /opt/alpine/html/_ntwk-pub-index.php - - - - ${pubIndexScript}"
  ];

  systemd.services.pawass-web-permissions = {
    description = "Set write permissions for website uploads";
    wantedBy = ["multi-user.target"];
    before = ["phpfpm-website.service"];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      if [ -d ${documentRoot}/ntwk/pub ]; then
        ${pkgs.findutils}/bin/find ${documentRoot}/ntwk/pub \( -type d -o -type f \) -exec ${pkgs.coreutils}/bin/chgrp caddy {} +
        ${pkgs.findutils}/bin/find ${documentRoot}/ntwk/pub -type d -exec ${pkgs.coreutils}/bin/chmod g+rwx {} +
        ${pkgs.findutils}/bin/find ${documentRoot}/ntwk/pub -type f -exec ${pkgs.coreutils}/bin/chmod g+rw {} +
      fi
    '';
  };

  systemd.services.phpfpm-website = {
    requires = ["pawass-web-permissions.service"];
    after = ["pawass-web-permissions.service"];
  };
}
