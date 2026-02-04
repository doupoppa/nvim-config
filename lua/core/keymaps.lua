-- lua/core/keymaps.lua

-- 简写函数，方便阅读
local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ====== 基础操作 ======
keymap("n", "<leader>w", ":w<CR>", opts)        -- 快速保存 (空格 + w) 
keymap("n", "<leader>q", ":q<CR>", opts)        -- 快速退出 (空格 + q)
keymap("n", "<leader>x", ":bd<CR>", {desc = "Close buffer" })    -- 关闭当前缓冲区
keymap("i", "jk", "<Esc>", { desc = "Exit insert mode" })
keymap("v", "<leader>y", '"+y', { desc = "Yank to system clipboard" })

-- 取消搜索高亮 (按 ESC)
-- 默认搜索后会一直高亮，按 ESC 取消很清爽
keymap("n", "<Esc>", ":nohlsearch<CR>", opts)

-- ====== 窗口相关 ======
-- 分屏 (空格 + v 垂直分屏, 空格 + s 水平分屏)
keymap("n", "<leader>v", "<C-w>v", opts)
keymap("n", "<leader>s", "<C-w>s", opts)
-- 窗口跳转 (Ctrl + hjkl)
-- 让你不再需要按 Ctrl+w 然后再按方向
keymap("n", "<C-h>", "<C-w>h", opts) -- 左
keymap("n", "<C-j>", "<C-w>j", opts) -- 下
keymap("n", "<C-k>", "<C-w>k", opts) -- 上
keymap("n", "<C-l>", "<C-w>l", opts) -- 右
