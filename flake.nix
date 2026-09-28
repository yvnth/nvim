{
  description = "yvnth's Neovim configuration as a Nix flake";

  inputs = {
    mnw.url = "github:gerg-l/mnw";

    neovim-nightly.url = "github:nix-community/neovim-nightly-overlay";
    neovim-nightly.inputs.nixpkgs.follows = "nixpkgs";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      eachSystem = inputs.nixpkgs.lib.genAttrs systems;

      pkgsFor = eachSystem (
        system:
        import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [
            inputs.neovim-nightly.overlays.default
          ];
        }
      );
    in
    {
      packages = eachSystem (system: {
        default = inputs.mnw.lib.wrap pkgsFor.${system} ./nvim.nix;

        dev = (inputs.mnw.lib.wrap pkgsFor.${system} ./nvim.nix).devMode;
      });
    };
}
