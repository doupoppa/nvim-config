-- lua/core/options.lua

local opt = vim.opt

-- 设置行号
opt.number = true               -- 显示行号
opt.relativenumber = true       -- 相对行号
opt.cursorline = true           -- 高亮光标所在的行 
opt.termguicolors = true        -- 开启24位RGB彩色支持
opt.signcolumn = "yes"          -- 为诊断、Git差异、LSP标记启用专用列

-- 设置缩进与制表
opt.tabstop = 4                 -- 1个tab = 4个空格
opt.shiftwidth = 4              -- 缩进宽度 = 4个空格
opt.expandtab = true            -- 将tab转换为空格
opt.smartindent = true          -- 智能缩进


-- 配置搜索行为
opt.incsearch = true
opt.hlsearch = true
opt.ignorecase = true           -- 搜索忽略大小写
opt.smartcase = true            -- 输入大写则精确匹配

-- 行为习惯
opt.wrap = false                -- 自动换行
opt.mouse = 'a'                 -- 允许鼠标点击和滚动
opt.clipboard = "unnamedplus"   -- 始终使用系统剪贴板（配合xclip）

-- 配置屏幕显示
opt.scrolloff = 8               -- 确保在代码间导航时不会一直滚动到屏幕最顶端或最底端
opt.sidescrolloff = 8
opt.cmdheight = 1                -- 控制状态消息的显示空间大小

-- 配置窗口行为
opt.splitbelow = true           -- 新建水平分屏出现在当前窗口下方
opt.splitright = true           -- 新建垂直分屏出现在当前窗口右方

-- 配置默认编码
opt.encoding = "utf-8"


-- 禁用备份文件、交换文件、撤销文件
-- opt.backup = false
-- opt.swapfile = false
-- opt.undofile = false

-- 其他设置
opt.timeoutlen = 300            -- 降低更新时间，让插件更快相应
opt.updatetime = 300            -- 设置响应时间
