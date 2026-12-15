vim.pack.add({
	"https://github.com/folke/trouble.nvim",
})

require("trouble").setup()

local map = require("core.map")

-- trouble (diagnostics & lists)
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", "Diagnostics (project)")
map("n", "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", "Diagnostics (buffer)")
map("n", "<leader>xl", "<cmd>Trouble loclist toggle<cr>", "Location list")
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<cr>", "Quickfix list")
