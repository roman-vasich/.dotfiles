require("vim.lsp")

---@type vim.lsp.ClientConfig
local config = {
	cmd = { "terraform-ls", "serve" },
	filetypes = { "terraform", "tf", "terraform-vars" },
	root_markers = { ".terraform", ".git" },
	on_init = function(client)
		-- terroformls overres Treesitter with semantic tokens
		-- drop semanticTokensProvider
		client.server_capabilities.semanticTokensProvider = nil
	end,
}

return config
