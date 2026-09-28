vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

require("yvnth.lsp.ccp")
require("yvnth.lsp.docker")
require("yvnth.lsp.go")
require("yvnth.lsp.haskell")
require("yvnth.lsp.json")
require("yvnth.lsp.lua")
require("yvnth.lsp.nix")
require("yvnth.lsp.odin")
require("yvnth.lsp.python")
require("yvnth.lsp.rust")
require("yvnth.lsp.shell")
require("yvnth.lsp.terraform")
require("yvnth.lsp.toml")
require("yvnth.lsp.typst")
require("yvnth.lsp.yaml")
require("yvnth.lsp.zig")

vim.lsp.enable({
  "bashls",
  "clangd",
  "dockerls",
  "gopls",
  "hls",
  "jsonls",
  "lua_ls",
  "nixd",
  "ols",
  "pyright",
  "ruff",
  "rust_analyzer",
  "terraformls",
  "tflint",
  "tinymist",
  "tombi",
  "yamlls",
  "zls",
})
