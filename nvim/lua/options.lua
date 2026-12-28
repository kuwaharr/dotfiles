local opt = vim.opt

-- UI
opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.numberwidth = 4
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 5
opt.sidescrolloff = 5
opt.wrap = true
opt.laststatus = 3
opt.shortmess:append("I")
opt.showmatch = true
opt.matchtime = 1
opt.splitright = true
opt.splitbelow = true
opt.splitkeep = "screen"
vim.diagnostic.config({
    severity_sort = true,
    float = {
        border = "rounded",
        source = true,
        header = "",
        max_width = 80,
    },
})

-- Editing
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.smartindent = true
opt.virtualedit = "block"
opt.jumpoptions:append("view")
opt.mouse = ""
opt.timeoutlen = 300

-- Search and Completion
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"
opt.grepprg = "rg --vimgrep --smart-case --hidden -g '!.git/**'"
opt.wildmode = { "longest:full", "full" }
opt.completeopt = { "menu", "menuone", "noselect" }
opt.pumheight = 10
opt.pumborder = "rounded"
opt.autocomplete = true
opt.complete:append("o")

-- Files and Clipboard
opt.fileformats = { "unix", "dos" }
opt.undofile = true
opt.confirm = true
opt.clipboard = "unnamedplus"
