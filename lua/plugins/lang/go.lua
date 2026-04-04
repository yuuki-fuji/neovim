return {
	{
		"ray-x/go.nvim",
		ft = { "go", "gomod", "gowork", "gotmpl" },
		dependencies = {
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
			"nvim-treesitter/nvim-treesitter",
			"mfussenegger/nvim-dap",
		},
		build = ':lua require("go.install").update_all_sync()',
		opts = {
			lsp_cfg = false,
			lsp_gofumpt = true,
			lsp_inlay_hints = {
				enable = true,
			},
			trouble = false,
			test_runner = "go",
			run_in_floaterm = false,
			icons = false,
		},
		config = function(_, opts)
			require("go").setup(opts)

			local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", { clear = true })
			vim.api.nvim_create_autocmd("BufWritePre", {
				group = format_sync_grp,
				pattern = "*.go",
				callback = function()
					require("go.format").goimports()
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "go",
				callback = function(args)
					local bufnr = args.buf
					local map = function(lhs, rhs, desc)
						vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
					end

					map("<leader>oi", "<cmd>GoImports<CR>", "Go imports")
					map("<leader>tf", "<cmd>GoTestFile<CR>", "Go test file")
					map("<leader>tr", "<cmd>GoTestFunc<CR>", "Go test function")
					map("<leader>tc", "<cmd>GoCoverage<CR>", "Go coverage")
					map("<leader>tb", "<cmd>GoBuild<CR>", "Go build")
					map("<leader>tn", "<cmd>GoRun<CR>", "Go run")
					map("<leader>ta", "<cmd>GoAlt<CR>", "Go alternate file")
					map("<leader>ti", "<cmd>GoImpl<CR>", "Go implement interface")
					map("<leader>ts", "<cmd>GoFillStruct<CR>", "Go fill struct")
					map("<leader>te", "<cmd>GoIfErr<CR>", "Go if err")
					map("<leader>dt", "<cmd>GoDebug -t<CR>", "Go debug test")
					map("<leader>dd", "<cmd>GoDebug<CR>", "Go debug file")
				end,
			})

			vim.api.nvim_create_user_command("GoHelp", function()
				local lines = {
					"# Go development help",
					"",
					"## Keymaps",
					"",
					"<leader>f  Format buffer",
					"<leader>oi Go imports",
					"<leader>tf Go test file",
					"<leader>tr Go test function",
					"<leader>tc Go coverage",
					"<leader>tb Go build",
					"<leader>tn Go run",
					"<leader>ta Switch between source and test",
					"<leader>ti Generate interface implementation",
					"<leader>ts Fill struct fields",
					"<leader>te Generate if err block",
					"<leader>dd Debug current file",
					"<leader>dt Debug current test",
					"",
					"## Commands",
					"",
					":GoImports",
					":GoTest",
					":GoTestFile",
					":GoTestFunc",
					":GoCoverage",
					":GoBuild",
					":GoRun",
					":GoAlt",
					":GoImpl",
					":GoFillStruct",
					":GoIfErr",
					":GoDebug",
					"",
					"## Notes",
					"",
					"- Save a Go file to run goimports automatically.",
					"- Use K, gd, <leader>gd, <leader>gr for LSP actions.",
					"- F1 help inside yazi is unrelated to Go help.",
					"- Run :GoHelp anytime to reopen this help.",
				}

				vim.cmd("new")
				vim.bo.buftype = "nofile"
				vim.bo.bufhidden = "wipe"
				vim.bo.swapfile = false
				vim.bo.filetype = "markdown"
				vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
				vim.bo.modifiable = false
				vim.bo.readonly = true
			end, { desc = "Open Go usage help" })
		end,
	},
}
