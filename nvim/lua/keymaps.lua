local set = vim.keymap.set

-- Enable Ctrl-i
set("n", "<C-i>", "<C-i>")

-- File Explorer
set("n", "<leader>e", function()
    require("oil").open()
end)

-- Fuzzy Finder
set("n", "<leader>f", function()
    require("fzf-lua").files()
end)
set("n", "<leader>g", function()
    require("fzf-lua").live_grep()
end)

-- Markdown Rendering
set("n", "<leader>m", function()
    require("render-markdown").toggle()
end)

-- Focus Windows
set("n", "<leader>h", "<C-w>h")
set("n", "<leader>j", "<C-w>j")
set("n", "<leader>k", "<C-w>k")
set("n", "<leader>l", "<C-w>l")

--Increment / Decrement
set("n", "+", "<C-a>")
set("n", "-", "<C-x>")

-- Select
set("n", "<C-a>", "gg<S-v><S-g>")

-- OS Clipboard
set({ "n", "x" }, "<leader>y", '"+y')
set("n", "<leader><S-y>", '"+y$')
set({ "n", "x" }, "<leader>p", '"+p')
set({ "n", "x" }, "<leader><S-p>", '"+P')

-- Tabs
set("n", "<Tab>", "<cmd>tabnext<CR>")
set("n", "<S-Tab>", "<cmd>tabprev<CR>")

-- Diagnostics
set("n", "<C-h>", vim.diagnostic.open_float)

-- Open a New Line
set("i", "<C-k>", "<Esc><S-o>")
set("i", "<C-j>", "<Esc>o")
