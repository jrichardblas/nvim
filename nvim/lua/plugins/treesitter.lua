return {

    -- Parser generator library (Syntax, Highlighting, Code Folding)
    {
        "nvim-treesitter/nvim-treesitter",
        event = { "bufReadPre", "bufNewFile" },
        build = ":TSUpdate",
        config = function()

            --Import nvim-treesitter plugins
            local treesitter = require("nvim-treesitter.configs")

            -- Configure treesitter
            treesitter.setup( {
                highlight = { enable = true },
                -- Enable indentation
                indent = { enable = true },
                -- Ensure these language parsers are installed
                ensure_installed = {
                    "json",
                    "cmake",
                    "javascript",
                    "typescript",
                    "tsx",
                    "yaml",
                    "html",
                    "css",
                    "prisma",
                    "markdown",
                    "markdown_inline",
                    "svelte",
                    "graphql",
                    "bash",
                    "lua",
                    "vim",
                    "dockerfile",
                    "gitignore",
                    "query",
                    "vimdoc",
                    "c",
                    "cpp",
                    "python",
                },
                incremental_selection = {
                    enable = true,
                    keymaps = {
                        init_selection = "<C-space>",
                        node_incremental = "<C-space>",
                        scope_incremental = false,
                        node_decremental = "<bs>",
                    },
                },
            })
        end,
    },
}
