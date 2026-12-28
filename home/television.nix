{ pkgs, ... }:

let
  myTelevision = pkgs.television.overrideAttrs (old: {
    preInstall = (old.preInstall or "") + ''
      mkdir -p target/${pkgs.stdenv.hostPlatform.rust.rustcTarget}/assets
      cp man/tv.1 target/${pkgs.stdenv.hostPlatform.rust.rustcTarget}/assets/tv.1
    '';
  });
in
{
  programs.television = {
    enable = true;
    package = myTelevision;
    enableZshIntegration = true;
    enableBashIntegration = true;
  };
}
