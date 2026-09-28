require("mini.ai").setup({})
require("mini.bufremove").setup({})
require("mini.comment").setup({})
require("mini.cursorword").setup({})
require("mini.indentscope").setup({})
require("mini.move").setup({})

-- fidget.nvim like notifications
require("mini.notify").setup({
  content = {
    format = function(notif)
      return notif.msg
    end,
  },
  window = {
    config = function()
      return {
        title = "",
        anchor = "NE",
        row = 1,
        col = vim.o.columns,
        border = "none",
      }
    end,
  },
})

vim.notify = require("mini.notify").make_notify()

require("mini.pairs").setup({})
require("mini.surround").setup({})
require("mini.trailspace").setup({})
