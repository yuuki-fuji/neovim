return {
	"folke/which-key.nvim",
	event = "VimEnter",
	opts = {
		preset = "modern", -- 表示を今風に
		delay = 200, -- 反応速度（短いほどキビキビ）
		icons = {
			breadcrumb = "»",
			separator = "➜",
			group = "+",
		},
		win = {
			border = "rounded",
			padding = { 1, 2 },
		},
		layout = {
			spacing = 6,
		},
		show_help = false,
	},
	config = function(_, opts)
		local wk = require("which-key")
		wk.setup(opts)
		wk.add({
			{ "<leader>a", group = "Select All" },
			{ "<leader>p", group = "Path" },
		})
	end,
}
