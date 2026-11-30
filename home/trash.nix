{ pkgs, ... }:

{
  home.packages = [ pkgs.trash-cli ];

  programs.zsh.shellAliases = {
    rm = "trash-put";
    "rm!" = "command rm";
  };
}
