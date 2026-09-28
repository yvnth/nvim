local fzf = require("fzf-lua")

fzf.setup({
  file_ignore_patterns = {
    "%.git/",
    "%.direnv/",
    "%.venv/",
    "__pycache__/",
    "target/",
    "build/",
    "%.gradle/",
    "zig%-cache/",
    "zig%-out/",
    "cmake%-build%-.*/",
  },

  files = {
    hidden = true,
  },

  grep = {
    hidden = true,
  },

  buffers = {
    ignore_current_buffer = false,
  },
})

local keymap = vim.keymap.set

keymap("n", "<leader>ff", fzf.files, { desc = "fzf files" })
keymap("n", "<leader>fc", function()
  fzf.files({ cwd = vim.fn.expand("~/dotfiles") })
end, { desc = "fzf my dotfiles" })
keymap("n", "<leader>fg", fzf.live_grep, { desc = "fzf live grep" })
keymap("n", "<leader>fb", fzf.buffers, { desc = "fzf buffers" })
keymap("n", "<leader>fB", fzf.builtin, { desc = "fzf builtin commands" })
keymap("n", "<leader>fh", fzf.help_tags, { desc = "fzf help tags" })
keymap("n", "<leader>fx", fzf.diagnostics_document, { desc = "fzf diagnostics document" })
keymap("n", "<leader>fX", fzf.diagnostics_workspace, { desc = "fzf diagnostics workspace" })
keymap("n", "<leader>fR", fzf.resume, { desc = "fzf resume" })
