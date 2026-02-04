-- lua/utils/init.lua

local M = {}

-- 一个通用的打印函数，方便调试（比print更整洁）
function M.dump(o)
    if type(o) == 'table' then
        local s = '{ '
        for k, v in pairs(o) do 
            if type(k) ~= 'number' then k = '"' ..k.. '"' end
            s = s .. '['..k..'] = ' .. M.dump(v) .. ','
        end
        return s .. '} '
    else 
        return tostring(o)
    end
end


-- 检查是否处于git仓库中（未来用于配置插件）
function M.is_git_repo()
    local git_dir = vim.fn.finddir(".git", ".;")    -- 从当前目录开始向父目录递归搜索
    return git_dir and #git_dir > 0
end

return M
