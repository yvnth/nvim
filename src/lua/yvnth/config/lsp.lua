local M = {}

M.on_attach = function(event)
  local client = vim.lsp.get_client_by_id(event.data.client_id)
  if not client then
    return
  end
  local bufnr = event.buf

  local function keymap(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, {
      noremap = true,
      silent = true,
      buffer = bufnr,
      desc = desc,
    })
  end

  keymap("<leader>gd", "<cmd>Lspsaga goto_definition<CR>", "go to definition")
  keymap("<leader>gD", "<cmd>Lspsaga peek_definition<CR>", "peek definition")
  keymap("<leader>gS", "<cmd>vsplit | Lspsaga goto_definition<CR>", "go to definition in vsplit")
  keymap("<leader>ca", "<cmd>Lspsaga code_action<CR>", "code action")
  keymap("<leader>rn", "<cmd>Lspsaga rename<CR>", "rename symbol")
  keymap("<leader>D", "<cmd>Lspsaga show_line_diagnostics<CR>", "line diagnostics")
  keymap("<leader>xd", "<cmd>Lspsaga show_cursor_diagnostics<CR>", "cursor diagnostics")
  keymap("<leader>pd", "<cmd>Lspsaga diagnostic_jump_prev<CR>", "previous diagnostic")
  keymap("<leader>nd", "<cmd>Lspsaga diagnostic_jump_next<CR>", "next diagnostic")
  keymap("K", "<cmd>Lspsaga hover_doc<CR>", "hover docs")

  keymap("<leader>fd", "<cmd>FzfLua lsp_finder<CR>", "lsp finder")
  keymap("<leader>fr", "<cmd>FzfLua lsp_references<CR>", "lsp references")
  keymap("<leader>ft", "<cmd>FzfLua lsp_typedefs<CR>", "lsp type definitions")
  keymap("<leader>fs", "<cmd>FzfLua lsp_document_symbols<CR>", "lsp document symbols")
  keymap("<leader>fw", "<cmd>FzfLua lsp_live_workspace_symbols<CR>", "lsp workspace symbols")
  keymap("<leader>fi", "<cmd>FzfLua lsp_implementations<CR>", "lsp implementations")

  if client:supports_method("textDocument/codeAction", bufnr) then
    keymap("<leader>oi", function()
      vim.lsp.buf.code_action({
        context = {
          only = { "source.organizeImports" },
          diagnostics = {},
        },
        apply = true,
        bufnr = bufnr,
      })
      vim.defer_fn(function()
        require("conform").format({ bufnr = bufnr })
      end, 50)
    end, "organize imports")
  end
end

return M
