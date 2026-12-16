require('ajb.options')
require('ajb.keymaps')
local autocmd = vim.api.nvim_create_autocmd

-- hightlight on yank
--  See `:help vim.highlight.on_yank()`
autocmd("TextYankPost", {
    pattern = "*",
    callback = function()
        vim.highlight.on_yank({
            higroup = "IncSearch",
            timeout = 100,
        })
    end,
})

-- remove trailing whitespace on save
autocmd({ "BufWritePre" }, {
    pattern = "*",
    callback = function()
        if vim.g.autoremove_trailing_whitespace then
            local prev_cursor_pos = vim.api.nvim_win_get_cursor(0)
            local prev_search = vim.fn.getreg("/")
            vim.cmd("%s/\\s\\+$//e")
            vim.fn.setreg("/", prev_search)
            vim.api.nvim_win_set_cursor(0, prev_cursor_pos)
        end
    end,
})

autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
    callback = Load_lspconfig_keymaps
})

-- autocmd("BufReadPre", {
--     once = true,
--     callback = function()
--         vim.cmd.packadd("persistence.nvim")
--         require("persistence").setup({
--             condition = function()
--                 print("Teste")
--                 return false
--                 -- return #vim.v.argv <= 2
--             end,
--             save_when = function()
--                 print("Teste")
--                 return false
--                 -- return #vim.v.argv <= 2
--             end,
--         })
--     end,
-- })
--
-- autocmd("VimEnter", {
--     group = vim.api.nvim_create_augroup("restore_session", { clear = true }),
--     callback = function()
--         if (#vim.v.argv <= 2) then
--             require("persistence").load()
--         end
--     end,
--     nested = true,
-- })
