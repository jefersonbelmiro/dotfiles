return {
  -- {
  --   "ruscito/gruber-ocean",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     -- vim.cmd([[colorscheme gruber-ocean]])
  --     vim.cmd([[highlight WinSeparator guifg=#252738 guibg=0]])
  --   end,
  -- },

  {
    "oskarnurm/koda.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      require("koda").setup({
        transparent = true, -- enable for transparent backgrounds

        -- Automatically enable highlights only for plugins installed by your plugin manager
        -- Currently only supports `lazy.nvim` and `vim.pack`
        -- Disable this to load ALL available plugin highlights
        auto = true,

        cache = true, -- cache for better performance

        -- Style to be applied to different syntax groups
        -- Common use case would be to set either `italic = true` or `bold = true` for a desired group
        -- See `:help nvim_set_hl` for more valid values
        styles = {
          functions = { bold = false },
          keywords = {},
          comments = {},
          strings = {},
          constants = {}, -- includes numbers, booleans
        },

        -- Override colors
        -- These will be merged into the active palette (Dark or Light)
        -- Example default palette for dark background:
        -- tokyonight-moon Norml  guifg=#c8d3f5 guibg=#222436
        colors = {
          bg = "#101010",
          fg = "#b0b0b0",
          dim = "#000000",
          line = "#272727",
          keyword = "#777777",
          comment = "#50585d",
          border = "#bbbbbb",
          emphasis = "#bbbbbb",
          func = "#bbbbbb",
          string = "#bbbbbb",
          const = "#777777",
          -- const = "#d9ba73",
          highlight = "#458ee6",
          info = "#8ebeec",
          success = "#86cd82",
          warning = "#d9ba73",
          danger = "#ff7676",
          green = "#14ba19",
          orange = "#f54d27",
          red = "#701516",
          pink = "#f2a4db",
          cyan = "#5abfb5",
        },

        -- You can modify or extend highlight groups using the `on_highlights` configuration option
        -- Any changes made take effect when highlights are applied
        on_highlights = function(hl, c)
          hl.StatusLine = { bg = 'NONE' }
          hl.StatusLineNC = { bg = 'NONE' }
          hl['@constant.macro'] = { link = 'Function'}
        end,
      })
      -- vim.cmd("colorscheme koda")
      vim.cmd("highlight StatusLine guibg=NONE")
      vim.cmd("highlight StatusLineNC guibg=NONE")
    end,
  },

  {
    "AlexvZyl/nordic.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require('nordic').setup({
        -- This callback can be used to override the colors used in the base palette.
        on_palette = function(palette) 
        end,
        -- This callback can be used to override the colors used in the extended palette.
        after_palette = function(palette) 
          -- vim.cmd("highlight StatusLine guibg=NONE")
          -- vim.cmd("highlight StatusLineNC guibg=NONE")
          -- vim.cmd("highlight TabLineFill guibg=NONE")
          -- vim.cmd("highlight link @constant.macro Function")
        end,
        -- This callback can be used to override highlights before they are applied.
        on_highlight = function(highlights, palette) 
        -- Clear the main statusline backgrounds
          -- highlights.Normal = { bg = '#1a1c23' }
          -- highlights.StatusLine = { bg = '#1a1c23' }
          -- highlights.StatusLineNC = { bg = '#1a1c23' }
          -- highlights.NormalFloat = { bg = '#1a1c23' }
          -- highlights.SignColumn = { bg = '#1a1c23' }
          -- highlights.LineNr = { bg = '#1a1c23' }
          --
          highlights.StatusLine = { bg = 'NONE' }
          highlights.StatusLineNC = { bg = 'NONE' }
          highlights.TabLineFill = { bg = 'NONE'}
          highlights['@constant.macro'] = { link = 'Function'}

          -- -- Loop through and clear every single lualine section background
          -- local sections = { 'a', 'b', 'c', 'x', 'y', 'z' }
          -- local modes = { 'normal', 'insert', 'visual', 'replace', 'command', 'inactive' }
          -- for _, mode in ipairs(modes) do
          --   for _, section in ipairs(sections) do
          --     local group = 'lualine_' .. section .. '_' .. mode
          --     highlights[group] = { bg = 'NONE' }
          --   end
          -- end

        end,
        -- Enable bold keywords.
        bold_keywords = false,
        -- Enable italic comments.
        italic_comments = false,
        -- Enable editor background transparency.
        transparent = {
          -- Enable transparent background.
          bg = true,
          -- Enable transparent background for floating windows.
          float = true,
        },
        -- Enable brighter float border.
        bright_border = false,
        -- Reduce the overall amount of blue in the theme (diverges from base Nord).
        reduced_blue = true,
        -- Swap the dark background with the normal one.
        swap_backgrounds = false,
        -- Cursorline options.
        cursorline = {
          -- Bold font in cursorline.
          bold = false,
          -- Bold cursorline number.
          bold_number = true,
          -- Available styles: 'dark', 'light'.
          theme = 'dark',
          -- Blending the cursorline bg with the buffer bg.
          blend = 0.85,
        },
        -- Visual selection options.
        visual = {
          -- Bold font in visual selection.
          bold = false,
          -- Bold visual selection number.
          bold_number = true,
          -- Available styles: 'dark', 'light'.
          theme = 'dark',
          -- Blending the visual selection bg with the buffer bg.
          blend = 0.85,
        },
        noice = {
          -- Available styles: `classic`, `flat`.
          style = 'classic',
        },
        telescope = {
          -- Available styles: `classic`, `flat`.
          style = 'classic',
        },
        leap = {
          -- Dims the backdrop when using leap.
          dim_backdrop = false,
        },
        ts_context = {
          -- Enables dark background for treesitter-context window
          dark_background = true,
        }
      })

      vim.cmd("highlight StatusLine guibg=NONE")
      vim.cmd("highlight StatusLineNC guibg=NONE")
      vim.cmd("highlight link @constant.macro Function")
    end,
  },

  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    config = function()
      require("onedarkpro").setup({
        options = {
          cursorline = false, -- Use cursorline highlighting?
          transparency = true, -- Use a transparent background?
          terminal_colors = true, -- Use the theme's colors for Neovim's :terminal?
          lualine_transparency = true, -- Center bar transparency?
          highlight_inactive_windows = false, -- When the window is out of focus, change the normal background?
        },
      })
      vim.cmd([[colorscheme onedark]])
      vim.cmd([[highlight WinSeparator guifg=#252738 guibg=0]])
    end,
  },

  --{
  --  "tiagovla/tokyodark.nvim",
  --  opts = {
  --    transparent_background = false, -- set background to transparent
  --    gamma = 1.00, -- adjust the brightness of the theme
  --    styles = {
  --      comments = { italic = true }, -- style for comments
  --      keywords = { italic = true }, -- style for keywords
  --      identifiers = { italic = true }, -- style for identifiers
  --      functions = {}, -- style for functions
  --      variables = {}, -- style for variables
  --    },
  --    custom_highlights = {} or function(highlights, palette)
  --      return {}
  --    end, -- extend highlights
  --    custom_palette = {} or function(palette)
  --      return {}
  --    end, -- extend palette
  --    terminal_colors = true, -- enable terminal colors
  --  },
  --  config = function(_, opts)
  --    require("tokyodark").setup(opts) -- calling setup is optional
  --    vim.cmd([[colorscheme tokyodark]])
  --  end,
  --},

  --{
  --  "navarasu/onedark.nvim",
  --  priority = 1000, -- make sure to load this before all the other start plugins
  --  config = function()
  --    -- Lua
  --    require("onedark").setup({
  --      -- Main options --
  --      style = "darker", -- Default theme style. Choose between 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer' and 'light'
  --      transparent = true, -- Show/hide background
  --      term_colors = true, -- Change terminal color as per the selected theme style
  --      ending_tildes = false, -- Show the end-of-buffer tildes. By default they are hidden
  --      cmp_itemkind_reverse = false, -- reverse item kind highlights in cmp menu

  --      -- toggle theme style ---
  --      toggle_style_key = nil, -- keybind to toggle theme style. Leave it nil to disable it, or set it to a string, for example "<leader>ts"
  --      toggle_style_list = { "dark", "darker", "cool", "deep", "warm", "warmer", "light" }, -- List of styles to toggle between

  --      -- Change code style ---
  --      -- Options are italic, bold, underline, none
  --      -- You can configure multiple style with comma separated, For e.g., keywords = 'italic,bold'
  --      code_style = {
  --        comments = "italic",
  --        keywords = "none",
  --        functions = "none",
  --        strings = "none",
  --        variables = "none",
  --      },

  --      -- Lualine options --
  --      lualine = {
  --        transparent = true, -- lualine center bar transparency
  --      },

  --      -- Custom Highlights --
  --      colors = {}, -- Override default colors
  --      highlights = {}, -- Override highlight groups

  --      -- Plugins Config --
  --      diagnostics = {
  --        darker = false, -- darker colors for diagnostic
  --        undercurl = false, -- use undercurl instead of underline for diagnostics
  --        background = false, -- use background color for virtual text
  --      },
  --    })
  --    -- Enable theme
  --    require("onedark").load()
  --  end,
  --},

  --{
  --  "LazyVim/LazyVim",
  --  opts = {
  --    colorscheme = "default",
  --  },
  --},
}
