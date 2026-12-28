{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = lib.mkIf config.programs.cargo.enable [ pkgs.rust-analyzer ];

  programs.cargo = {
    enable = true;
    settings = {
      net.git-fetch-with-cli = true;
      build.jobs = 8;
    };
  };
}
