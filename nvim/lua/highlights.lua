local group = vim.api.nvim_create_augroup("UserHighlights", { clear = true })

-- Use terminal background
local function apply_highlights()
    -- Show filler lines (~) like other non-text characters, as Neovim does by default
    vim.api.nvim_set_hl(0, "EndOfBuffer", { link = "NonText" })

    local transparent_groups = {
        "Normal",
        "NormalNC",
        "SignColumn",
        "LineNr",
        "CursorLineNr",
        "EndOfBuffer",
        "TabLineFill",
        "MiniDiffSignAdd",
        "MiniDiffSignChange",
        "MiniDiffSignDelete",
        "DiagnosticSignError",
        "DiagnosticSignWarn",
        "DiagnosticSignInfo",
        "DiagnosticSignHint",
    }

    -- Keep the other attributes, such as fg and bold, and remove only the background
    for _, name in ipairs(transparent_groups) do
        local highlight = vim.api.nvim_get_hl(0, { name = name, link = false })
        highlight.bg = nil
        highlight.ctermbg = nil
        vim.api.nvim_set_hl(0, name, highlight)
    end

    -- Match the completion menu with floating windows, such as diagnostics.
    -- Copy the resolved colors instead of linking, because some colorschemes link NormalFloat to Pmenu
    local float = vim.api.nvim_get_hl(0, { name = "NormalFloat", link = false })
    local float_border = vim.api.nvim_get_hl(0, { name = "FloatBorder", link = false })

    for _, name in ipairs({ "Pmenu", "PmenuKind", "PmenuExtra", "PmenuSbar" }) do
        vim.api.nvim_set_hl(0, name, float)
    end
    vim.api.nvim_set_hl(0, "PmenuBorder", float_border)
end

apply_highlights()

vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = apply_highlights,
    desc = "Reapply custom highlights after changing colorscheme",
})
