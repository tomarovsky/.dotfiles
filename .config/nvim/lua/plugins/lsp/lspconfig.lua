return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "saghen/blink.cmp",
        { "antosha417/nvim-lsp-file-operations", config = true },
    },

    config = function()
        local keymap = vim.keymap

        vim.diagnostic.config({
            virtual_text = { current_line = true, prefix = "●", spacing = 3 }, -- message at end of cursor line only
            virtual_lines = false,
            float = { border = "rounded", source = true }, -- full message via <C-w>d
            update_in_insert = true,
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "✘ ",
                    [vim.diagnostic.severity.WARN] = "▲ ",
                    [vim.diagnostic.severity.HINT] = "⚑ ",
                    [vim.diagnostic.severity.INFO] = "» ",
                },
            },
        })

        -- [d, ]d and K are built-in since Nvim 0.11
        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("UserLspConfig", {}),
            callback = function(ev)
                -- Buffer local mappings.
                -- See `:help vim.lsp.*` for documentation on any of the below functions
                local opts = { buffer = ev.buf, silent = true }
                local client = vim.lsp.get_client_by_id(ev.data.client_id)

                -- pyright handles hover, ruff only lints and fixes
                if client and client.name == "ruff" then
                    client.server_capabilities.hoverProvider = false
                end

                if client and client:supports_method("textDocument/inlayHint") then
                    vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
                end

                -- set keybinds
                opts.desc = "Show LSP references"
                keymap.set("n", "gR", "<cmd>Telescope lsp_references<CR>", opts) -- show definition, references

                opts.desc = "Go to declaration"
                keymap.set("n", "gD", vim.lsp.buf.declaration, opts) -- go to declaration

                opts.desc = "Show LSP definitions"
                keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", opts) -- show lsp definitions

                opts.desc = "Show LSP implementations"
                keymap.set("n", "gi", "<cmd>Telescope lsp_implementations<CR>", opts) -- show lsp implementations

                opts.desc = "Show LSP type definitions"
                keymap.set("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", opts) -- show lsp type definitions

                opts.desc = "See available code actions"
                keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

                opts.desc = "Smart rename"
                keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

                opts.desc = "Show buffer diagnostics"
                keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts) -- show  diagnostics for file

                opts.desc = "Show line diagnostics"
                keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line

                opts.desc = "Restart LSP"
                keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary

                opts.desc = "Toggle inlay hints"
                keymap.set("n", "<leader>rh", function()
                    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
                end, opts)
            end,
        })

        -- used to enable autocompletion (assign to every lsp server config)
        vim.lsp.config("*", {
            capabilities = require("blink.cmp").get_lsp_capabilities(),
        })

        vim.lsp.config("ruff", {
            init_options = {
                settings = { lineLength = 150 }, -- same as the format keymaps
            },
        })

        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    completion = {
                        callSnippet = "Replace",
                    },
                },
            },
        })
    end,
}
