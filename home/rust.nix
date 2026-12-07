{ pkgs, ... }:

{
  home.packages = [ pkgs.rust-analyzer ];

  programs.cargo = {
    enable = true;
    settings = {
      net.git-fetch-with-cli = true;
      build.jobs = 8;
    };
  };
}
