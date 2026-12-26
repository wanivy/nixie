# os-nix-config

NixOS flake configurations for desktop systems and VPS hosts.

| Host | Role |
| --- | --- |
| `momiji` | Desktop and gaming workstation |
| `keyaki` | Ryzen/Radeon KDE gaming workstation belonging to [@TVRZ](https://github.com/tvrzdev) |
| `icho 🇵🇱` | VPS in Poland |
| `pawass 🇵🇱` | VPS in Poland belonging to [@NeMarkAdderly](https://github.com/NeMarkAdderly) |
| `sugi` | Example meta-configuration |

## Layout

| Path | Purpose |
| --- | --- |
| `flake.nix` | Inputs and host definitions |
| `hosts/<hostname>/default.nix` | Host entry point |
| `hosts/<hostname>/hardware.nix` | Hardware and filesystems |
| `hosts/<hostname>/modules/` | Host services and features |
| `hosts/<hostname>/home/` | Home Manager configuration for desktop hosts |
| `packages/clientside/` | Shared desktop packages |
| `packages/serverside/` | Shared server packages |
| `hosts/keys.nix` | Public host keys |
| `secrets.nix` | Agenix secret recipients |
