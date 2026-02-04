-- ~/.config/nvim/init.lua

-- 1. 加载全局设置 (Leader键, 文件类型修复)
require("core.global")

-- 2. 加载编辑器选项 (行号, 缩进)
require("core.options")

-- 3. 加载快捷键
require("core.keymaps")

-- 4. 加载自动命令
require("core.autocmds")

-- 5. 加载工具类
local ok, utils = pcall(require, "utils")
if not ok then
    vim.notify("not load utils!", vim.log.levels.ERROR)
end

-- 打印一条消息，确认加载成功 (调试用，以后可以删掉)
vim.notify("Neovim Config Loaded!", vim.log.levels.INFO)


-- 引导 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- LSP
  {"neovim/nvim-lspconfig"},
  -- Completion stack
  {"hrsh7th/nvim-cmp"},
  {"hrsh7th/cmp-nvim-lsp"},
  {"L3MON4D3/LuaSnip", build = "make install_jsregexp"},
  {"saadparwaiz1/cmp_luasnip"},
  {"rafamadriz/friendly-snippets"},
  -- Treesitter
  {"nvim-treesitter/nvim-treesitter", build = ":TSUpdate"},
  -- quality of life
  {"windwp/nvim-autopairs"},
  {"numToStr/Comment.nvim"},
  {"nvim-lua/plenary.nvim"},
  {"nvim-telescope/telescope.nvim", dependencies = {"nvim-lua/plenary.nvim"}},
  {"folke/trouble.nvim"},
  {"nvim-tree/nvim-web-devicons", lazy = false}
})

-- nvim-cmp 基本配置
local cmp = require("cmp")
local luasnip = require("luasnip")
require("luasnip.loaders.from_vscode").lazy_load() -- 载入 friendly-snippets

cmp.setup({
  snippet = {
    expand = function(args) luasnip.lsp_expand(args.body) end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<Tab>"]   = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
    ["<CR>"]    = cmp.mapping.confirm({ select = true }),
    ["<C-Space>"] = cmp.mapping.complete(),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "luasnip"  },
    { name = "buffer"   },
    { name = "path"     },
  },
})

-- Treesitter：安装 asm 解析器（若报错，进 nvim 后运行 :TSInstall asm）
require("nvim-treesitter.configs").setup({
  ensure_installed = { "asm" },
  highlight = { enable = true },
})

-- 自动配对
require("nvim-autopairs").setup({})
-- 注释
require("Comment").setup({})
-- Trouble（诊断面板）
require("trouble").setup({})

-- LSP：asm-lsp
-- 确保 asm-lsp 可在 shell 直接执行（已安装的话一般在 PATH 中）
local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Neovim 0.10 及以下：
lspconfig.asm_lsp.setup({
  cmd = {"asm-lsp"},                   -- 可写绝对路径
  filetypes = { "asm", "s", "S" },     -- GAS 常见后缀
  single_file_support = true,
  capabilities = capabilities,
  on_attach = function(_, bufnr)
    local map = function(m, lhs, rhs) vim.keymap.set(m, lhs, rhs, {buffer = bufnr}) end
    map("n", "K", vim.lsp.buf.hover)
    map("n", "gd", vim.lsp.buf.definition)
    map("n", "gr", vim.lsp.buf.references)
    map("n", "<leader>rn", vim.lsp.buf.rename)
    map("n", "<leader>ca", vim.lsp.buf.code_action)
    map("n", "<leader>e", vim.diagnostic.open_float)
    map("n", "[d", vim.diagnostic.goto_prev)
    map("n", "]d", vim.diagnostic.goto_next)
  end,
})

-- 文件类型联想（确保 .s/.S 识别为 asm）
vim.api.nvim_create_autocmd({"BufRead","BufNewFile"}, {
  pattern = {"*.s","*.S"},
  callback = function() vim.bo.filetype = "asm" end,
})

