# custom plugin derivations

this directory holds nix derivations for plugins that are not available in [nixpkgs](https://search.nixos.org/packages?channel=unstable&query=vimPlugins) or my fork/version.

## adding a custom plugin

create a file `pkgs/pluginname.nix`:

```nix
{ pkgs }:
pkgs.vimUtils.buildVimPlugin {
  pname = "pluginname";
  version = "unstable";
  src = pkgs.fetchFromGitHub {
    owner = "author";
    repo = "pluginname";
    rev = "commit-hash-or-branch";
    hash = "sha256-AAAA...";
  };
}
```

then pull it into `nvim.nix`:

```nix
let
  myPlugin = pkgs.callPackage ./src/pkgs/pluginname.nix { };
in
{
  plugins = {
    start = [
      myPlugin
    ];
  };
}
```

add it to `start`: all plugins load at startup.

## getting the hash

run `nix run .#dev` (or build the flake). it will fail with a hash mismatch and print the correct hash to use. paste that value into the `hash` field.

## when not to use this

if the plugin is already packaged in nixpkgs, use it directly instead of writing a custom derivation. check first:

```bash
nix search nixpkgs vimPlugins.pluginname
```
