---@module 'mason-tool-installer'
---@type MasonToolEntry[]
local ensure_installed = {
	-- Lua
	"lua_ls",
	"stylua",

	-- Yamls/JSONs
	"actionlint",
	"yamllint",
	"yamlfmt",
	"kube-linter",

	-- Go
	"gopls",
	"golangci-lint",
	-- Debugger for Go
	"delve",

	-- C/C++
	"clangd",
	"neocmakelsp",

	-- Python
	"ruff",

	-- SQL
	"sqlfluff",

	-- Sh/Bash
	"shellcheck",
	"bashls",

	-- Debugger
	"codelldb",

	-- Dockerfile
	"hadolint",

	-- Terraform
	"terraform-ls",
	"terraform",
	"tflint",

	-- JSON, Markdown
	"prettierd",

	-- TypeScript
	"ts_ls",
	"eslint",

	"pylsp",

	"misspell",
}

---@module 'lazy'
---@type LazySpec
local c = {
	{
		"mason-org/mason.nvim",
		---@module 'mason'
		---@type MasonSettings
		opts = {
			pip = {
				upgrade_pip = true,
			},
		},
		init = function(_)
			local pylsp = require("mason-registry").get_package("python-lsp-server")
			pylsp:on("install:success", function()
				local function mason_package_path(package)
					local path = vim.fn.resolve(vim.fn.stdpath("data") .. "/mason/packages/" .. package)
					return path
				end

				local path = mason_package_path("python-lsp-server")
				local command = path .. "/venv/bin/pip"
				local args = {
					"install",
					"-U",
					"pylsp-mypy",
				}

				require("plenary.job")
					:new({
						command = command,
						args = args,
						cwd = path,
					})
					:start()
			end)
		end,
		dependencies = {
			"jay-babu/mason-nvim-dap.nvim",
			"nvim-lua/plenary.nvim",
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		---@module 'mason-lspconfig'
		---@type MasonLspconfigSettings
		opts = {
			automatic_enable = true,
		},
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
	},
	{
		-- Convenient plugin to install all available Mason
		-- tools.
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		---@module 'mason-tool-installer'
		---@type MasonToolInstallerSettings
		opts = {
			ensure_installed = ensure_installed,
			["mason-lspconfig"] = true,
			-- Not installed. Perhaps worth considering later.
			["mason-null-ls"] = false,
			["mason-nvim-dap"] = true,
		},
		dependencies = {
			"mason-org/mason.nvim",
		},
	},
}

return c
