local M = {}

local MAX_NAME_WIDTH = 24

local function truncate_right(text, max_width)
    if vim.fn.strdisplaywidth(text) <= max_width then
        return text
    end

    local ellipsis = "…"
    local available_width = max_width - vim.fn.strdisplaywidth(ellipsis)
    local result = {}
    local current_width = 0

    for index = 0, vim.fn.strchars(text) - 1 do
        local char = vim.fn.strcharpart(text, index, 1)
        local char_width = vim.fn.strdisplaywidth(char)

        if current_width + char_width > available_width then
            break
        end

        table.insert(result, char)
        current_width = current_width + char_width
    end

    return table.concat(result) .. ellipsis
end

-- Directory name of an Oil buffer, such as "dotfiles/"
local function get_oil_dirname(buffer)
    if vim.bo[buffer].filetype ~= "oil" then
        return nil
    end

    local ok, oil = pcall(require, "oil")

    if not ok then
        return nil
    end

    local directory = oil.get_current_dir(buffer)

    if not directory then
        return nil
    end

    local trimmed = directory:gsub("[/\\]+$", "")
    local dirname = vim.fn.fnamemodify(trimmed, ":t")

    if dirname == "" then
        dirname = trimmed
    end

    return dirname .. "/"
end

local function get_tab_filename(tabpage)
    local window = vim.api.nvim_tabpage_get_win(tabpage)
    local buffer = vim.api.nvim_win_get_buf(window)
    local oil_dirname = get_oil_dirname(buffer)

    if oil_dirname then
        return oil_dirname
    end

    local path = vim.api.nvim_buf_get_name(buffer)

    if path == "" then
        return "[No Name]"
    end

    local filename = vim.fn.fnamemodify(path, ":t")

    if filename == "" then
        return "[No Name]"
    end

    return filename
end

function M.render()
    local result = {}
    local current_tab = vim.api.nvim_get_current_tabpage()

    for _, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
        if tabpage == current_tab then
            table.insert(result, "%#TabLineSel#")
        else
            table.insert(result, "%#TabLine#")
        end

        local filename = get_tab_filename(tabpage)
        filename = truncate_right(filename, MAX_NAME_WIDTH)

        -- Escape percent signs used by the tabline format
        filename = filename:gsub("%%", "%%%%")

        table.insert(result, " " .. filename .. " ")
    end

    table.insert(result, "%#TabLineFill#")

    return table.concat(result)
end

_G.CustomTabline = function()
    return M.render()
end

-- Show the tabline only when multiple tabs exist
vim.o.showtabline = 1
vim.o.tabline = "%!v:lua.CustomTabline()"

return M
