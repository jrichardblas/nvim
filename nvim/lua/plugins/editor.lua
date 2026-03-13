return {
    {
        "nvim-telescope/telescope.nvim",

        cmd = { "Telescope", "ColorschemePicker" },  -- Lazy cargará el plugin con cualquiera de estos

        dependencies = { "nvim-lua/plenary.nvim" },

        -- Aquí NO creamos comandos manualmente.
        -- Lazy creará el comando ColorschemePicker automáticamente.

        config = function()
            local telescope = require("telescope")

            telescope.setup({
                defaults = {
                    layout_strategy = "horizontal",
                    layout_config = {
                        prompt_position = "top",
                        preview_width = 0.6,
                    },
                    sorting_strategy = "ascending",
                    winblend = 10,
                },

                pickers = {
                    find_files = { hidden = true },
                    colorscheme = { enable_preview = true },
                }
            })

            -- Registrar el comando aquí una vez el plugin ya está cargado
           vim.api.nvim_create_user_command("ColorschemePicker", function()
               require("telescope.builtin").colorscheme({ enable_preview = true })
           end, {})
        end,
    },
}

