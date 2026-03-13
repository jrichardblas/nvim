return {

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },

        config = function()

            require("lualine").setup({
                options = {
                    theme = "auto",
                    globalstatus = true,
                    icons_enabled = true,
                    component_separators = { left = "│", right = "│" },
                    section_separators = { left = "", right = "" },
                },

                sections = {
                    lualine_a = { "mode" },

                    lualine_b = {
                        "branch",
                        "diff",
                        {
                            "diagnostics",
                            symbols = {
                                error = " ",
                                warn  = " ",
                                info  = " ",
                                hint  = "󰌵 ",
                            },
                        },
                    },

                    lualine_c = {
                        {
                            "filename",
                            path = 1,
                            symbols = { modified = "●", readonly = "" },
                        },
                    },

                    lualine_x = {
                        -- Noice integration
                        {
                            function()
                                return package.loaded["noice"]
                                    and require("noice").api.status.command.get()
                            end,
                            cond = function()
                                return package.loaded["noice"]
                                    and require("noice").api.status.command.has()
                            end,
                        },
                        "encoding",
                        "filetype",
                    },

                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })

            vim.api.nvim_create_autocmd("ColorScheme", {
                callback = function()
                    local ok, lualine = pcall(require, "lualine")
                    if ok then
                        lualine.setup({ options = {theme = "auto" } })
                    end
                end,
            })

        end
    },


    -- Noice and Notification
    {
        "folke/noice.nvim",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        },

        config = function()
            require("noice").setup({
                lsp = {
                    progress = { enabled = true },
                    signature = {
                        enabled = true,
                        auto_open = { enabled = true },
                    },
                    hover = { enabled = true },
                    documentation = { view = "hover", opts = { border = "rounded" } },
                },
                presets = {
                    command_palette = true,
                    lsp_doc_border = true,
                },

                views = {
                    notify = {
                        timeout = 1200,
                    },
                },
            })
        end,
    },


     -- Pretty input & select windows
    {
      "stevearc/dressing.nvim",
      event = "VeryLazy",
      opts = {
        input = { border = "rounded" },
        select = { backend = { "telescope", "builtin" } },
      },
    },

}

