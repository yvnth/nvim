vim.keymap.set("n", "j", function()
  return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "down (wrap-aware)" })

vim.keymap.set("n", "k", function()
  return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "up (wrap-aware)" })

vim.keymap.set("n", "<leader>nh", ":nohlsearch<CR>", { desc = "clear search highlights" })

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "half page up (centered)" })

vim.keymap.set("x", "<leader>p", '"_dP', { desc = "paste without yanking" })
vim.keymap.set({ "n", "v" }, "<leader>X", '"_d', { desc = "delete without yanking" })

vim.keymap.set("n", "<leader>sx", "<cmd>!chmod +x %<CR>", { desc = "make a script executable" })

vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "next buffer" })
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "previous buffer" })


vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "split window horizontally" })
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "increase window width" })

vim.keymap.set("v", "<", "<gv", { desc = "indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "indent right and reselect" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "join lines and keep cursor position" })

vim.keymap.set("n", "<leader>pa", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  print("file:", path)
end, { desc = "copy full file path" })

vim.keymap.set({ "n", "v" }, "<leader>e", "<cmd>Yazi<cr>", {
  desc = "open yazi at current file",
})

vim.keymap.set("n", "<leader>E", "<cmd>Yazi cwd<cr>", {
  desc = "open yazi in cwd",
})

vim.keymap.set("n", "gl", vim.diagnostic.open_float, {
  desc = "show diagnostic",
})
