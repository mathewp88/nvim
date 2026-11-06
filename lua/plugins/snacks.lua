vim.keymap.set("n", "<leader>gg", function()
	Snacks.lazygit()
end, { desc = "Lazygit" })

vim.keymap.set("n", "<leader>gl", function()
	Snacks.lazygit.log()
end, { desc = "Lazygit log" })

vim.keymap.set("n", "<leader>gf", function()
	Snacks.lazygit.log_file()
end, { desc = "Lazygit file history" })

local function toggle_terminal()
	Snacks.terminal.toggle(nil, { win = { position = "float", border = "rounded" } })
end

vim.keymap.set("n", "<leader>tt", toggle_terminal, { desc = "Toggle terminal" })
vim.keymap.set({ "n", "t" }, "<M-t>", toggle_terminal, { desc = "Toggle terminal" })
