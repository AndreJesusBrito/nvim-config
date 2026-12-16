require('ajb.keymaps')

local opt = vim.opt

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- set to true if you have a nerd font installed and selected in the terminal
vim.g.toggle_autoremove_whitespace = true

function Load_primary_options(builtin)

    -- [[ Setting options ]]
    --  See `:help vim.o`
    -- NOTE: You can change these options as you wish!
    --  For more options, you can see `:help option-list`

    -- Make line numbers default
    opt.number = true
    -- opt.relativenumber = true

    opt.wrap = false

    -- Enable mouse mode, can be useful for resizing splits for example!
    opt.mouse = 'a'

    -- Don't show the mode, since it's already in the status line
    opt.showmode = false

    opt.breakindent = true

    -- Enable undo/redo changes even after closing and reopening a file
    opt.undofile = true

    -- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
    opt.ignorecase = true
    opt.smartcase = true

    vim.o.signcolumn = 'yes'

    -- Decrease update time
    vim.o.updatetime = 100

    -- Decrease mapped sequence wait time
    vim.o.timeoutlen = 1000

    -- Configure how new splits should be opened
    opt.splitright = true
    opt.splitbelow = true

    opt.hlsearch = true

    -- Sets how neovim will display certain whitespace characters in the editor.
    --  See `:help 'list'`
    --  and `:help 'listchars'`
    --
    --  Notice listchars is set using `vim.opt` instead of `vim.o`.
    --  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
    --   See `:help lua-options`
    --   and `:help lua-guide-options`
    opt.list = true
    opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

    -- Preview substitutions live, as you type!
    opt.inccommand = 'split'

    -- Show which line your cursor is on
    opt.cursorline = true

    -- Minimal number of screen lines to keep above and below the cursor.
    opt.scrolloff = 0

    -- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
    -- instead raise a dialog asking if you wish to save the current file(s)
    -- See `:help 'confirm'`
    opt.confirm = true

    opt.smartindent = true
    opt.expandtab = true
    opt.tabstop = 4 -- Number of spaces that a <Tab> in the file counts for.
    opt.shiftwidth = 4 -- Number of spaces to use for each step of (auto)indent.
    opt.softtabstop = 4 -- Number of spaces that a <Tab> counts for while performing editing operations, like inserting a <Tab> or using <BS>.

    opt.smoothscroll = true
    -- disable nvim intro
    -- opt.shortmess:append("gI")
end

function Load_fallback_icons()
    return {
        cmd = "⌘",
        config = "🛠",
        event = "📅",
        ft = "📂",
        init = "⚙",
        keys = "🗝",
        plugin = "🔌",
        runtime = "💻",
        require = "🌙",
        source = "📄",
        start = "🚀",
        task = "📌",
        lazy = "💤 ",
    }
end

function Load_todo_comments_options()
    return {
        signs = false
    }
end

function Load_persistance_options()
    return {
        condition = function()
            -- return #vim.v.argv <= 2
            return false
        end,
        save_when = function()
            -- return #vim.v.argv <= 2
            return false
        end,
    }
end

function Load_nvim_autopairs_options()
    return {
        fast_wrap = {},
        disable_filetype = { "TelescopePrompt", "vim" },
    }
end

function Load_mini_ai_options(ai)
    return {
        mappings = {
          around_next = 'aa',
          inside_next = 'ii',
        },
        n_lines = 500,
        custom_textobjects = {
            F = ai.gen_spec.treesitter({
                a = "@function.outer",
                i = "@function.inner"
            }),

            o = ai.gen_spec.treesitter({
                a = { "@block.outer", "@conditional.outer", "@loop.outer" },
                i = { "@block.inner", "@conditional.inner", "@loop.inner" },
            }),

            -- useful for Markdown
            ['*'] = ai.gen_spec.pair('*', '*', { type = 'greedy' }),
            ['_'] = ai.gen_spec.pair('_', '_', { type = 'greedy' }),
        },
    }
end

function Load_mini_statusline_options()
    return {
        use_icons = vim.g.have_nerd_font
    }
end

