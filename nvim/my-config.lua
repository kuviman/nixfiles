-- require "my-colorscheme".load()
require "onedark".load()

vim.opt.exrc = true

vim.opt.winborder = "rounded"
vim.g.mapleader = " "

if vim.g.neovide then
    vim.keymap.set({ "n", "v" }, "<C-=>",
        ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>",
        { desc = "Increase font size" })
    vim.keymap.set({ "n", "v" }, "<C-->",
        ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>",
        { desc = "Decrease font size" })
    vim.keymap.set({ "n", "v" }, "<C-0>",
        ":lua vim.g.neovide_scale_factor = 1.0<CR>",
        { desc = "Reset font size" })
end

vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" });
vim.keymap.set("n", "<esc>",
    "<cmd> nohlsearch <cr>",
    { desc = "Clear highlights" });
vim.keymap.set("n", "<c-s>",
    "<cmd> update <cr>",
    { desc = "Save file" });
vim.keymap.set("t", "<c-n>",
    vim.api.nvim_replace_termcodes("<c-\\><c-n>", true, true, true),
    { desc = "Escape terminal mode" })

vim.opt.winblend = 10 -- https://neovide.dev/faq.html#how-to-enable-floating-and-popupmenu-transparency

vim.opt.clipboard = "unnamedplus"

-- Highlight the text line of the cursor
vim.opt.cursorline = true

-- fkc this rust formatter - i want my tabs back
local tabsize = 4
vim.opt.expandtab = true -- Expand tabs to spaces
vim.opt.shiftwidth = tabsize
vim.opt.tabstop = tabsize
vim.opt.softtabstop = tabsize
vim.opt.smartindent = true -- Auto detect indent size

vim.opt.fillchars = {
    eob = " ", -- empty lines at the end of a buffers (default is ~)
}

-- Spellchecking
vim.opt.spell = false

-- Search
vim.opt.ignorecase = true    -- Ignore case in search patterns
vim.opt.smartcase = true     -- Don't ignore case if there is uppercase chars
vim.opt.shortmess:append "s" -- disable "search hit BOTTOM" & similar

-- Disable mouse
vim.opt.mouse = "a"

-- Numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 4
vim.opt.ruler = true
vim.opt.scrolloff = 10 -- Min number of lines around the cursor

-- Disable nvim intro
vim.opt.shortmess:append "I"

-- Always draw sign column
vim.opt.signcolumn = "yes"

-- Enable 24-bit rgb
vim.opt.termguicolors = true

-- Time to wait for mapped sequence to complete
vim.opt.timeoutlen = 400

-- Save undo history
vim.opt.undofile = true

-- Interval for writing swap file to disk, also used by gitsigns
vim.opt.updatetime = 250

-- disable some default providers
for _, provider in ipairs { "node", "perl", "python3", "ruby" } do
    vim.g["loaded_" .. provider .. "_provider"] = 0
end

-- dont list quickfix buffers
vim.api.nvim_create_autocmd("FileType", {
    pattern = "qf",
    callback = function()
        vim.opt_local.buflisted = false
    end,
})

local hop = require "hop"
hop.setup()
vim.keymap.set("n", "<leader>ha",
    function()
        hop.hint_anywhere()
    end,
    { desc = "Hop anywhere" })
vim.keymap.set("n", "<leader>hf",
    function()
        hop.hint_char1()
    end,
    { desc = "Hop char 1" })
vim.keymap.set("n", "<leader>hb",
    function()
        hop.hint_char2()
    end,
    { desc = "Hop char 2" })
vim.keymap.set("n", "<leader>hw",
    function()
        hop.hint_words()
    end,
    { desc = "Hop words" })
vim.keymap.set("n", "<leader>hl",
    function()
        hop.hint_lines()
    end,
    { desc = "Hop lines" })

local trouble = require "trouble"
trouble.setup()
vim.keymap.set("n", "<leader>tt",
    function()
        trouble.toggle()
    end,
    { desc = "Toggle trouble" })

require("which-key").setup()
vim.keymap.set("n", "<leader>wk",
    "<cmd> WhichKey <cr>",
    { desc = "Which key" })

