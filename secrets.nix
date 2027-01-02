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
}
