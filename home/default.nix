{ ... }:

{
  imports = [
    ./atuin.nix
    ./bash.nix
    ./bat.nix
    ./btop.nix
    ./cava.nix
    ./delta.nix
    ./dircolors.nix
    ./direnv.nix
    ./emacs.nix
    ./eza.nix
    ./fastfetch.nix
    ./fd.nix
    ./fish.nix
    ./fzf.nix
    ./ghci.nix
    ./git.nix
    ./kitty.nix
    ./lazygit.nix
    ./man.nix
    ./moor.nix
    ./neovim.nix
    ./nushell.nix
    ./readline.nix
    ./ripgrep.nix
    ./rust.nix
    ./starship.nix
    ./stylix.nix
    ./television.nix
    ./trash.nix
    ./tuicr.nix
    ./vim.nix
    ./whiptail.nix
    ./yazi.nix
    ./zoxide.nix
    ./zsh.nix
  ];

  programs.home-manager = {
    enable = true;
  };

  services.home-manager = {
    autoExpire = {
      enable = true;
      frequency = "weekly";
      store = {
        cleanup = true;
        options = "--delete-older-than 14d";
      };
    };
  };

  home = {
    sessionVariables = {
      DOTNET_CLI_TELEMETRY_OPTOUT = "1";
      VCPKG_DISABLE_MATRICS = "1";
    };
    shellAliases = {
      tree = "eza --tree --git-ignore";
      catp = "bat --style=plain";
    };
    sessionPath = [
      "$HOME/bin"
      "$HOME/.local/bin"
    ];
  };

  manual.manpages = {
    enable = false;
  };
}