local telescope = require "telescope"
local telescopeConfig = require("telescope.config")
-- Clone the default Telescope configuration
local vimgrep_arguments = { unpack(telescopeConfig.values.vimgrep_arguments) }
-- I want to search in hidden/dot files.
table.insert(vimgrep_arguments, "--hidden")
-- I don't want to search in the `.git` directory.
table.insert(vimgrep_arguments, "--glob")
table.insert(vimgrep_arguments, "!**/.git/*")
telescope.setup {
    defaults = {
        prompt_prefix = "   ",
        -- `hidden = true` is not supported in text grep commands.
        vimgrep_arguments = vimgrep_arguments,
    },
    pickers = {
        find_files = {
            -- `hidden = true` will still show the inside of `.git/` as it's not `.gitignore`d.
            find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
        },
    },
}
vim.keymap.set("n", "<leader>'",
    "<cmd> Telescope resume <cr>",
    { desc = "Open last picker" })
vim.keymap.set("n", "<leader>f",
    "<cmd> Telescope find_files <cr>",
    { desc = "Find files" })
vim.keymap.set("n", "<leader>D",
    "<cmd> Telescope diagnostics <cr>",
    { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>ta",
    "<cmd> Telescope <cr>",
    { desc = "Find anything" })
vim.keymap.set("n", "<leader>ts",
    "<cmd> Telescope treesitter <cr>",
    { desc = "Find treesitter symbols" })
vim.keymap.set("n", "<leader>S",
    "<cmd> Telescope lsp_workspace_symbols <cr>",
    { desc = "Find workspace symbols" })
vim.keymap.set("n", "<leader>/",
    "<cmd> Telescope live_grep <cr>",
    { desc = "Live grep" })
vim.keymap.set("n", "<leader>tb",
    "<cmd> Telescope buffers <cr>",
    { desc = "Find buffers" })
vim.keymap.set("n", "<leader>th",
    "<cmd> Telescope help_tags <cr>",
    { desc = "Help page" })
vim.keymap.set("n", "<leader>to",
    "<cmd> Telescope oldfiles <cr>",
    { desc = "Find oldfiles" })
vim.keymap.set("n", "<leader>tz",
    "<cmd> Telescope current_buffer_fuzzy_find <cr>",
    { desc = "Find in current buffer" })
vim.keymap.set("n", "<leader>cm",
    "<cmd> Telescope git_commits <cr>",
    { desc = "Git commits" })
vim.keymap.set("n", "<leader>gt",
    "<cmd> Telescope git_status <cr>",
    { desc = "Git status" })

local nvim_tree = require "nvim-tree"
nvim_tree.setup {
    filters = {
        dotfiles = false,
    },
    disable_netrw = true,
    hijack_netrw = true,
    hijack_cursor = true,
    hijack_unnamed_buffer_when_opening = false,
    sync_root_with_cwd = true,
    update_focused_file = {
        enable = true,
        update_root = false,
    },
    view = {
        adaptive_size = false,
        width = 30,
        preserve_window_proportions = true,
    },
    git = {
        enable = true,
        ignore = true,
    },
    filesystem_watchers = {
        enable = true,
    },
    actions = {
        open_file = {
            resize_window = true,
        },
    },
    renderer = {
        root_folder_label = false,
        highlight_git = true,
        highlight_opened_files = "none",

        indent_markers = {
            enable = true,
        },

        icons = {
            show = {
                file = true,
                folder = true,
                folder_arrow = true,
                git = false,
            },

            glyphs = {
                default = "󰈚",
                symlink = "",
                folder = {
                    default = "",
                    empty = "",
                    empty_open = "",
                    open = "",
                    symlink = "",
                    symlink_open = "",
                    arrow_open = "",
                    arrow_closed = "",
                },
                git = {
                    unstaged = "✗",
                    staged = "✓",
                    unmerged = "",
                    renamed = "➜",
                    untracked = "★",
                    deleted = "",
                    ignored = "◌",
                },
            },
        },
    },
}
vim.g.nvimtree_side = "right"
vim.keymap.set("n", "<leader>e",
    "<cmd> NvimTreeFocus <cr>",
    { desc = "Focus nvim tree" })
vim.keymap.set("n", "<c-n>",
    "<cmd> NvimTreeToggle <cr>",
    { desc = "Toggle nvim tree" })

-- Set up nvim-cmp.
local cmp = require "cmp"
cmp.setup({
    snippet = {
        -- REQUIRED - you must specify a snippet engine
        expand = function(args)
            require "luasnip".lsp_expand(args.body) -- For `luasnip` users.
        end,
    },
    window = {
        -- completion = cmp.config.window.bordered(),
        -- documentation = cmp.config.window.bordered(),
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<C-CR>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),
    completion = { autocomplete = false },
    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        -- { name = 'luasnip' }, -- For luasnip users.
    }, {
        { name = 'buffer' },
    })
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = 'buffer' }
    }
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = 'path' }
    }, {
        { name = 'cmdline' }
    })
})

