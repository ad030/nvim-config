vim.pack.add({
	{
		src = "https://github.com/nvim-treesitter/nvim-treesitter",
		version = "main",
	},
})

require("nvim-treesitter").setup()
require("nvim-treesitter").install({
	"c",
	"cpp",
	"doxygen",
	"java",
	"javascript",
	"markdown",
	"nix",
	"python",
	"tex",
	"typescript",
})

-- Run treesitter for every file
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})
