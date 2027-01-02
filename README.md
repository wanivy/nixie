# ❄️ os-nix-config

> the commit history is short because this Nix config used to live in another repo, which no longer exists

| hostname | role |
| --- | --- |
| `momiji` | my desktop and gaming workstation |
| `icho 🇵🇱` | VPS in Poland |
| `sugi` | example meta-config |

#

| path | purpose |
| --- | --- |
| `flake.nix` | inputs and host definitions |
| `hosts/<hostname>/default.nix` | host entry point |
| `hosts/<hostname>/hardware.nix` | hardware and filesystems |
| `hosts/<hostname>/modules/` | system services and features |
| `hosts/<hostname>/home/` | Home Manager configuration for desktop hosts |
| `packages/clientside/` | shared desktop packages |
| `packages/serverside/` | shared server packages |
| `hosts/keys.nix` | public host keys |
| `agenix-rules.nix` | Agenix secret recipients |