-- Setup language servers.
local null_ls = require("null-ls")
null_ls.setup({})
local null_helpers = require("null-ls.helpers")

local capabilities = require('cmp_nvim_lsp').default_capabilities()
vim.lsp.enable('html')
vim.lsp.enable('jsonls')
vim.lsp.enable('ts_ls')
vim.lsp.enable('lua_ls')
vim.lsp.enable('gopls')
vim.lsp.enable('clangd')
vim.lsp.config('lua_ls', {
    capabilities = capabilities,
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" },
            },
            workspace = {
                library = {
                    [vim.fn.expand "$VIMRUNTIME/lua"] = true,
                    [vim.fn.expand "$VIMRUNTIME/lua/vim/lsp"] = true,
                },
                maxPreload = 100000,
                preloadFileSize = 10000,
            },
        },
    },
})
vim.lsp.enable('nixd')
vim.lsp.config('nixd', {
    settings = {
        nixd = {
            formatting = {
                command = { "nixpkgs-fmt" },
            },
        },
    },
})
vim.lsp.enable('zls')
vim.lsp.enable('ocamllsp')
vim.lsp.enable('pyright')

-- Ante
vim.lsp.config("ante", {
    cmd = { "ante-ls" },
    filetypes = { "ante" },
    root_dir = function(filename)
        return util.root_pattern(unpack(root_files))(filename) or util.path.dirname(filename)
    end,
})
vim.lsp.enable("ante")

-- racket
vim.lsp.config("racket", {
    cmd = { "racket", "--lib", "racket-langserver" },
    filetypes = { "racket", "scheme" },
    reuse_client = function(client)
        return client.name == "racket"
    end,
})
vim.lsp.enable("racket")

-- scala
vim.lsp.config("scala", {
    cmd = { "metals" },
    filetypes = { "scala" },
    reuse_client = function(client)
        return client.name == "scala"
    end,
})
vim.lsp.enable("scala")

-- futhark
vim.lsp.config("futhark", {
    cmd = { "futhark", "lsp" },
    filetypes = { "fut", "futhark" },
    reuse_client = function(client)
        return client.name == "futhark"
    end,
})
vim.lsp.enable("futhark")

-- asm
if false then
    null_ls.register({
        name = "nasmfmt",
        method = null_ls.methods.FORMATTING,
        filetypes = { "asm", "nasm" },
        generator = null_helpers.formatter_factory({
            command = "nasmfmt",
            args = { "$FILENAME" },
            on_output = function() end,
            to_temp_file = true,
            from_temp_file = true,
        })
    })
end
vim.lsp.config("asm", {
    cmd = { "asm-lsp" },
    filetypes = { "asm", "vmasm", "nasm" },
    reuse_client = function(client)
        return client.name == "asm"
    end,
    root_markers = { ".asm-lsp.toml" },
})
vim.lsp.enable("asm")

vim.lsp.enable("wasm_language_tools")

vim.filetype.add({
    extension = {
        flix = "flix",
    },
})
vim.lsp.config("flix", {
    cmd = { "flix", "lsp" },
    filetypes = { "flix" },
    reuse_client = function(client)
        return client.name == "flix"
    end,
})
vim.lsp.enable("flix")

