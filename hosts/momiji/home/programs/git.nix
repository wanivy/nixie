{
  config,
  pkgs,
  ...
}: let
  email = "yanville@wanivy.com";
  keys = import ../../../keys.nix;
  publicKey = keys.yanville;
in {
  home.file.".ssh/id_ed25519.pub".text = "${publicKey}\n";

  programs.git = {
    enable = true;
    package = null;
    signing = {
      format = "ssh";
      key = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
      signByDefault = true;
    };
    settings = {
      user = {
        name = "wanivy";
        inherit email;
      };
      gpg.ssh.allowedSignersFile = toString (pkgs.writeText "git-allowed-signers" "${email} ${publicKey}");
    };
  };
}
