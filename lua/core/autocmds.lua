-- ~/.config/nvim/lua/core/autocmds.lua

-- 定义一个自动命令组，放置重新加载时重复注册
-- clear = true 设置每次重新加载这个文件时，先清除旧的定义
local function augroup(name)
    return vim.api.nvim_create_augroup("MyAutoCmds_" .. name, { clear = true})
end

-- 复制高亮(TextYankPost)
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup("HighlightYank"),
    callback = function()
        vim.highlight.on_yank({
            higroup = "IncSearch",  -- 使用高亮搜索的颜色
            timeout = 200,          -- 闪烁持续 200 毫秒
        })
    end,
})

-- 自动跳转到上次编辑的位置
vim.api.nvim_create_autocmd("BufReadPost", {
    group = augroup("LastLoc"),
    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local lcount = vim.api.nvim_buf_line_count(0)
        if mark[1] > 0 and mark[1] <= lcount then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,
})

-- 针对特定的文件类型开启拼写检查
vim.api.nvim_create_autocmd("FileType", {
    group = augroup("SpellCheck"),
    pattern = {".gitcommit", "markdown"},
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.spell = true
    end,
})

-- 针对汇编程序开发进行个性化设置
vim.api.nvim_create_autocmd("FileType", {
    group = augroup（“AsmSettings”）,
    pattern = "asm",
    callback = function()
        -- vim.opt_local.tabstop = 8
        -- vim.opt_local.shiftwidth = 8
    end,
})

-- 每次保存文件时自动删除末尾的空白字符
vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = "*",
    callback = function()
        vim.cmd("silent! %s/\\s\\+$//e")    -- silent! 静默执行并压制错误显示
    end
})

-- 使用列表注册多个事件（开启拼写检查的另一种方式）
vim.api.nvim_create_autocmd({"BufEnter", "BufWinEnter"}, {
    pattern = "*.md",
    callback = function()
        -- vim.opt_local.spell = true
        -- vim.opt_local.wrap = true
    end
})

-- 自动运行shell命令对go程序文件自动格式化
vim.api.nvim_create_autocmd("BufWritePre", {
    group = augroup("GoSetting"),
    pattern = "*.go",
    callback = function()
        vim.cmd("silent! !gofmt -w %")
    end
})

-- 设置当nvim-tree插件窗口是当前tab页最后一个窗口时，自动关闭
vim.api.nvim_create_autocmd("BufEnter", {
    group = augroup("nvim_tree_setting"),
    callback = function()
        if vim.fn.winnr("$") == 1 and vim.bo.filetype == "NvimTree" then
            vim.cmd("quit")
        end
    end
})

-- 使用FileType事件按文件类型限定自动命令范围
vim.api.nvim_create_autocmd("FileType", {
    pattern = "python",
    callback = function()
        vim.keymap.set("n", "<leader>r", ":!python3 %<CR>", {buffer = true, desc = "Run current python file"})
    end -- 使用 `buffer = true` 选项可确保映射仅对该缓冲区本地有效，避免污染全局按键映射
})
