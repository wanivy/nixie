{
  description = "NixOS configurations for momiji and icho";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mpc-bot = {
      url = "git+ssh://git@github.com/TVRZdev/MPC-bot.git?ref=mpc-bot-golang";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freesm.url = "github:freesmteam/freesmlauncher";
    freshgram.url = "github:ArisoN-ext/freshGram-nix";
    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs-packages.follows = "nixpkgs";
    };
    spicetify = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium-browser = {
      url = "github:0xc000022070/helium-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        home-manager.follows = "home-manager";
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs = inputs @ {nixpkgs, ...}: let
    localPackagesOverlay = final: _prev: {
      localPackages = import ./packages {pkgs = final;};
    };

    commonModules = [
      inputs.disko.nixosModules.disko
      ./modules/common.nix
      {nixpkgs.overlays = [localPackagesOverlay];}
    ];

    mkHost = host:
      nixpkgs.lib.nixosSystem {
        system = host.system;
        specialArgs = {inherit inputs;};
        modules = commonModules ++ host.modules;
      };

    hosts = {
      momiji = import ./hosts/momiji/host.nix {inherit inputs;};
      icho = import ./hosts/icho/host.nix {inherit inputs;};
    };
  in {
    nixosConfigurations = nixpkgs.lib.mapAttrs (_: mkHost) hosts;

    formatter = nixpkgs.lib.genAttrs (nixpkgs.lib.unique (builtins.attrValues (nixpkgs.lib.mapAttrs (_: host: host.system) hosts))) (
      system: nixpkgs.legacyPackages.${system}.alejandra
    );
  };
}
