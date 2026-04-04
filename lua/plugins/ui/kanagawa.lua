return {
	{
		"ellisonleao/gruvbox.nvim",
		enabled = false,
	},
	{
		"catppuccin/nvim",
		enabled = false,
	},
	{
		"rebelot/kanagawa.nvim",
		priority = 1000,
		config = function()
			require("kanagawa").setup({
				transparent = false,
				theme = "lotus",
				colors = {
					theme = {
						all = {
							ui = {
								bg_gutter = "none",
							},
						},
					},
				},
				overrides = function(colors)
					return {
						Visual = { bg = colors.palette.lotusTeal2, fg = colors.palette.sumiInk0, bold = true },
						VisualNOS = { bg = colors.palette.lotusTeal2, fg = colors.palette.sumiInk0, bold = true },
						Search = { bg = colors.palette.lotusYellow3, fg = colors.palette.sumiInk0, bold = true },
						IncSearch = { bg = colors.palette.lotusRed2, fg = colors.palette.lotusWhite3, bold = true },
						CurSearch = { bg = colors.palette.lotusRed2, fg = colors.palette.lotusWhite3, bold = true },
						CursorLine = { bg = colors.palette.lotusWhite0 },
					}
				end,
			})

			vim.o.background = "light"
			vim.cmd.colorscheme("kanagawa-lotus")
		end,
	},
}
