{
  agenix,
  freshgram,
  pkgs,
  ...
}: {
  imports = [
    ./programs/easyeffects.nix
    ./programs/freesm.nix
    ./programs/git.nix
    ./programs/ghostty.nix
    ./programs/gnome.nix
    ./programs/helium-browser.nix
    ./programs/intellij-idea.nix
    ./programs/java.nix
    ./programs/libreoffice.nix
    ./programs/nixcord.nix
    ./programs/spicetify.nix
    ./programs/ssh.nix
    ./programs/thunderbird.nix
    ./programs/vscode.nix
    ./programs/zen-browser.nix
    # ./programs/zed-editor.nix
  ];

  home = {
    username = "yanville";
    homeDirectory = "/home/yanville";
    stateVersion = "26.05";
    packages = with pkgs; [
      agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
      audacity
      blockbench
      claude-code
      codex
      ente-auth
      gradia
      (freshgram.packages.${pkgs.stdenv.hostPlatform.system}.default)
      keyguard
      krita
      lunar-client
      mangohud
      opencode
      rustdesk-flutter
      scrcpy
      pkgs.localPackages.clientside.truckersmp-cli
    ];
    file.".local/share/Steam/package/beta".text = "publicbeta";
    file.".local/state/MangoHud/.keep".text = "";
  };

  xdg.configFile."MangoHud/MangoHud.conf".text = ''
    legacy_layout=0
    position=top-left
    fps
    frametime
    frame_timing
    cpu_stats
    gpu_stats
    ram
    vram
    histogram
    autostart_log=1
    log_duration=0
    output_folder=/home/yanville/.local/state/MangoHud
  '';

  programs = {
    home-manager.enable = true;
  };
}
