-- [[ Installing and Configuring Plugins ]]
vim.pack.add({ Gh("NMAC427/guess-indent.nvim") })
require("guess-indent").setup({})

-- Useful plugin to show you pending keybinds.
vim.pack.add({ Gh("folke/which-key.nvim") })
require("which-key").setup({
	-- Delay between pressing a key and opening which-key (milliseconds)
	delay = 1000,
	icons = { mappings = vim.g.have_nerd_font },
	-- Document existing key chains
	spec = {
		{ "<leader>f", group = "[F]ind & [F]ormat" },
		{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } }, -- Enable gitsigns recommended keymaps first
		{ "<leader>s", group = "[S]plit commands", mode = "n" }, -- Enable gitsigns recommended keymaps first
	},
})

vim.pack.add({ Gh("folke/tokyonight.nvim") })
---@diagnostic disable-next-line: missing-fields
require("tokyonight").setup({
	styles = {
		comments = { italic = false }, -- Disable italics in comments
	},
	transparent = false,
})
vim.cmd.colorscheme("tokyonight-moon")

-- Highlight todo, notes, etc in comments
vim.pack.add({ Gh("folke/todo-comments.nvim") })
require("todo-comments").setup({ signs = true })

-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
vim.pack.add({ Gh("nvim-mini/mini.nvim") })

-- If a nerd font is available, load the icons module for pretty icons in various plugins.
if vim.g.have_nerd_font then
	require("mini.icons").setup()
	-- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
	MiniIcons.mock_nvim_web_devicons()
end

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require("mini.ai").setup({
	-- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
	mappings = {
		around_next = "aa",
		inside_next = "ii",
	},
	n_lines = 500,
})

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require("mini.surround").setup()

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
local statusline = require("mini.statusline")
-- Set `use_icons` to true if you have a Nerd Font
statusline.setup({ use_icons = vim.g.have_nerd_font })

-- You can configure sections in the statusline by overriding their
-- default behavior. For example, here we set the section for
-- cursor location to LINE:COLUMN
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function()
	return "%2l:%-2v"
end

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim
