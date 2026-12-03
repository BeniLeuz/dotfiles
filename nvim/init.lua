vim.pack.add({
	{ src = "https://github.com/barreiroleo/ltex_extra.nvim", version = "dev" },
	{ src = "https://github.com/habamax/vim-polar" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/ThePrimeagen/harpoon", version = "48c0b07f2116789b68a3391c0fd9e46f86a0ea55" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	-- { src = "https://github.com/nvim-telescope/telescope.nvim" },
	-- { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
	{ src = "https://github.com/junegunn/fzf" },
	{ src = "https://github.com/ibhagwan/fzf-lua" },
	{ src = "https://github.com/barrettruth/canola.nvim" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
	{ src = "https://github.com/Saghen/blink.cmp", version = "v1.9.1" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/tpope/vim-fugitive" },
	{ src = "https://github.com/iamcco/markdown-preview.nvim" },
	{ src = "https://github.com/OXY2DEV/markview.nvim" },
	{ src = "https://github.com/akinsho/toggleterm.nvim" },
	{ src = "https://github.com/emrearmagan/dockyard.nvim" },
	-- brew install imagemagick needs this
	{ src = "https://github.com/folke/snacks.nvim" },
	-- { src = "https://github.com/carlos-algms/agentic.nvim" },
	-- specifically for c# to have better language support
	{ src = "https://github.com/seblyng/roslyn.nvim" },
	-- neotest
	-- INFO: needs to be ran to download junit console
	-- :NeotestJava setup
	{ src = "https://github.com/nvim-neotest/nvim-nio" },
	{ src = "https://github.com/alfaix/neotest-gtest" },
	{ src = "https://github.com/mfussenegger/nvim-jdtls" },
	{ src = "https://github.com/mfussenegger/nvim-dap" },
	{ src = "https://github.com/igorlfs/nvim-dap-view" },
	{ src = "https://github.com/theHamsta/nvim-dap-virtual-text" },
	{ src = "https://github.com/rcasia/neotest-java" },
	-- c# tests
	{ src = "https://github.com/Nsidorenco/neotest-vstest" },
	{ src = "https://github.com/nvim-neotest/neotest" },
  -- golang test
  -- this suffers from the same broad recursive search that vstest does... another pr?
	-- { src = "https://github.com/fredrikaverpil/neotest-golang" },
})

-- vim.o.shell = '/bin/bash -l'
-- vim.g.clipboard = {
--     name = 'iTerm2 copy',
--     copy = {
--         ['+'] = {'bash', '-c', '~/.iterm2/it2copy>$SSH_TTY'},
--         ['*'] = {'bash', '-c', '~/.iterm2/it2copy>$SSH_TTY'}
--     },
--     paste = {['+'] = 'true', ['*'] = 'true'}
-- }

-- add this to .gitconfig for git d -d main working as expected
-- [diff]
--   tool = nvim_difftool
-- [difftool "nvim_difftool"]
--     cmd = nvim -c \"set diff\" -c \"silent! DiffTool $LOCAL $REMOTE\"
-- vim.cmd("packadd nvim.difftool")
require("vim-options")
require("vim-remaps")
require("new_theme")
require("projectionizer")
require("commandwindow")
require("plugins.harpoon")
require("plugins.treesitter")
require("plugins.git")
require("plugins.oil")
require("plugins.autocomplete")
require("plugins.fzf")
-- require("plugins.telescope")
require("plugins.lsp")
require("plugins.ltex")
require("plugins.git")
require("plugins.markdown-preview")
require("plugins.markview")
require("plugins.images")
require("plugins.neotest")
require("plugins.debug")
require("plugins.dockyard")
-- make sure to exclude dockyard toggleterm sh terms
require("termbuf").setup({
	exclude = function(bufnr)
		local name = vim.api.nvim_buf_get_name(bufnr)
		return name:find("#toggleterm#") ~= nil and name:find("docker exec %-it ") ~= nil
	end,
})
-- pretty interesting to play around with but not for now i think..
-- require("agentic").setup({
-- 	provider = "codex-acp",
-- 	windows = {
-- 		position = "right",
-- 		width = "100%",
-- 	},
-- })
--
-- local agentic = require("agentic")
--
-- vim.keymap.set({ "n" }, "<leader>l", function()
-- 	agentic.toggle()
-- end)
--
-- vim.keymap.set({ "n", "v", "i" }, "<C-'>", function()
-- 	require("agentic").restore_session()
-- end)

-- for printing
-- vim.cmd("colorscheme polar");
--
--
--
-- vim.keymap.set('n', '<leader>di', function()
--   local remote_branch = vim.fn.system('git rev-parse --abbrev-ref @{upstream} 2>/dev/null'):gsub('\n', '')
--   if remote_branch == '' then
--     vim.notify('No upstream branch set', vim.log.levels.WARN)
--     return
--   end
--   local chan = vim.fn.termopen(vim.o.shell)
--   -- Send the git difftool command
--   vim.fn.chansend(chan, 'git d -d ' .. remote_branch .. '\n')
-- end, { desc = 'Git difftool vs upstream' })
require("vim._core.ui2").enable({})



-- currently issues without this sadly...
-- https://github.com/BeniLeuz/dotfiles/issues/30
-- NVIM_APPNAME=nvim-remote "$HOME/.local/share/nvim-remote/releases/nightly-v0.13.0-linux-x86_64/bin/nvim" .

