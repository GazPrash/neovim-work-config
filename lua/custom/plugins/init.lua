-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  -- {
  --   'rjshkhr/shadow.nvim',
  --   priority = 1000,
  --   config = function()
  --     vim.opt.termguicolors = true
  --     vim.cmd.colorscheme 'shadow'
  --   end,
  -- },
  {
    -- Replace themes here
    {

      'uhs-robert/oasis.nvim',
      priority = 1000,
      lazy = false,
      opts = {},
      config = function()
        vim.cmd.colorscheme 'oasis-desert'
        -- for _, g in ipairs { 'DiffAdd', 'DiffChange', 'DiffDelete', 'DiffText' } do
        --   vim.api.nvim_set_hl(0, g, { fg = '#000000' })
        -- end
        -- vim.api.nvim_set_hl(0, 'DiffDelete', { bg = '#a04a51' })
      end,
    },
    -- --------------------------------------------- Oldworld
    -- 'zenbones-theme/zenbones.nvim',
    -- -- Optionally install Lush. Allows for more configuration or extending the colorscheme
    -- -- If you don't want to install lush, make sure to set g:zenbones_compat = 1
    -- -- In Vim, compat mode is turned on as Lush only works in Neovim.
    -- dependencies = 'rktjmp/lush.nvim',
    -- lazy = false,
    -- priority = 1000,
    -- -- you can set set configuration options here
    -- config = function()
    --   -- vim.g.zenbones_darken_comments = 45
    --   vim.cmd.colorscheme 'zenbones'
    -- end,
    -- ---------------------------------------------Zenburn
    -- 'catppuccin/nvim',
    -- name = 'catppuccin',
    -- lazy = false,
    -- priority = 1000,
    -- -- you can set set configuration options here
    -- config = function()
    --   -- vim.g.zenbones_darken_comments = 45
    --   vim.cmd.colorscheme 'catppuccin'
    -- end,
    -- --------------------------------------------- Catppuccin
  },
  {
    'NeogitOrg/neogit',
    dependencies = {
      'nvim-lua/plenary.nvim',
    },
    config = true,
    cmd = 'Neogit',
  },
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = function()
      require('nvim-autopairs').setup {}
    end,
  },
  {
    'akinsho/bufferline.nvim',
    version = '*',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require('bufferline').setup {
        options = {
          mode = 'buffers', -- can also be "tabs"
          separator_style = 'thick',
          numbers = 'none',
          close_command = 'bdelete! %d',
          right_mouse_command = 'bdelete! %d',
          -- indicator = {
          --   style = 'underline',
          -- },
          buffer_close_icon = '󰅖',
          modified_icon = '●',
          close_icon = '',
          left_trunc_marker = '',
          right_trunc_marker = '',
          max_name_length = 18,
          max_prefix_length = 15,
          tab_size = 18,
          diagnostics = 'nvim_lsp',
          diagnostics_indicator = function(count, level)
            local icon = level:match 'error' and ' ' or ' '
            return ' ' .. icon .. count
          end,
          offsets = {
            {
              filetype = 'NvimTree',
              text = 'File Explorer',
              highlight = 'Directory',
              text_align = 'left',
            },
          },
          show_buffer_icons = true,
          show_buffer_close_icons = true,
          show_close_icon = false,
          show_tab_indicators = true,
          persist_buffer_sort = true,
          enforce_regular_tabs = false,
          always_show_bufferline = true,
        },
      }
    end,
  },
  -- {
  --   'github/copilot.vim',
  --   lazy = false,
  -- },
  --
  {
    'supermaven-inc/supermaven-nvim',
    config = function()
      require('supermaven-nvim').setup {}
    end,
  },
  {
    'akinsho/git-conflict.nvim',
    lazy = false,
    version = '*',
    config = true,
  },
  {
    'Bekaboo/dropbar.nvim',
    lazy = false,
    -- optional, but required for fuzzy finder support
    dependencies = {
      'nvim-telescope/telescope-fzf-native.nvim',
      build = 'make',
    },
  },
  {
    'FabijanZulj/blame.nvim',
    lazy = false,
    config = function()
      require('blame').setup {}
    end,
  },
}
