{
  description = "NixOS configurations for momiji, keyaki, icho and pawass";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-stable.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nix-flatpak.url = "github:gmodena/nix-flatpak/v0.8.0";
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
    arion = {
      url = "github:hercules-ci/arion";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mpc-bot = {
      url = "git+ssh://git@github.com/TVRZdev/MPC-bot.git?ref=mpc-bot-golang";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freesm = {
      url = "github:freesmteam/freesmlauncher";
    };
    freshgram = {
      url = "github:ArisoN-ext/freshGram-nix";
    };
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

  outputs = inputs @ {
    nixpkgs,
    nixpkgs-stable,
    ...
  }: let
    hostSystems = {
      momiji = "x86_64-linux";
      keyaki = "x86_64-linux";
      icho = "x86_64-linux";
      pawass = "x86_64-linux";
    };
    supportedSystems = nixpkgs.lib.unique (builtins.attrValues hostSystems);
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

    unstableOverlay = final: _prev: {
      unstable = import nixpkgs {
        system = final.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    };
    localPackagesOverlay = final: _prev: {
      localPackages = import ./packages {pkgs = final;};
    };

    commonModules = [
      inputs.disko.nixosModules.disko
      ./modules/common.nix
      {nixpkgs.overlays = [unstableOverlay localPackagesOverlay];}
    ];

    mkNixosSystem = {
      modules,
      nixpkgsSource ? nixpkgs,
      specialArgs ? {},
      system,
    }:
      nixpkgsSource.lib.nixosSystem {
        inherit specialArgs system;
        modules = commonModules ++ modules;
      };
  in {
    nixosConfigurations = {
      momiji = mkNixosSystem {
        nixpkgsSource = nixpkgs;
        system = hostSystems.momiji;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs;};
        };
        modules = [
          inputs.home-manager.nixosModules.home-manager
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.bootvine.nixosModules.default
          inputs.lanzaboote.nixosModules.lanzaboote
          ./hosts/momiji
          {
            home-manager = {
              sharedModules = [
                inputs.zen-browser.homeModules.beta
                inputs.spicetify.homeManagerModules.spicetify
                inputs.nixcord.homeModules.nixcord
                inputs.helium-browser.homeModules.default
              ];
              extraSpecialArgs = {
                inherit (inputs) agenix freesm freshgram spicetify;
              };
            };
          }
        ];
      };

      keyaki = mkNixosSystem {
        nixpkgsSource = nixpkgs;
        system = hostSystems.keyaki;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs;};
        };
        modules = [
          inputs.home-manager.nixosModules.home-manager
          inputs.nix-flatpak.nixosModules.nix-flatpak
          inputs.bootvine.nixosModules.default
          ./hosts/keyaki
          {
            home-manager = {
              sharedModules = [
                inputs.zen-browser.homeModules.beta
                inputs.spicetify.homeManagerModules.spicetify
                inputs.nixcord.homeModules.nixcord
              ];
              extraSpecialArgs = {
                inherit (inputs) freesm spicetify;
              };
            };
          }
        ];
      };

      icho = mkNixosSystem {
        nixpkgsSource = nixpkgs-stable;
        system = hostSystems.icho;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs-stable;};
        };
        modules = [
          inputs.agenix.nixosModules.default
          inputs.mpc-bot.nixosModules.default
          ./hosts/icho
        ];
      };

      pawass = mkNixosSystem {
        nixpkgsSource = nixpkgs-stable;
        system = hostSystems.pawass;
        specialArgs = {
          inputs = inputs // {nixpkgs = nixpkgs-stable;};
        };
        modules = [
          inputs.agenix.nixosModules.default
          inputs.arion.nixosModules.arion
          ./hosts/pawass
        ];
      };
    };

    formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.alejandra);
  };
}