-- Kast
vim.lsp.config("kast", {
    cmd = { "kast", "lsp" },
    filetypes = { "kast", "minikast" },
    reuse_client = function(client)
        return client.name == "kast"
    end,
    root_markers = { 'workspace.ks' }
})
vim.lsp.enable("kast")
vim.filetype.add({
    extension = {
        ks = "kast",
        mks = "minikast",
    },
})

-- TODO autopep8

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set("n", "<leader>d",
    vim.diagnostic.open_float,
    { desc = "Float diagnostic" })
vim.keymap.set("n", "<leader>[",
    function()
        vim.diagnostic.jump { count = 1, float = true }
    end,
    { desc = "Prev diagnostic" })
vim.keymap.set("n", "<leader>]",
    function()
        vim.diagnostic.jump { count = -1, float = true }
    end,
    { desc = "Next diagnostic" })
vim.keymap.set("n", "gD",
    vim.lsp.buf.declaration,
    { desc = "Go to declaration" })
vim.keymap.set("n", "gd",
    "<cmd> Telescope lsp_definitions <cr>",
    { desc = "Go to definition" })
vim.keymap.set("n", "<leader>k",
    vim.lsp.buf.hover,
    { desc = "LSP hover" })
vim.keymap.set("n", "gi",
    vim.lsp.buf.implementation,
    { desc = "Go to implementation" })
vim.keymap.set({ "n", "i" }, "<c-k>",
    vim.lsp.buf.signature_help,
    { desc = "Signature help" })
vim.keymap.set("n", "gy",
    function()
        vim.lsp.buf.type_definition({
            on_list = function()
                vim.cmd("Telescope lsp_type_definitions")
            end
        })
    end,
    { desc = "Go to type definition" })
vim.keymap.set("n", "<leader>r",
    vim.lsp.buf.rename,
    { desc = "Rename" })
vim.keymap.set({ "n", "v" }, "<leader>a",
    vim.lsp.buf.code_action,
    { desc = "Code action" })
vim.keymap.set("n", "gr",
    "<cmd> Telescope lsp_references <cr>",
    { desc = "See references" })
vim.keymap.set('n', '<leader>F',
    function()
        vim.lsp.buf.format { async = true }
    end,
    { desc = "Format file" })

vim.g.lean_config = { mappings = true }
require("lean").setup {}

vim.g.rustaceanvim = {
    -- Plugin configuration
    tools = {
    },
    -- LSP configuration
    server = {
        on_attach = function(_, bufnr)
            vim.keymap.set("n", "<Leader>a",
                function() vim.cmd.RustLsp('codeAction') end,
                { desc = "Code action groups", buffer = bufnr })
            vim.keymap.set("v", "<Leader>k",
                function() vim.cmd.RustLsp { 'hover', 'range' } end,
                { desc = "Hover range", buffer = bufnr })
        end,
        default_settings = {
            ['rust-analyzer'] = {
                cargo = {
                    features = "all",
                },
                check = {
                    -- targets = {
                    --   "x86_64-unknown-linux-gnu",
                    --   "wasm32-unknown-unknown",
                    -- },
                    command = "clippy",
                },
            },
        },
    },
    -- DAP configuration
    dap = {
    },
}

require("Comment").setup()
vim.keymap.set("n", "<C-c>",
    function()
        require("Comment.api").toggle.linewise.current()
    end,
    { desc = "Toggle comment" })

vim.keymap.set("v", "<C-c>",
    "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>",
    { desc = "Toggle comment" })

require("nvim-surround").setup()

require("toggleterm").setup {
    open_mapping = [[<c-\>]],
    start_in_insert = true,
    insert_mappings = true,
    terminal_mappings = true,
    direction = "float",
}

require "nvim-treesitter".setup {
    highlight = {
        enable = true,
    },
    incremental_selection = {
        enable = true,
        keymaps = {
            init_selection = '<m-o>',
            node_incremental = '<m-o>',
            scope_incremental = '<c-s-s>', -- this one should be mapped to smth else
            node_decremental = '<m-i>',
        },
    },
}

