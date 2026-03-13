return {
    {
        "folke/neodev.nvim",
        config = function()
            require("neodev").setup({})
        end,
    },

    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
        },

        config = function()
            require("mason").setup()

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "ts_ls",
                    "html",
                    "cssls",
                    "pyright",
                    "clangd",
                    "omnisharp",
                },
            })

            -- capacidades del cliente (para autocompletado)
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- callback común
            local on_attach = function(_, bufnr)
                local map = function(m, k, f)
                    vim.keymap.set(m, k, f, { buffer = bufnr })
                end
                map("n", "gd", vim.lsp.buf.definition)
                map("n", "gD", vim.lsp.buf.declaration)
                map("n", "gi", vim.lsp.buf.implementation)
                map("n", "gr", vim.lsp.buf.references)
                map("n", "K", vim.lsp.buf.hover)
                map("n", "<C-k>", vim.lsp.buf.signature_help)
            end

            -- configuración moderna por servidor
            vim.lsp.config("lua_ls", {
                capabilities = capabilities,
                on_attach = on_attach,
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                        workspace = { checkThirdParty = false },
                    },
                },
            })

            vim.lsp.config("ts_ls", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("html", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("cssls", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("pyright", {
                capabilities = capabilities,
                on_attach = on_attach,
            })

            vim.lsp.config("clangd", {
                capabilities = capabilities,
                on_attach = on_attach,
                cmd = {
                    "clangd",
                    "--header-insertion=never",
                    "--offset-encoding=utf-16",
                },
            })

            vim.lsp.config("omnisharp", {
                capabilities = capabilities,
                on_attach = on_attach,
                enable_editorconfig_support = true,
                enable_ms_build_load_projects_on_demand = false,
                enable_roslyn_analyzers = true,
                organize_imports_on_format = true,
                enable_import_completion = true,
                sdk_include_prereleases = false,
            })

            -- activar servidores
            vim.lsp.enable("lua_ls")
            vim.lsp.enable("ts_ls")
            vim.lsp.enable("html")
            vim.lsp.enable("cssls")
            vim.lsp.enable("clangd")
            vim.lsp.enable("omnisharp")

        end,
    },
}

