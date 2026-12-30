{inputs}: {
  system = "x86_64-linux";

  modules = [
    inputs.home-manager.nixosModules.home-manager
    inputs.bootvine.nixosModules.default
    inputs.lanzaboote.nixosModules.lanzaboote
    ./default.nix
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
}
