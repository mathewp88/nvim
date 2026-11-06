vim.pack.add({ "https://github.com/MeanderingProgrammer/render-markdown.nvim" })

-- Renders headings, code blocks, lists, tables and checkboxes in-buffer.
-- Only attaches to markdown buffers, so it costs nothing elsewhere.
require("render-markdown").setup({
	file_types = { "markdown" },
})
