return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	dependencies = {
		"windwp/nvim-ts-autotag",
		"RRethy/nvim-treesitter-endwise",
	},
	config = function()
		-- set mdx file type as markdown
		vim.filetype.add({
			extension = {
				mdx = "mdx",
			},
		})

		local config = require("nvim-treesitter.configs")

		local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
		parser_config.blood = {
			install_info = {
				url = "https://github.com/anomalyco/tree-sitter-blood",
				branch = "main",
				files = { "src/parser.c", "src/scanner.c" },
				generate_requires_npm = false,
				requires_generate_from_grammar = false,
			},
			filetype = "blood",
		}

		config.setup({
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true, disable = { "yaml", "ruby", "blood" } },
			autotag = { enable = true },
			endwise = { enable = true },
		})

		vim.treesitter.language.register("markdown", "mdx")
		vim.treesitter.language.register("yaml", "yml")
	end,
}
