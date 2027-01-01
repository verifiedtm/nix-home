# nix-home

My portable-ish nix home configuration, intended to be imported for home-manager/nixOS/nix-darwin.

## Importing the module

The root `default.nix` exports the shared Home Manager module. The parent configuration supplies Home Manager, nixpkgs, and Stylix.

For a parent flake, declare the repository as a source input:

```nix
inputs.home-config = {
  url = "github:verifiedtm/nix-home";
  flake = false;
};
```

With `home-config` and `stylix` in scope, add these entries to your Home Manager module list:

```nix
modules = [
  (import home-config)
  stylix.homeModules.stylix
];
```

For a local checkout, use the path to its `default.nix` directly. Run dependency updates and configuration checks from the parent configuration. Run `just format` here with `just`, `fd`, and `nixfmt` on `PATH`.

## Manual edits

preserve `NEWT_COLORS` through `sudo` so dialogs look less awful. We want them to inherit our nice terminal color scheme.

`visudo -f /etc/sudoers.d/newt-colors`

```
Defaults env_keep += "NEWT_COLORS"
```

This var is configured in `home/whiptail.nix`

