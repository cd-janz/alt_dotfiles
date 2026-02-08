vim.api.nvim_create_autocmd({ "TextChanged", "FocusLost" }, {
	group = vim.api.nvim_create_augroup("AutoSave", { clear = true }),
	pattern = "*",
	callback = function()
		local excluded = {
			"TelescopePrompt",
		}
		if vim.tbl_contains(excluded, vim.bo.filetype) then
			return
		end
		if vim.bo.modified and vim.bo.buftype == "" and vim.fn.filereadable(vim.fn.expand("%")) == 1 then
			vim.cmd("silent! update")
		end
	end,
})

vim.api.nvim_create_autocmd("BufWritePost", {
	callback = function()
		require("lint").try_lint()
	end,
})
