{
  pkgs,
  freesm,
  ...
}: let
  java21 = pkgs.javaPackages.compiler.temurin-bin.jdk-21;
  java25 = pkgs.javaPackages.compiler.temurin-bin.jdk-25;
  freesmLauncher =
    (freesm.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher.override {
      jdks = [java21 java25];
    }).overrideAttrs (old: {
      qtWrapperArgs =
        (old.qtWrapperArgs or [])
        ++ [
          "--prefix XDG_DATA_DIRS : ${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
          "--prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath [pkgs.libXi]}"
        ];
    });
in {
  home.packages = [freesmLauncher];
}
