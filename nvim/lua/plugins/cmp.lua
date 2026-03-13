return {
    "hrsh7th/nvim-cmp",
    dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
    },

    config = function()
        local cmp = require("cmp")

        -- uso de snippets nativos
        local expand_snippet = function(args)
            vim.snippet.expand(args.body)
        end

        -------------------------------------------------------------------
        -- Apariencia (estilo VSCode / NvChad moderno)
        -------------------------------------------------------------------
        local bordered = {
            border = "rounded",
            winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder",
            scrollbar = false,
        }

        cmp.setup({
            snippet = {
                expand = expand_snippet,
            },

            window = {
                completion = bordered,
                documentation = bordered,
            },

            mapping = {
                ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                ["<C-f>"] = cmp.mapping.scroll_docs(4),
                ["<C-Space>"] = cmp.mapping.complete(),
                ["<C-e>"] = cmp.mapping.abort(),
                ["<CR>"] = cmp.mapping.confirm({ select = true }),

                -- Tab avanzado estilo VSCode
                ["<Tab>"] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_next_item()
                    elseif vim.snippet.active({ direction = 1 }) then
                        vim.snippet.jump(1)
                    else
                        fallback()
                    end
                end, { "i", "s" }),

                ["<S-Tab>"] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_prev_item()
                    elseif vim.snippet.active({ direction = -1 }) then
                        vim.snippet.jump(-1)
                    else
                        fallback()
                    end
                end, { "i", "s" }),
            },

            formatting = {
                format = function(entry, vim_item)
                    vim_item.menu = ({
                        nvim_lsp = "[LSP]",
                        buffer   = "[BUF]",
                        path     = "[PATH]",
                    })[entry.source.name]
                    return vim_item
                end,
            },

            sources = cmp.config.sources({
                { name = "nvim_lsp" },
            }, {
                { name = "path" },
                { name = "buffer" },
            }),
        })

        -------------------------------------------------------------------
        -- Búsqueda en línea de comandos (:/?)
        -------------------------------------------------------------------
        cmp.setup.cmdline({ "/", "?" }, {
            mapping = cmp.mapping.preset.cmdline(),
            sources = {
                { name = "buffer" },
            },
        })

        -------------------------------------------------------------------
        -- Autocompletado en ":"
        -------------------------------------------------------------------
        cmp.setup.cmdline(":", {
            mapping = cmp.mapping.preset.cmdline(),
            sources = cmp.config.sources({
                { name = "path" },
            }, {
                { name = "cmdline" },
            }),
        })
    end,
}

