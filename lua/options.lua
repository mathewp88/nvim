-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Basic editing
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.undofile = true
vim.opt.cmdheight = 0
vim.opt.wrap = false
-- vim.opt.updatetime = 50
vim.opt.fillchars = {
	eob = " ",
}
vim.opt.completeopt = "popup"

-- Indentation
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.inccommand = "split"

-- UI
vim.opt.scrolloff = 5
vim.opt.signcolumn = "yes"
vim.opt.showmode = false
vim.opt.termguicolors = true
vim.opt.winborder = "rounded"
vim.opt.completeopt:append("popup")

-- Window splitting
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Over SSH (or with no display) there is no clipboard tool, so copy through the
-- terminal with OSC 52. Paste never queries the terminal (that triggers Ghostty's
-- "allow clipboard read?" prompt and stalls in tmux); it returns what was last
-- copied. Use the terminal's own paste (Ctrl-Shift-V) for text from outside nvim.
if vim.env.SSH_TTY or vim.env.SSH_CONNECTION or not (vim.env.WAYLAND_DISPLAY or vim.env.DISPLAY) then
	local osc52 = require("vim.ui.clipboard.osc52")
	local last = { ["+"] = { { "" }, "v" }, ["*"] = { { "" }, "v" } }
	local function copy(reg)
		local send = osc52.copy(reg)
		return function(lines, regtype)
			last[reg] = { lines, regtype }
			send(lines, regtype)
		end
	end
	local function paste(reg)
		return function()
			return last[reg]
		end
	end
	vim.g.clipboard = {
		name = "OSC 52 (copy only)",
		copy = { ["+"] = copy("+"), ["*"] = copy("*") },
		paste = { ["+"] = paste("+"), ["*"] = paste("*") },
	}
end

-- Diagnostics
vim.api.nvim_create_autocmd("VimEnter", {
	once = true,
	callback = function()
		vim.schedule(function()
			vim.diagnostic.config({
				underline = true,
				virtual_text = true,
				severity_sort = true,
				update_in_insert = false,

				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = " ",
						[vim.diagnostic.severity.WARN] = " ",
						[vim.diagnostic.severity.INFO] = "󰌵 ",
						[vim.diagnostic.severity.HINT] = " ",
					},
				},
			})
		end)
	end,
})
