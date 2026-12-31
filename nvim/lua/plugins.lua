-- Update Tree-sitter parsers after nvim-treesitter is updated
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(event)
        local name, kind = event.data.spec.name, event.data.kind

        if name == "nvim-treesitter" and kind == "update" then
            if not event.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end

            vim.cmd("TSUpdate")
        end
    end,
    desc = "Run plugin hooks",
})

vim.pack.add({
    "https://github.com/rebelot/kanagawa.nvim",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/ibhagwan/fzf-lua",
    "https://github.com/stevearc/oil.nvim",
    "https://github.com/nvim-mini/mini.diff",
    "https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

vim.cmd.colorscheme("kanagawa")

-- Fuzzy finder
local fzf_actions = require("fzf-lua.actions")

-- Open the selected files in a split in the given direction (same as <leader>w{h,j,k,l})
local function fzf_split(vimcmd)
    return function(selected, opts)
        fzf_actions.vimcmd_entry(vimcmd, selected, opts, true)
    end
end

require("fzf-lua").setup({
    actions = {
        files = {
            true, -- Inherit the default actions
            ["ctrl-h"] = fzf_split("leftabove vsplit"),
            ["ctrl-j"] = fzf_split("rightbelow split"),
            ["ctrl-k"] = fzf_split("leftabove split"),
            ["ctrl-l"] = fzf_split("rightbelow vsplit"),
        },
    },
})

-- File explorer (also used when opening a directory)
require("oil").setup({
    default_file_explorer = true,
    keymaps = {
        -- Open the entry in a new right split, keeping focus on Oil
        ["<C-l>"] = {
            callback = function()
                local oil_win = vim.api.nvim_get_current_win()

                require("oil").select({ vertical = true, split = "belowright" }, function(err)
                    if not err and vim.api.nvim_win_is_valid(oil_win) then
                        vim.api.nvim_set_current_win(oil_win)
                    end
                end)
            end,
            desc = "Open the entry in a right split, keeping focus",
        },
    },
    view_options = {
        show_hidden = true,
    },
})

-- Git changes in the sign column (display only; Git operations are done on the command line)
require("mini.diff").setup({
    view = {
        -- Use signs instead of coloring line numbers, which is the default when 'number' is on
        style = "sign",
    },
    -- Disable all keymaps, such as gh (stage hunks) and gH (reset hunks)
    mappings = {
        apply = "",
        reset = "",
        textobject = "",
        goto_first = "",
        goto_prev = "",
        goto_next = "",
        goto_last = "",
    },
})

-- Language servers (installed outside Neovim)
vim.lsp.enable({ "pyright", "clangd" })

-- Apply side effects of LSP completion items, such as auto-imports and snippets
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        if client and client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
        end
    end,
    desc = "Enable LSP completion",
})

-- Tree-sitter parsers and highlighting
-- markdown and markdown_inline are used by render-markdown.nvim
require("nvim-treesitter").install({ "python", "cpp", "typescript", "tsx", "markdown", "markdown_inline" })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "python", "c", "cpp", "typescript", "typescriptreact" },
    callback = function(args)
        -- Show the file first, because loading highlight queries can take a while (e.g. C++)
        vim.schedule(function()
            if not vim.api.nvim_buf_is_valid(args.buf) then
                return
            end

            vim.cmd.redraw()
            vim.treesitter.start(args.buf)
        end)
    end,
    desc = "Enable Tree-sitter highlighting",
})
