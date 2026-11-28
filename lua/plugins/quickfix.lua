vim.api.nvim_create_autocmd("FileType", {
	pattern = "qf",
	callback = function(ev)
		vim.api.nvim_create_autocmd("CursorMoved", {
			buffer = ev.buf,
			callback = function()
				local line = vim.fn.line(".")
				if vim.fn.getqflist({ idx = 0 }).idx ~= line then
					vim.fn.setqflist({}, "a", { idx = line })
				end
			end,
		})
	end,
})
