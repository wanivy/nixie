let
  keys = import ./hosts/keys.nix;
  ichoSecret = {
    publicKeys = with keys; [icho yanville];
    armor = true;
  };
in {
  # --- Icho: Web / Caddy ---
  "secrets/icho/caddy-cloudflare-env.age" = ichoSecret;

  # --- Icho: Remote / RustDesk ---
  "secrets/icho/rustdesk-key.age" = ichoSecret;

  # --- Icho: Bots / MPC-bot ---
  "secrets/icho/mpc-bot-env.age" = ichoSecret;

  # --- Icho: Gaming / ArchiSteamFarm ---
  "secrets/icho/asf-steam-login.age" = ichoSecret;
  "secrets/icho/asf-steam-password.age" = ichoSecret;
  "secrets/icho/asf-ipc-password.age" = ichoSecret;
}
