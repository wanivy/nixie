{inputs}: {
  system = "x86_64-linux";

  modules = [
    inputs.agenix.nixosModules.default
    inputs.mpc-bot.nixosModules.default
    ./default.nix
  ];
}
