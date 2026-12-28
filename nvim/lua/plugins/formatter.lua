return {
	"stevearc/conform.nvim",

	config = function()
		local conform = require("conform")

		local blood_fmt = vim.fn.exepath("blood-fmt")
		if blood_fmt == "" then
			blood_fmt = vim.fn.expand("~/Projects/Jibone/Code/blood-fmt/blood-fmt")
		end

		conform.formatters.blood_fmt = {
			command = blood_fmt,
			args = { "--stdin" },
			stdin = true,
		}

		conform.setup({
			formatters_by_ft = {
				lua = { "stylua" },
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				ruby = { "rubocop" },
				eruby = { "erb_format" },
				python = { "isort", "black" },
				go = { "goimports", "gofmt", "gofumpt", "golines" },
				markdown = { "prettier", "markdownlint-cli2", "markdown-toc" },
				["markdown.mdx"] = { "prettier", "markdownlint-cli2", "markdown-toc" },
				vue = { "prettier" },
				blood = { "blood_fmt" },
			},
			format_on_save = {
				lsp_fallback = true,
				timeout_ms = 500,
			},
		})
	end,
}
