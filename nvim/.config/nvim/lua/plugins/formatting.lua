vim.pack.add({ Gh("stevearc/conform.nvim") })
require("conform").setup({
	notify_on_error = false,
	format_on_save = function(bufnr)
		-- You can specify filetypes to autoformat on save here:
		local disabled_filetypes = {
			-- lua = true,
			-- python = true,
		}
		if disabled_filetypes[vim.bo[bufnr].filetype] then
			return nil
		else
			return {
				lsp_fallback = true,
				async = false,
				timeout_ms = 500,
			}
		end
	end,
	default_format_opts = {
		lsp_format = "fallback", -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
	},
	-- You can also specify external formatters in here.
	formatters_by_ft = {
		-- rust = { 'rustfmt' },
		-- Conform can also run multiple formatters sequentially
		-- python = { "isort", "black" },
		--
		-- You can use 'stop_after_first' to run the first available formatter from the list
		-- javascript = { "prettierd", "prettier", stop_after_first = true },
		javascript = { "biome" },
		typescript = { "biome" },
		javascriptreact = { "biome" },
		typescriptreact = { "biome" },
		css = { "biome" },
		html = { "biome" },
		json = { "biome" },
		yaml = { "biome" },
		markdown = { "markdownlint" },
	},
	formatters = {
		biome = {
			append_args = { "--write" },
		},
	},
})

vim.keymap.set({ "n", "v" }, "<leader>ft", function()
	require("conform").format({ async = true })
end, { desc = "[F]ormat buffer" })
