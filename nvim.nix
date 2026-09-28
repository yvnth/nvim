{ pkgs, ... }:
with pkgs;
with pkgs.vimPlugins;

{
  aliases = [
    "vi"
    "vim"
  ];

  extraBinPath = [
    bash-language-server
    dockerfile-language-server
    direnv
    dockerfmt
    fd
    fzf
    gh
    lazygit
    lua
    lua-language-server
    nixd
    nixfmt
    nodejs
    ripgrep
    shellcheck
    shfmt
    stylua
    terraform
    terraform-ls
    tflint
    tinymist
    tombi
    typst
    vscode-json-languageserver
    websocat
    yaml-language-server
    yamlfmt
    yazi
  ];

  initLua = ''
    vim.g.mapleader = " "
    vim.g.maplocalleader = " "
    require("yvnth.config")
  '';

  plugins = {
    dev.nvim = {
      pure = ./src;
      impure = "/home/yvnth/repos/nvim/src";
    };

    opt = [
      guh-nvim
      lazygit-nvim
      lualine-nvim
      markdown-preview-nvim
      trouble-nvim
      typst-preview-nvim
      which-key-nvim
    ];

    start = [
      blink-cmp
      catppuccin-nvim
      ccc-nvim
      conform-nvim
      diffs-nvim
      direnv-nvim
      friendly-snippets
      fzf-lua
      gitsigns-nvim
      hardtime-nvim
      harpoon2
      lspsaga-nvim
      lz-n
      mini-nvim
      nui-nvim
      nvim-dap
      nvim-dap-ui
      nvim-hlslens
      nvim-lspconfig
      nvim-nio
      nvim-numbertoggle
      nvim-treesitter.withAllGrammars
      nvim-web-devicons
      plenary-nvim
      render-markdown-nvim
      undotree
      vim-fugitive
      vim-tmux-navigator
      yazi-nvim
    ];

    startAttrs = { };
  };
}
