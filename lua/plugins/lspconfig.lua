return {
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            { "williamboman/mason.nvim",           opts = {} },
            { "williamboman/mason-lspconfig.nvim", opts = {} },
        },
        opts = {
            -- basic diagnostics (keep it simple)
            diagnostics = {
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                virtual_text = { spacing = 4, source = "if_many", prefix = "●" },
            },

            -- rust-analyzer settings
            servers = {
                rust_analyzer = {
                    settings = {
                        ["rust-analyzer"] = {
                            cargo = { allFeatures = true },
                            checkOnSave = true,
                            check = { command = "clippy" },
                        },
                    },
                },
            },
        },
        config = function()
            -- Diagnostics
            vim.diagnostic.config({
                underline = true,
                update_in_insert = false,
                severity_sort = true,
                virtual_text = { spacing = 4, source = "if_many", prefix = "●" },
            })

            -- Mason
            require("mason").setup()
            require("mason-lspconfig").setup({
                ensure_installed = { "rust_analyzer", "lua_ls" },
            })

            ------------------------------------------------------------------
            -- RUST
            ------------------------------------------------------------------
            vim.lsp.config("rust_analyzer", {
                settings = {
                    ["rust-analyzer"] = {
                        cargo = { allFeatures = true },
                        check = { command = "clippy" },
                    },
                },
            })
            vim.lsp.enable("rust_analyzer")

            ------------------------------------------------------------------
            -- LUA (for Neovim config)
            ------------------------------------------------------------------
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        workspace = {
                            checkThirdParty = false,
                            library = vim.api.nvim_get_runtime_file("", true),
                        },
                        diagnostics = {
                            globals = { "vim" },
                        },
                        completion = {
                            callSnippet = "Replace",
                        },
                    },
                },
            })
            vim.lsp.enable("lua_ls")


            ------------------------------------------------------------------
            -- POSTGRES LANGUAGE SERVER
            ------------------------------------------------------------------
            vim.lsp.config("postgres_lsp", {
                cmd = { "postgres-language-server", "lsp-proxy" },
                filetypes = { "sql" },
                root_dir = vim.fs.root(0, {
                    "postgres-language-server.jsonc",
                    ".git",
                }),
            })
            vim.lsp.enable("postgres_lsp") ------------------------------------------------------------------
            -- Keymaps (buffer-local when LSP attaches)
            ------------------------------------------------------------------
            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)
                    local b = args.buf
                    local map = function(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = b, desc = desc })
                    end

                    map("n", "gd", vim.lsp.buf.definition, "Goto Definition")
                    map("n", "gr", vim.lsp.buf.references, "References")
                    map("n", "K", vim.lsp.buf.hover, "Hover")
                    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
                    map("n", "<leader>cr", vim.lsp.buf.rename, "Rename")
                end,
            })
        end,
    },
}
