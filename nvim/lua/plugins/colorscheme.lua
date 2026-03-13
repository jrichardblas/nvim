return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        config = function()
            require("rose-pine").setup({
                dim_inactive_windows = true,
                extend_background_behind_borders = false,
                styles = { bold = true, italic = false, transparency = true },
                highlight_groups = {
                    NeoTreeNormal = { bg = "none" },
                    NeoTreeNormalNC = { bg = "none" },
                    Normal = { bg = "none" },
                    NormalNC = { bg = "none" },
                },
            })
        end
    },

    {
        "catppuccin/nvim",
        name = "catppuccin",
        config = function()
            require("catppuccin").setup({
                transparent_background = true,
                term_colors = true,
            })
        end
    },

    {
        "folke/tokyonight.nvim",
        config = function()
            require("tokyonight").setup({
                transparent_background = true;
                style = "storm",
            })
        end
    },

    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = function()
                vim.o.termguicolors = true
                require("gruvbox").setup({
                contrast = "hard", -- soft | medium | hard
                transparent_mode = true
            })

        vim.cmd("colorscheme gruvbox")
        end,
    },

    {
        "sainnhe/gruvbox-material",
        priority = 1000, -- carga antes que otros plugins
        config = function()
            vim.g.gruvbox_material_background = "hard" -- soft | medium | hard
            vim.g.gruvbox_material_foreground = "material" -- material | mix | original
            vim.g.gruvbox_material_enable_italic = true
            vim.g.gruvbox_material_enable_bold = true
            vim.o.termguicolors = true
            vim.cmd.colorscheme("gruvbox-material")
        end,
    },

    {
        "Mofiqul/dracula.nvim",
        name = "dracula",
        priority = 1000, -- load before other UI plugins
        config = function()
            vim.cmd.colorscheme("dracula")
        end,
    },

    {
        "rebelot/kanagawa.nvim",
        priority = 1000,
        config = function()
            vim.cmd("colorscheme kanagawa")
        end,
    },

    {
        "olimorris/onedarkpro.nvim",
        priority = 1000,
        config = function()
            require("onedarkpro").setup({
                theme = "onedark", -- onedark | onelight | onedark_vivid | onedark_dark
                styles = {
                    comments = "italic",
                    keywords = "italic",
                    functions = "NONE",
                    strings = "NONE",
                    variables = "NONE",
                },
                options = {
                    cursorline = true,
                    transparency = true,
                    terminal_colors = true,
                },
            })

            vim.cmd("colorscheme onedark")
        end,
    },

    {
        "craftzdog/solarized-osaka.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("solarized-osaka").setup({
                transparent = true;
                styles = {
                    comments = { italic = true },
                    keyboards = { italic = true },
                }
            })
        end,
    },

    {
        "EdenEast/nightfox.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("nightfox").setup({
                options = {
                    transparent = true,
                    styles = {
                        comments = "italic",
                        keywords = "bold",
                        types = "italic, bold",
                    }
                }
            })
        end,
    },

    {
        'projekt0n/github-nvim-theme',
        name = 'github-theme',
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
            require('github-theme').setup({
              options = {
                -- Compiled file's destination location
                compile_path = vim.fn.stdpath('cache') .. '/github-theme',
                compile_file_suffix = '_compiled', -- Compiled file suffix
                hide_end_of_buffer = true, -- Hide the '~' character at the end of the buffer for a cleaner look
                hide_nc_statusline = true, -- Override the underline style for non-active statuslines
                transparent = false,       -- Disable setting bg (make neovim's background transparent)
                terminal_colors = true,    -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
                dim_inactive = false,      -- Non focused panes set to alternative background
                module_default = true,     -- Default enable value for modules
                styles = {                 -- Style to be applied to different syntax groups
                  comments = 'NONE',       -- Value is any valid attr-list value `:help attr-list`
                  functions = 'NONE',
                  keywords = 'NONE',
                  variables = 'NONE',
                  conditionals = 'NONE',
                  constants = 'NONE',
                  numbers = 'NONE',
                  operators = 'NONE',
                  strings = 'NONE',
                  types = 'NONE',
                },
                inverse = {                -- Inverse highlight for different types
                  match_paren = false,
                  visual = false,
                  search = false,
                },
                darken = {                 -- Darken floating windows and sidebar-like windows
                  floats = true,
                  sidebars = {
                    enable = true,
                    list = {},             -- Apply dark background to specific windows
                  },
                },
                modules = {                -- List of various plugins and additional options
                  -- ...
                },
              },
              palettes = {},
              specs = {},
              groups = {},
            })

            -- setup must be called before loading
            vim.cmd('colorscheme github_dark')
        end,

    },



}