vim.keymap.set("n", "<M-o>",
    "van",
    { desc = "Increment selection", remap = true })
vim.keymap.set("v", "<M-o>",
    "an",
    { desc = "Increment selection", remap = true })
vim.keymap.set("v", "<M-i>",
    "in",
    { desc = "Decrement selection", remap = true })

require "treesitter-context".setup {
    max_lines = 5,
}

-- auto-reload files when modified externally
-- https://unix.stackexchange.com/a/383044
vim.o.autoread = true
vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "CursorHoldI", "FocusGained" }, {
    command = "if mode() != 'c' | checktime | endif",
    pattern = { "*" },
})

require("fidget").setup {
    -- options
}

-- indent_blankline
require("ibl").setup({
    indent = { char = "▏" },
    whitespace = {
        remove_blankline_trail = false,
    },
    scope = { enabled = true },
})

-- format on save
vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function(args)
        vim.lsp.buf.format({
            bufnr = args.buf,
            async = false,
        })
    end,
})

require("cellular-automaton").register_animation {
    fps = 20,
    name = "glitch",
    update = function(grid)
        local choices = {}
        local isspace = function(c)
            return c == ' '
        end
        local adjacent = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 } }
        for i = 1, #grid do
            for j = 1, #(grid[i]) do
                if not isspace(grid[i][j].char) then
                    for ai = 1, #adjacent do
                        local ni = i + adjacent[ai][1]
                        local nj = j + adjacent[ai][2]
                        local ac = grid[ni] and grid[ni][nj]
                        if ac and isspace(ac.char) then
                            choices[#choices + 1] = { { i, j }, { ni, nj } }
                        end
                    end
                end
            end
        end
        if #choices ~= 0 then
            local choice = choices[math.random(#choices)]
            local i = choice[1][1]
            local j = choice[1][2]
            local ni = choice[2][1]
            local nj = choice[2][2]
            grid[i][j], grid[ni][nj] = grid[ni][nj], grid[i][j]
        end
        return true
    end,
}

function is_filename_char(c)
    return (
        (c >= 'a' and c <= 'z')
        or (c >= 'A' and c <= 'Z')
        or (c >= '0' and c <= '9')
        or c == '/'
        or c == '.'
        or c == '-'
        or c == '_')
end

function find_file_under_cursor()
    local line = vim.api.nvim_get_current_line()
    local cursor = vim.api.nvim_win_get_cursor(0)
    local pos = cursor[2] + 1
    if not is_filename_char(line:sub(pos, pos)) then
        return nil
    end
    while true do
        if pos >= 1 and is_filename_char(line:sub(pos, pos)) then
            pos = pos - 1
        elseif pos >= 2 and line:sub(pos - 1, pos - 1) == '\\' then
            pos = pos - 2
        else
            break
        end
    end
    local start = pos + 1
    pos = cursor[2] + 1
    while true do
        if pos <= #line and is_filename_char(line:sub(pos, pos)) then
            pos = pos + 1
        elseif pos + 1 <= #line and line:sub(pos, pos) == '\\' then
            pos = pos + 2
        else
            break
        end
    end
    local finish = pos - 1
    local file = ""
    pos = start
    while pos <= finish do
        local c = line:sub(pos, pos)
        if c == '\\' then
            file = file .. line:sub(pos + 1, pos + 1)
            pos = pos + 2
        else
            file = file .. c
            pos = pos + 1
        end
    end
    return { file = file, start = start, finish = finish }
end

function find_file_under_cursor_with_pos()
    local file = find_file_under_cursor()
    if file == nil then
        return nil
    end
    local line = vim.api.nvim_get_current_line()
    local pos_in_file = nil
    local span_end = nil
    local pos = file.finish + 1

    function parse_int()
        local start = pos
        local result = 0
        while pos <= #line do
            local c = line:sub(pos, pos)
            if '0' <= c and c <= '9' then
                result = result * 10 + tonumber(c)
                pos = pos + 1
            else
                break
            end
        end
        if pos == start then
            return nil
        else
            return result
        end
    end

    function parse_pos()
        if pos > #line or line:sub(pos, pos) ~= ':' then
            return
        end
        pos = pos + 1
        local line_no = parse_int()
        if line_no == nil then
            return
        end
        pos_in_file = { line = line_no, col = 1 }
        if pos > #line or (
                line:sub(pos, pos) ~= '.'
                and line:sub(pos, pos) ~= ':') then
            return
        end
        pos = pos + 1
        local col = parse_int()
        if col == nil then
            return
        end
        pos_in_file.col = col
        if pos > #line or line:sub(pos, pos) ~= '-' then
            return
        end
        pos = pos + 1
        line_no = parse_int()
        if line_no == nil then
            return
        end
        if pos > #line or line:sub(pos, pos) ~= '.' then
            return
        end
        pos = pos + 1
        col = parse_int()
        if col == nil then
            return
        end
        span_end = { line = line_no, col = col }
    end

    parse_pos()

    return {
        file = file.file,
        pos_in_file = pos_in_file,
        span_end = span_end,
        start = file.start,
        finish = pos - 1,
    }
end

function select_file_under_cursor_with_pos()
    local result = find_file_under_cursor_with_pos()
    if result == nil then
        return
    end
    local cursor = vim.api.nvim_win_get_cursor(0)
    vim.api.nvim_win_set_cursor(0, { cursor[1], result.start - 1 })
    vim.cmd("normal! v");
    vim.api.nvim_win_set_cursor(0, { cursor[1], result.finish - 1 })
end

vim.keymap.set("n", "gf",
    function()
        local result = find_file_under_cursor_with_pos()
        if result == nil then
            return
        end

        local Terminal = require("toggleterm.terminal")
        for _, term in pairs(Terminal.get_all()) do
            if term:is_open() then
                term:close()
            end
        end

        vim.cmd.edit(result.file)
        if result.pos_in_file ~= nil then
            vim.api.nvim_win_set_cursor(0, { result.pos_in_file.line, result.pos_in_file.col - 1 })
            if result.span_end ~= nil then
                vim.cmd("normal! v")
                vim.api.nvim_win_set_cursor(0, { result.span_end.line, result.span_end.col - 1 })
            end
        end
    end,
    { desc = "Goto file under cursor" })

vim.keymap.set("n", "yif",
    function()
        local cursor = vim.api.nvim_win_get_cursor(0)
        select_file_under_cursor_with_pos()
        if vim.api.nvim_get_mode().mode == "v" then
            vim.cmd("normal! y");
        end
        vim.api.nvim_win_set_cursor(0, cursor)
    end,
    { desc = "Copy file under cursor" })

vim.keymap.set("v", "if",
    function()
        vim.cmd("normal! v");
        select_file_under_cursor_with_pos()
    end,
    { desc = "Select file under cursor" })

vim.keymap.set("v", "<C-O>", "<ESC><C-O>", { desc = "Go back" })

local show_diagnostics = true

function update_show_diagnostics()
    vim.diagnostic.config({
        virtual_text = show_diagnostics,
        signs = show_diagnostics,
        underline = show_diagnostics,
        update_in_insert = show_diagnostics,
    })
end

update_show_diagnostics()

function toggle_show_diagnostic()
    show_diagnostics = not show_diagnostics
    update_show_diagnostics()
end

vim.keymap.set("n", "td",
    toggle_show_diagnostic,
    { desc = "Toggle show diagnostics" })

-- daps
-- https://github.com/mfussenegger/nvim-dap
local dap = require("dap")
dap.adapters.gdb = {
    type = "executable",
    command = "gdb",
    args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
}
local dap_configurations = {
    gdb = {
        name = "GDB Launch",
        type = "gdb",
        request = "launch",
        program = function()
            return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
        end,
        args = {}, -- provide arguments if needed
        cwd = "${workspaceFolder}",
        stopAtBeginningOfMainSubprogram = false,
    },
}
dap.configurations.c = {
    dap_configurations.gdb,
}
dap.configurations.asm = {
    dap_configurations.gdb,
}
dap.configurations.nasm = {
    dap_configurations.gdb,
}

require("dapui").setup()
