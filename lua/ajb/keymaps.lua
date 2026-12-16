local map = vim.keymap.set


function Load_primary_keymaps(builtin)
    map("n", "<leader>qS", function() require("persistence").select() end)

    map("n", "<leader>E", vim.cmd.Ex)

    map("n", "J", "mzJ`z")

    -- center the line in the screen of the previous/next match
    map("n", "n", "nzzzv")
    map("n", "N", "Nzzzv")

    map("x", "<leader>p", '"_dP')
    map({ "n", "v" }, "<leader>d", '"_d')
    map({ "n", "v" }, "<leader>D", '"_D')
    map({ "n", "v" }, "<leader>c", '"_c')
    map({ "n", "v" }, "<leader>C", '"_C')
    map({ "n", "v" }, "<leader>x", '"_x')
    map({ "n", "v" }, "<leader>X", '"_X')
    map({ "n", "v" }, "<leader>s", '"_s')

    -- use ctrl + C to copy to OS clipboard
    map({ "n", "v" }, "<C-c>", '"+y')

    -- move lines https://vimtricks.com/p/vimtrick-moving-lines/
    map("n", "<a-j>", "<cmd>m .+1<CR>", { silent = true })
    map("n", "<a-k>", "<cmd>m .-2<CR>", { silent = true })
    map("i", "<a-j>", "<Esc><cmd>m .+1<CR>gi", { silent = true })
    map("i", "<a-k>", "<Esc><cmd>m .-2<CR>gi", { silent = true })

    -- use alt + k/j to move current line up/down
    map("v", "<a-k>", ":m '<-2<CR>gv", { silent = true })
    map("v", "<a-j>", ":m '>+1<CR>gv", { silent = true })

    -- select (visual) last change
    map("n", '<leader>vp', '`[v`]')

    -- alias to :w with directory creation
    -- map("n", "<leader>W", "<cmd>w! ++p<CR>", { silent = true })

    -- clear search
    -- I prefer to not use ESC to avoid clearing by accident
    map("n" , "<leader>cs", function()
        vim.fn.setreg("/", "")
    end)

    -- Keybinds to make split navigation easier.
    --  Use CTRL+<hjkl> to switch between windows
    --
    --  See `:help wincmd` for a list of all window commands
    map("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
    map("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
    map("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
    map("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

    -- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
    -- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
    -- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
    -- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
    -- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

    -- remap Q to replay last macro...
    map('n', 'Q', function()
        local reg = vim.fn.reg_recorded()
        return reg == '' and '' or ('@' .. reg)
    end, { expr = true })

    -- ... and leader + Q add/remove another cursor
    map("n", "<leader>Q", "Q", { desc = "Move focus to the left window" })

    -- clear all cursors
    map("n", "<a-q>", "<c-l>", { desc = "Clear All Cursors" })

    -- toggle autoremove trailing whitespace
    map({ "n", "v" }, "<leader>trw", function()
        local new_state = not vim.g.toggle_autoremove_whitespace 
        vim.g.toggle_autoremove_whitespace = new_state
        print("AutoRemove Trailing Whitespace " .. ( new_state and 'On' or 'Off' ))
    end)

    -- toggle word wrap
    map({ "n", "v" }, "<leader>tw", function()
        local new_state = not vim.opt.wrap
        vim.opt.wrap = new_state
        print("Word Wrap " .. ( new_state and 'On' or 'Off' ))
    end)

    -- toggle relativenumber
    map({ "n", "v" }, "<leader>trn", function()
        local new_state = not vim.opt.relativenumber
        vim.opt.relativenumber = new_state
        print("Relative Number " .. ( new_state and 'On' or 'Off' ))
    end, { silent = true })

end

function Load_telescope_keymaps(builtin)
    map("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
    map("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })
    map("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
    map("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
    map("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
    map("v", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
    map("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
    map("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
    map("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
    map("n", "<leader>s.", builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
    map('n', '<leader>sc', builtin.commands, { desc = '[S]earch [C]ommands' })
    map("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })

    -- Slightly advanced example of overriding default behavior and theme
    map("n", "<leader>/", function()
        -- You can pass additional configuration to Telescope to change the theme, layout, etc.
        builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
            winblend = 10,
            previewer = false,
        }))
    end, { desc = "[/] Fuzzily search in current buffer" })

    -- See `:help telescope.builtin.live_grep()` for information about particular keys
    map("n", "<leader>s/", function()
        builtin.live_grep({
            grep_open_files = true,
            prompt_title = "Live Grep in Open Files",
        })
    end, { desc = "[S]earch [/] in Open Files" })

    -- Shortcut for searching your Neovim configuration files
    map("n", "<leader>sn", function()
        builtin.find_files({ cwd = vim.fn.stdpath("config") })
    end, { desc = "[S]earch [N]eovim files" })
end

function Load_harpoon_keymaps(harpoon)
    map("n", "<leader>A", function() harpoon:list():prepend() end)
    map("n", "<leader>a", function() harpoon:list():add() end)
    map("n", "<a-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

    map("n", "<C-1>", function() harpoon:list():select(1) end)
    map("n", "<C-2>", function() harpoon:list():select(2) end)
    map("n", "<C-3>", function() harpoon:list():select(3) end)
    map("n", "<C-4>", function() harpoon:list():select(4) end)
    map("n", "<leader><C-1>", function() harpoon:list():replace_at(1) end)
    map("n", "<leader><C-2>", function() harpoon:list():replace_at(2) end)
    map("n", "<leader><C-3>", function() harpoon:list():replace_at(3) end)
    map("n", "<leader><C-4>", function() harpoon:list():replace_at(4) end)

    map("n", "<C-h>", function() harpoon:list():prev() end)
    map("n", "<C-l>", function() harpoon:list():next() end)
end

function Load_fugitive_keymaps()
    map("n", "<leader>gs", vim.cmd.Git)
end

function Load_conform_keymaps()
    map(
        { 'n', 'v' },
        '<leader>f',
        function()
            require('conform').format { async = true }
        end,
        { desc = '[F]ormat buffer' }
    )
end

function Load_gitsigns_keymaps(bufnr,gitsigns)
    local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
    end

    -- Navigation
    map("n", "]c", function()
        if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
        else
            gitsigns.nav_hunk("next")
        end
    end, { desc = "Jump to next git [c]hange" })

    map("n", "[c", function()
        if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
        else
            gitsigns.nav_hunk("prev")
        end
    end, { desc = "Jump to previous git [c]hange" })

    -- visual mode
    map("v", "<leader>hs", function()
        gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, { desc = "git [s]tage hunk" })
    map("v", "<leader>hr", function()
        gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, { desc = "git [r]eset hunk" })

    -- normal mode
    map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "git [s]tage hunk" })
    map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "git [r]eset hunk" })
    map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "git [S]tage buffer" })
    map("n", "<leader>hu", gitsigns.stage_hunk, { desc = "git [u]ndo stage hunk" })
    map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "git [R]eset buffer" })
    map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "git [p]review hunk" })
    map("n", "<leader>hb", gitsigns.blame_line, { desc = "git [b]lame line" })
    map("n", "<leader>hd", gitsigns.diffthis, { desc = "git [d]iff against index" })
    map("n", "<leader>hD", function()
        gitsigns.diffthis("@")
    end, { desc = "git [D]iff against last commit" })

    -- Toggles
    map("n", "<leader>tgb", gitsigns.toggle_current_line_blame, { desc = "[T]oggle [g]it show [b]lame line" })
    map("n", "<leader>tgD", gitsigns.preview_hunk_inline, { desc = "[T]oggle [g]it show [D]eleted" })
end

function Load_lspconfig_keymaps(event, supports_inlay_hints)
    local map = function(keys, func, desc, mode)
        mode = mode or "n"
        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    -- Rename the variable under your cursor.
    --  Most Language Servers support renaming across files, etc.
    map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame")

    -- Execute a code action, usually your cursor needs to be on top of an error
    -- or a suggestion from your LSP for this to activate.
    map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction", { "n", "x" })

    -- Find references for the word under your cursor.
    map("<leader>gr", require("telescope.builtin").lsp_references, "[G]oto [R]eferences")

    -- Jump to the implementation of the word under your cursor.
    --  Useful when your language has ways of declaring types without an actual implementation.
    map("<leader>gi", require("telescope.builtin").lsp_implementations, "[G]oto [I]mplementation")

    -- Jump to the definition of the word under your cursor.
    --  This is where a variable was first declared, or where a function is defined, etc.
    --  To jump back, press <C-t>.
    map("<leader>gd", require("telescope.builtin").lsp_definitions, "[G]oto [D]efinition")

    -- WARN: This is not Goto Definition, this is Goto Declaration.
    --  For example, in C this would take you to the header.
    map("<leader>gD", vim.lsp.buf.declaration, "[G]oto [D]eclaration")

    -- Fuzzy find all the symbols in your current document.
    --  Symbols are things like variables, functions, types, etc.
    map("<leader>gO", require("telescope.builtin").lsp_document_symbols, "Open Document Symbols")

    -- Fuzzy find all the symbols in your current workspace.
    --  Similar to document symbols, except searches over your entire project.
    map("<leader>gW", require("telescope.builtin").lsp_dynamic_workspace_symbols, "Open Workspace Symbols")

    -- Jump to the type of the word under your cursor.
    --  Useful when you're not sure what type a variable is and you want to see
    --  the definition of its *type*, not where it was *defined*.
    map("<leader>gty", require("telescope.builtin").lsp_type_definitions, "[G]oto [T][y]pe Definition")

    if supports_inlay_hints then
        map("<leader>tih", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
        end, "[T]oggle [I]nlay [H]ints")
    end
end