function Load_conform_options()
    return {
        notify_on_error = false,
        format_on_save = function(bufnr)
            -- Disable "format_on_save lsp_fallback" for languages that don't
            -- have a well standardized coding style. You can add additional
            -- languages here or re-enable it for the disabled ones.
            local disable_filetypes = { c = true, cpp = true }
            if disable_filetypes[vim.bo[bufnr].filetype] then
                return nil
            else
                return {
                    timeout_ms = 500,
                    lsp_format = "fallback",
                }
            end
        end,
        formatters_by_ft = {
            rust = { 'rustfmt' },
            lua = { "stylua" },
            -- Conform can also run multiple formatters sequentially
            -- python = { "isort", "black" },
            --
            -- You can use 'stop_after_first' to run the first available formatter from the list
            -- javascript = { "prettierd", "prettier", stop_after_first = true },
        },
        default_format_opts = {
            lsp_format = 'fallback', -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
        },
    }
end

function Load_blink_options()
    return {
        keymap = {
            -- 'default' (recommended) for mappings similar to built-in completions
            --   <c-y> to accept ([y]es) the completion.
            --    This will auto-import if your LSP supports it.
            --    This will expand snippets if the LSP sent a snippet.
            -- 'super-tab' for tab to accept
            -- 'enter' for enter to accept
            -- 'none' for no mappings
            --
            -- For an understanding of why the 'default' preset is recommended,
            -- you will need to read `:help ins-completion`
            --
            -- No, but seriously. Please read `:help ins-completion`, it is really good!
            --
            -- All presets have the following mappings:
            -- <tab>/<s-tab>: move to right/left of your snippet expansion
            -- <c-space>: Open menu or open docs if already open
            -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
            -- <c-e>: Hide menu
            -- <c-k>: Toggle signature help
            --
            -- See :h blink-cmp-config-keymap for defining your own keymap
            preset = "default",

            ["<S-Tab>"] = { "select_prev", "fallback" },
            ["<Tab>"] = { "select_next", "fallback" },

            -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
            --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
        },

        appearance = {
            -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
            -- Adjusts spacing to ensure icons are aligned
            nerd_font_variant = "mono",
        },

        completion = {
            -- By default, you may press `<c-space>` to show the documentation.
            -- Optionally, set `auto_show = true` to show the documentation after a delay.
            documentation = { auto_show = false, auto_show_delay_ms = 500 },
        },

        sources = {
            default = { "lsp", "path", "snippets", "lazydev" },
            providers = {
                lazydev = { module = "lazydev.integrations.blink", score_offset = 100 },
            },
        },

        snippets = { preset = "luasnip" },

        -- Blink.cmp includes an optional, recommended rust fuzzy matcher,
        -- which automatically downloads a prebuilt binary when enabled.
        --
        -- By default, we use the Lua implementation instead, but you may enable
        -- the rust implementation via `'prefer_rust_with_warning'`
        --
        -- See `:help blink-cmp-config-fuzzy` for more information
        fuzzy = { implementation = "lua" },

        -- Shows a signature help window while you type arguments for a function
        signature = { enabled = true },
    }
end

function Load_gitsigns_options(gitsigns, opts)
    return {
        signs = {
            add = { text = "+" },
            change = { text = "~" },
            delete = { text = "_" },
            topdelete = { text = "‾" },
            changedelete = { text = "~" },
        },
        on_attach = function(bufnr)
            Load_gitsigns_keymaps(bufrn, gitsigns)
        end,
    }
end

function Load_nvim_treesitter_options()
    return {
        ensure_installed = {
            "bash",
            "c",
            "diff",
            "html",
            "lua",
            "luadoc",
            "markdown",
            "markdown_inline",
            "query",
            "vim",
            "vimdoc",
        },
        -- Autoinstall languages that are not installed
        auto_install = false,
        highlight = {
            enable = true,
            -- Some languages depend on vim's regex highlighting system (such as Ruby) for indent rules.
            --  If you are experiencing weird indenting issues, add the language to
            --  the list of additional_vim_regex_highlighting and disabled languages for indent.
            additional_vim_regex_highlighting = { "ruby" },
        },
        indent = {
            enable = true,
            disable = { "ruby" },
        },
    }
end
