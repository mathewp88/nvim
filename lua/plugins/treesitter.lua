vim.pack.add({ {
	src = "https://github.com/nvim-treesitter/nvim-treesitter",
	version = "main",
} })

require("nvim-treesitter").install({
	"lua",
	"python",
	"regex",
})

-- nvim-treesitter (main) only manages parsers; highlighting must be started per buffer.
vim.api.nvim_create_autocmd("FileType", {
	callback = function(ev)
		local ok, ts = pcall(require, "nvim-treesitter")
		if not ok then
			return
		end

		local lang = vim.treesitter.language.get_lang(ev.match)
		if not lang then
			return
		end

		local function start()
			if vim.api.nvim_buf_is_valid(ev.buf) then
				pcall(vim.treesitter.start, ev.buf, lang)
			end
		end

		if vim.tbl_contains(ts.get_installed(), lang) then
			start()
		elseif vim.tbl_contains(ts.get_available(), lang) then
			-- install the parser, then highlight the buffer that triggered it
			ts.install(lang):await(function()
				vim.schedule(start)
			end)
		end
	end,
})
