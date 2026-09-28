this is the plugin root that mnw wraps. both `pure` and `impure` in `nvim.nix` point here, which is what makes `require("yvnth.config")` resolve.

- `lua/yvnth/`: the actual neovim lua config (settings, lsp configs, plugin configs), namespaced under `yvnth` to avoid clashing with plugin module names
- `pkgs/`: nix derivations for neovim plugins not available in [nixpkgs](https://github.com/nixos/nixpkgs) or my own fork/version, pulled into `nvim.nix` via `callPackage`
