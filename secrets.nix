let
  keys = import ./hosts/keys.nix;
  recipients = {
    icho = [keys.icho keys.yanville];
  };
in {
  # --- Icho ---
  "secrets/icho/mpc-bot-env.age".publicKeys = recipients.icho;
  "secrets/icho/caddy-cloudflare-env.age".publicKeys = recipients.icho;
}
