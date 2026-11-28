require("catppuccin").setup({
	flavour = "auto",
	background = { dark = "frappe", light = "latte" },
	transparent_background = true,
	float = {
		transparent = true,
		solid = false,
	},
})

vim.api.nvim_create_autocmd("OptionSet", {
	pattern = "background",
	command = "colorscheme catppuccin-nvim",
})

vim.cmd.colorscheme "catppuccin-nvim"
