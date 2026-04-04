return {
	"akinsho/toggleterm.nvim",
	event = "VeryLazy",
	cmd = "ToggleTerm",
	version = "*",
	config = function()
		require("toggleterm").setup({
			size = function(term)
				if term.direction == "horizontal" then
					return 15
				end
				return 20
			end,
			direction = "float",
			float_opts = {
				border = "rounded",
			},
		})

		local Terminal = require("toggleterm.terminal").Terminal

		local float_term = Terminal:new({
			direction = "float",
			float_opts = {
				border = "rounded",
			},
			hidden = true,
		})

		local bottom_term = Terminal:new({
			direction = "horizontal",
			size = 15,
			hidden = true,
		})

		vim.keymap.set("n", "<leader>t", function()
			float_term:toggle()
		end, { desc = "Toggle floating terminal" })

		vim.keymap.set("n", "<leader>j", function()
			bottom_term:toggle()
		end, { desc = "Toggle bottom terminal" })
	end,
}
