-- Switch to the English input source when leaving Insert mode
local english = "com.apple.keylayout.US"

if vim.fn.executable("macism") == 1 then
    vim.api.nvim_create_autocmd("InsertLeave", {
        callback = function()
            vim.system({ "macism" }, { text = true }, function(result)
                local current = vim.trim(result.stdout or "")

                -- Do nothing if the input source is already English
                if result.code == 0 and current ~= "" and current ~= english then
                    vim.system({ "macism", english })
                end
            end)
        end,
        desc = "Switch to the English input source",
    })
end
