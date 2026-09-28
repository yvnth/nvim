this directory holds my neovim lua configuration, loaded via `require("yvnth.config")`.

namespaced under `yvnth` to avoid module name collisions with plugin internals.

## structure

- `config/` - core neovim settings and general setup
- `lsp/` - language server configs, one file per language
- `plugins/` - plugin configuration, one file per plugin. all plugins load at startup

## adding something new

- new language server: add a file to `lsp/`, require it in `lsp/init.lua`, add its name to `vim.lsp.enable({...})`
- new plugin: add a file to `plugins/`, require it in `plugins/init.lua`, and list its package in `nvim.nix`
