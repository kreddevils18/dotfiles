-- Safe require with error handling
local function safe_require(mod)
  local ok, err = pcall(require, mod)
  if not ok then
    vim.notify("Failed to load: " .. mod .. "\n" .. err, vim.log.levels.ERROR)
  end
  return ok
end

safe_require("plugins.setup")
safe_require("core.options")
safe_require("core.keymaps")
safe_require("plugins.colorscheme")
safe_require("plugins.lualine")
safe_require("plugins.autopairs")
safe_require("plugins.nvim-tree")
safe_require("plugins.mason")
safe_require("plugins.gitsigns")
safe_require("plugins.fuzzy_telescope")
safe_require("plugins.nvim-cmp")
safe_require("plugins.nvim-treesitter")
safe_require("plugins.comment")
safe_require("plugins.null-ls")
safe_require("plugins.lsp.mason-lspconfig")

