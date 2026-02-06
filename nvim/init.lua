-- Basic sanity
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true

vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.mouse = ""
vim.diagnostic.enable(false)

-- Built-in syntax highlighting
vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")

-- Lazy.nvim bootstrap
vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/lazy/lazy.nvim")

require("lazy").setup({
  -- Completion engine
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
    },
  },
  {
    "morhetz/gruvbox",
  }
})

vim.o.background = "dark"
vim.cmd("colorscheme gruvbox")

-- Completion setup
local cmp = require("cmp")

cmp.setup({
  completion = {
    autocomplete = false,  -- manual trigger only
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "buffer" },
  },
})


-- LSP setup (clangd)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

vim.lsp.config.clangd = {
  cmd = { "clangd" },
  capabilities = capabilities,
}

vim.lsp.enable("clangd")

-- Semantic highlighting (minimal)
vim.api.nvim_set_hl(0, "LspSemanticType", { fg="#D19A66" })       -- types like int, float, std::vector
vim.api.nvim_set_hl(0, "LspSemanticFunction", { fg="#61AFEF" })   -- functions
vim.api.nvim_set_hl(0, "LspSemanticVariable", { fg="#E06C75" })   -- variables

vim.keymap.set("i", "<C-h>", "<Left>", { noremap = true, silent = true })
vim.keymap.set("i", "<C-j>", "<Down>", { noremap = true, silent = true })
vim.keymap.set("i", "<C-k>", "<Up>", { noremap = true, silent = true })
vim.keymap.set("i", "<C-l>", "<Right>", { noremap = true, silent = true })
