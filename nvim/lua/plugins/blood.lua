return {
	{
		dir = vim.fn.expand("~/Projects/Jibone/Code/blood/editors/nvim"),
		name = "blood.nvim",
		config = function()
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "blood",
				callback = function()
					vim.treesitter.start()
					vim.wo[0][0].foldmethod = "expr"
					vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
					vim.wo[0][0].foldlevel = 99
				end,
			})

			local blood = vim.fn.exepath("blood")
			if blood == "" then
				blood = vim.fn.expand("~/.blood/bin/blood")
			end

			if vim.fn.executable(blood) ~= 1 then
				return
			end

			local capabilities = vim.lsp.protocol.make_client_capabilities()
			local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
			if ok then
				capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
			end

			vim.lsp.config("blood", {
				cmd = { blood, "lsp" },
				filetypes = { "blood" },
				capabilities = capabilities,
				root_dir = function(bufnr, on_dir)
					local name = vim.api.nvim_buf_get_name(bufnr)
					local root = vim.fs.root(name, "workspace.blood")
						or vim.fs.root(name, "package.blood")
						or vim.fs.root(name, ".git")
					if root then
						on_dir(root)
					end
				end,
			})
			vim.lsp.enable("blood")
		end,
	},
}
