--- TABS
vim.keymap.set("n", "<leader>nt", ":tabn")
vim.keymap.set("n", "<leader>pt", ":tabp")
--- TODO-COMMENTS
vim.keymap.set("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next todo comment" })
vim.keymap.set("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })
--- BUFFER DELETION
vim.keymap.set("n", "<C-q>", function()
	local current_buf = vim.api.nvim_get_current_buf()
	local buffers = vim.fn.getbufinfo({ buflisted = 1 })
	if #buffers == 1 and buffers[1].bufnr == current_buf then
		vim.cmd("enew")
	else
		local alternate = vim.fn.bufnr("#")
		if alternate ~= -1 and vim.fn.buflisted(alternate) == 1 then
			vim.cmd("buffer " .. alternate)
		else
			vim.cmd("bprevious")
		end
	end
	pcall(vim.cmd, "bwipeout " .. current_buf)
end)
--- NEO-TREE
vim.keymap.set("n", "<C-m>", ":Neotree toggle<CR>", { desc = "Toggle NeoTree", silent = true })
vim.keymap.set("n", "<C-S-M>", ":Neotree focus<CR>", { desc = "Focus NeoTree", silent = true })
--- BUFFERLINE
for i = 1, 9 do
	vim.keymap.set("n", "<A-" .. i .. ">", function()
		require("bufferline").go_to(i)
	end)
end
--- HOVER
vim.keymap.set("n", "K", require("hover").open, { desc = "hover.nvim" })
vim.keymap.set("n", "<C-p>", function()
	require("hover").switch("previous")
end, { desc = "hover.nvim (previous source)" })
vim.keymap.set("n", "<C-n>", function()
	require("hover").switch("next")
end, { desc = "hover.nvim (next source)" })
vim.keymap.set("n", "<MouseMove>", require("hover").mouse, { desc = "hover.nvim (mouse)" })
--- SMART_SPLITS
vim.keymap.set("n", "<A-h>", require("smart-splits").resize_left)
vim.keymap.set("n", "<A-j>", require("smart-splits").resize_down)
vim.keymap.set("n", "<A-k>", require("smart-splits").resize_up)
vim.keymap.set("n", "<A-l>", require("smart-splits").resize_right)
vim.keymap.set("n", "<C-h>", require("smart-splits").move_cursor_left)
vim.keymap.set("n", "<C-j>", require("smart-splits").move_cursor_down)
vim.keymap.set("n", "<C-k>", require("smart-splits").move_cursor_up)
vim.keymap.set("n", "<C-l>", require("smart-splits").move_cursor_right)
vim.keymap.set("n", "<C-tab>", require("smart-splits").move_cursor_previous)
--- DAP
vim.keymap.set("n", "<leader>bp", ":DapToggleBreakpoint<CR>")
vim.keymap.set("n", "<leader>ds", ":DapNew<CR>")
vim.keymap.set("n", "<leader>dc", ":DapContinue<CR>")
vim.keymap.set("n", "<leader>do", ":DapStepOver<CR>")
vim.keymap.set("n", "<leader>di", ":DapStepInto<CR>")
--- INC-RENAME
vim.keymap.set("n", "<leader>rn", ":IncRename ")
--- DAP
vim.keymap.set("n", "<leader>bp", ":DapToggleBreakpoint<CR>")
vim.keymap.set("n", "<leader>ds", ":DapNew<CR>")
vim.keymap.set("n", "<leader>dc", ":DapContinue<CR>")
vim.keymap.set("n", "<leader>do", ":DapStepOver<CR>")
vim.keymap.set("n", "<leader>di", ":DapStepInto<CR>")
