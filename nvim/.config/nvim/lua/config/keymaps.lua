vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic message" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic message" })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic error messages" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic quickfix list" })

vim.keymap.set({ "n", "v" }, "<A-j>", "<C-d>zz", { desc = "Jump half viewpoint down" })
vim.keymap.set({ "n", "v" }, "<A-k>", "<C-u>zz", { desc = "Jump half viewpoint up" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

local function move_divider(move, forward, backward, amount)
	return function()
		local current = vim.fn.winnr()
		if vim.fn.winnr(forward) ~= current then
			move(current, amount)
			return
		end

		local neighbor = vim.fn.winnr(backward)
		if neighbor ~= current then
			move(neighbor, amount)
		end
	end
end

local separator = vim.fn.win_move_separator
local statusline = vim.fn.win_move_statusline

vim.keymap.set("n", "<C-S-h>", move_divider(separator, "l", "h", -3))
vim.keymap.set("n", "<C-S-l>", move_divider(separator, "l", "h", 3))
vim.keymap.set("n", "<C-S-j>", move_divider(statusline, "j", "k", 1))
vim.keymap.set("n", "<C-S-k>", move_divider(statusline, "j", "k", -1))

local function format(bufnr)
	vim.lsp.buf.format({
		bufnr = bufnr,
		async = bufnr == nil,
		filter = function(c)
			-- Use prettierd (NullLs) formatter
			return c.name ~= "ts_ls" and c.name ~= "eslint"
		end,
	})
end

vim.keymap.set("n", "<leader>f", function()
	format()
end, { desc = "Format current buffer" })
