{pkgs, ...}: let
  java21 = pkgs.javaPackages.compiler.temurin-bin.jdk-21;
  java25 = pkgs.javaPackages.compiler.temurin-bin.jdk-25;
in {
  programs.java = {
    enable = true;
    package = java25;
  };

  home = {
    file = {
      ".jdks/java-21".source = java21.home;
      ".jdks/java-25".source = java25.home;
    };
    sessionVariables = {
      JAVA_21_HOME = java21.home;
      JAVA_25_HOME = java25.home;
    };
  };

  programs.zsh.shellAliases = {
    java21 = "${java21}/bin/java";
    java25 = "${java25}/bin/java";
  };
}
