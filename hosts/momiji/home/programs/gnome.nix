{
  lib,
  pkgs,
  ...
}: {
  gtk = {
    enable = true;
    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
    };
  };

  xdg.dataFile."themes/Gnome-Dark-Gap/gnome-shell/gnome-shell.css".source = ../themes/Gnome-Dark-Gap/gnome-shell/gnome-shell.css;

  dconf.settings = {
    "org/gnome/shell" = {
      always-show-log-out = true;
      disable-user-extensions = false;
      enabled-extensions = with pkgs.gnomeExtensions; [
        appindicator.extensionUuid
        blur-my-shell.extensionUuid
        copyous.extensionUuid
        dash-to-dock.extensionUuid
        emoji-copy.extensionUuid
        just-perfection.extensionUuid
        sanket.extensionUuid
        user-themes.extensionUuid
        vitals.extensionUuid
      ];
    };

    "org/gnome/shell/extensions/user-theme".name = "Gnome-Dark-Gap";

    "org/gnome/shell/extensions/blur-my-shell".settings-version = 4;
    "org/gnome/shell/extensions/blur-my-shell/panel" = {
      blur = true;
      pipeline = "pipeline_default";
      corner-radius = 16;
      rounded-corners = 0;
      static-blur = false;
      unblur-in-overview = false;
      override-background = true;
      style-panel = 0;
    };
    "org/gnome/shell/extensions/blur-my-shell/popup" = {
      blur = true;
      static-blur = false;
      pipeline = "pipeline_default";
      corner-radius = 20;
      rounded-corners = 0;
      menu-corner-radius = 20;
    };
    "org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
      blur = true;
      pipeline = "pipeline_default";
      static-blur = false;
      override-background = true;
      style-dash-to-dock = 3;
      unblur-in-overview = false;
    };
    "org/gnome/shell/extensions/blur-my-shell/overview" = {
      blur = true;
      pipeline = "pipeline_default";
      style-components = 2;
      workspace-corner-radius = 30;
    };
    "org/gnome/shell/extensions/blur-my-shell/appfolder" = {
      blur = true;
      pipeline = "pipeline_default";
      style-dialogs = 2;
    };

    "org/gnome/shell/extensions/just-perfection" = {
      panel-size = 38;
      panel-button-padding-size = 10;
      panel-indicator-padding-size = 10;
      panel-corner-size = 1;
      clock-menu-position = 0;
      top-panel-position = 0;
      controls-manager-spacing-size = 20;
      workspace-background-corner-size = 24;
      dash-icon-size = 48;
      animation = 1;
      accessibility-menu = false;
      keyboard-layout = true;
      power-icon = false;
      window-picker-icon = false;
      weather = true;
      world-clock = false;
      events-button = true;
      calendar = true;
      quick-settings-dark-mode = true;
      quick-settings-night-light = true;
      quick-settings-do-not-disturb = true;
      quick-settings-backlight = true;
      quick-settings-airplane-mode = true;
    };

    "org/gnome/shell/extensions/dash-to-dock" = {
      dock-position = "BOTTOM";
      dock-fixed = false;
      autohide = true;
      intellihide = true;
      intellihide-mode = "FOCUS_APPLICATION_WINDOWS";
      transparency-mode = "FIXED";
      background-opacity = 0.55;
      apply-custom-theme = true;
      custom-theme-shrink = false;
      running-indicator-style = "DOTS";
      dash-max-icon-size = 48;
      show-favorites = true;
      show-trash = false;
      show-mounts = false;
      show-show-apps-button = true;
      show-apps-at-top = true;
      always-center-icons = true;
      height-fraction = 0.9;
      animation-time = 0.2;
      show-delay = 0.1;
      hide-delay = 0.1;
    };

    "org/gnome/shell/extensions/sanket" = {
      calendar-layout = "wide";
      clock-style = "compact";
      show-events = true;
      show-setup-hints = false;
      weather-animated = true;
      show-date-header = true;
      compact-mode = "auto";
      notification-layout = "island";
      compact-layout = "single";
      compact-show-volume = true;
      compact-show-brightness = true;
      animation-speed = 1.0;
    };

    "org/gnome/shell/extensions/vitals" = {
      update-time = 2;
      position-in-panel = 0;
      use-higher-precision = false;
      alphabetize = false;
      hide-zeros = true;
      show-temperature = true;
      show-voltage = false;
      show-fan = true;
      show-memory = true;
      show-processor = true;
      show-system = true;
      show-storage = false;
      show-network = true;
      show-battery = false;
      fixed-widths = true;
      hide-icons = false;
    };

    "org/gnome/shell/extensions/copyous" = {
      database-backend = "json";
      disable-hljs-dialog = true;
    };
    "org/gnome/shell/extensions/copyous/code-item".syntax-highlighting = false;
    "org/gnome/shell/extensions/copyous/file-item" = {
      file-preview-visibility = "hidden";
      syntax-highlighting = false;
    };
    "org/gnome/shell/extensions/copyous/link-item".show-link-preview = false;

    "org/gnome/desktop/interface" = {
      accent-color = "pink";
      color-scheme = "prefer-dark";
      cursor-theme = "Bibata-Modern-Ice";
      cursor-size = 24;
    };
    "org/gnome/desktop/peripherals/mouse".accel-profile = "flat";
    "org/gnome/desktop/wm/preferences".button-layout = ":minimize,maximize,close";
    "org/gnome/desktop/input-sources" = {
      sources = [
        (lib.hm.gvariant.mkTuple ["xkb" "us"])
        (lib.hm.gvariant.mkTuple ["xkb" "ru"])
      ];
      xkb-options = ["grp:alt_shift_toggle"];
    };
    "org/gnome/shell/keybindings" = {
      show-screenshot-ui = [];
      screenshot = [];
      screenshot-window = [];
    };
    "org/gnome/settings-daemon/plugins/media-keys".mic-mute = ["Pause"];
    "org/gnome/settings-daemon/plugins/media-keys".custom-keybindings = [
      "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/gradia/"
    ];
    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/gradia" = {
      name = "Gradia";
      command = "${pkgs.gradia}/bin/gradia --screenshot=INTERACTIVE";
      binding = "Print";
    };
  };
}
