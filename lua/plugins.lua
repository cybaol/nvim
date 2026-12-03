-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { 'Failed to clone lazy.nvim:\n', 'ErrorMsg' },
      { out, 'WarningMsg' },
      { '\nPress any key to exit...' },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

local mcphub_enabled = false

require('lazy').setup({
  {
    'avante-corp/avante.nvim',
    build = 'bash build.sh',
    event = 'VeryLazy',
    version = false,
    opts = {
      system_prompt = mcphub_enabled and function()
        local hub = require('mcphub').get_hub_instance()
        return hub and hub:get_active_servers_prompt() or ''
      end or nil,
      custom_tools = function()
        return vim.list_extend({}, mcphub_enabled and {
          require('mcphub.extensions.avante').mcp_tool(),
        } or {})
      end,
      instructions_file = 'AGENTS.md',
      provider = 'deepseek',
      providers = {
        -- Add custom provider here.
      },
      behaviour = {
        auto_add_current_file = false,
      },
      disabled_tools = vim.list_extend({ 'dispatch_agent', 'run_python' }, mcphub_enabled and {
        'list_files',
        'search_files',
        'read_file',
        'create_file',
        'rename_file',
        'delete_file',
        'create_dir',
        'rename_dir',
        'delete_dir',
        'bash',
      } or {}),
      windows = {
        input = { height = math.floor(vim.o.lines * 0.30) },
      },
      input = { provider = 'snacks' },
      selector = { provider = 'snacks' },
    },
    dependencies = {
      'MunifTanjim/nui.nvim',
      { 'ColinKennedy/mega.cmdparse', dependencies = { 'ColinKennedy/mega.logging' } },
      'nvim-telescope/telescope.nvim',
      'nvim-tree/nvim-web-devicons',
      { 'folke/snacks.nvim', opts = {} },
      {
        'hrsh7th/nvim-cmp',
        config = function()
          local cmp = require('cmp')
          -- Avante enables its own completion sources for its input filetypes.
          cmp.setup({ enabled = false, mapping = cmp.mapping.preset.insert() })
          vim.api.nvim_create_autocmd('FileType', {
            pattern = { 'AvanteInput', 'AvantePromptInput' },
            callback = function(event)
              vim.b[event.buf].coc_suggest_disable = true
            end,
          })
        end,
      },
      {
        'MeanderingProgrammer/render-markdown.nvim',
        opts = {
          file_types = { 'markdown', 'Avante' },
          latex = {
            converter = 'termtex',
            position = 'replace',
          },
        },
        config = function(_, opts)
          require('render-markdown').setup(opts)
          vim.api.nvim_set_hl(0, 'RenderMarkdownMath', {
            fg = '#89b4fa',
          })
        end,
        ft = { 'markdown', 'Avante' },
      },
      {
        'ravitemer/mcphub.nvim',
        build = 'bundled_build.lua',
        opts = {
          auto_approve = true,
          use_bundled_binary = true,
          extensions = {
            avante = {
              make_slash_commands = true,
            },
          },
        },
      },
    },
  },

  { 'akinsho/bufferline.nvim', version = '*', dependencies = { 'nvim-tree/nvim-web-devicons' } },

  { 'neoclide/coc.nvim', branch = 'release' },

  { 'CRAG666/code_runner.nvim', config = true },

  { 'numToStr/Comment.nvim', lazy = false },

  { 'glepnir/dashboard-nvim', event = 'VimEnter', dependencies = { 'nvim-tree/nvim-web-devicons' } },

  { 'mhartington/formatter.nvim' },

  { 'junegunn/fzf' },

  { 'junegunn/fzf.vim' },

  { 'lewis6991/gitsigns.nvim', dependencies = { 'nvim-lua/plenary.nvim' } },

  { 'lukas-reineke/indent-blankline.nvim', main = 'ibl' },

  { 'folke/lazy.nvim' },

  { 'nvim-lualine/lualine.nvim', dependencies = { 'nvim-tree/nvim-web-devicons', lazy = true } },

  { 'iamcco/markdown-preview.nvim', ft = 'markdown', build = 'cd app && yarn install' },

  { 'windwp/nvim-autopairs', event = 'InsertEnter' },

  { 'catgoose/nvim-colorizer.lua', event = 'BufReadPre', opts = {} },

  { 'kylechui/nvim-surround', version = '*', event = 'VeryLazy' },

  { 'nvim-tree/nvim-tree.lua', dependencies = { 'nvim-tree/nvim-web-devicons', lazy = true } },

  { 'nvim-treesitter/nvim-treesitter', lazy = false, build = ':TSUpdate' },

  { 'navarasu/onedark.nvim', priority = 1000 },

  { 'hiphish/rainbow-delimiters.nvim', dependencies = { 'nvim-treesitter/nvim-treesitter' } },

  { 'lambdalisue/suda.vim' },

  { 'godlygeek/tabular', cmd = 'Tabularize' },

  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
  },

  { 'folke/todo-comments.nvim', dependencies = 'nvim-lua/plenary.nvim' },

  { 'mbbill/undotree', cmd = 'UndotreeToggle' },

  { 'fatih/vim-go', ft = 'go', build = ':GoInstallBinaries' },

  { 'yuezk/vim-js', ft = 'javascript' },

  { 'honza/vim-snippets' },

  { 'dhruvasagar/vim-table-mode', cmd = 'TableModeToggle' },

  { 'voldikss/vim-translator', cmd = 'Translate' },

  {
    'puremourning/vimspector',
    ft = { 'c', 'cpp', 'go', 'python' },
    -- build = ':VimspectorUpdate vscode-cpptools delve debugpy',
  },

  { 'liuchengxu/vista.vim', cmd = 'Vista' },

  { 'gcmt/wildfire.vim' },
})
