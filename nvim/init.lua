vim.loader.enable()

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Turns off netrw, so nvim-tree alone opens folders
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- [[ Options ]]

vim.o.number = true
vim.o.showmode = false
vim.o.clipboard = 'unnamedplus'
vim.o.tabstop = 4
vim.o.shiftwidth = 0
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.o.inccommand = 'nosplit'
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldlevelstart = 99 -- Open files with everything unfolded
vim.o.foldtext = '' -- Show the folded line with normal highlighting

require 'plugins'

require('mason').setup {}

require 'keymaps'

local tree = require 'config.tree'
local completion = require 'config.completion'
local database = require 'config.database'
local diagnostics = require 'config.diagnostics'
local formatting = require 'config.formatting'
local git = require 'config.git'
local lsp = require 'config.lsp'
local picker = require 'config.picker'
local treesitter = require 'config.treesitter'
local guess_indent = require 'guess-indent'
local clue = require 'mini.clue'
local statusline = require 'mini.statusline'

vim.api.nvim_create_user_command('CloseOtherBuffers', '%bd | e# | bd# | normal! `"', {
  desc = 'Close all other buffers',
})

vim.cmd.colorscheme 'vscode'

guess_indent.setup {}

-- Replaces which-key, which drops counts in visual mode: https://github.com/folke/which-key.nvim/issues/824
clue.setup {
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = 'z' },
    { mode = { 'n', 'x' }, keys = '[' },
    { mode = { 'n', 'x' }, keys = ']' },
    { mode = { 'n', 'x' }, keys = '"' },
    { mode = { 'n', 'x' }, keys = "'" },
    { mode = { 'n', 'x' }, keys = '`' },
    { mode = 'n', keys = '<C-w>' },
    { mode = { 'i', 'c' }, keys = '<C-r>' },
    { mode = 'i', keys = '<C-x>' },
  },
  clues = {
    { mode = 'n', keys = '<Leader>f', desc = '+Find' },
    { mode = 'n', keys = '<Leader>h', desc = '+Git' },
    { mode = 'n', keys = '<Leader>p', desc = '+Problems' },
    clue.gen_clues.builtin_completion(),
    clue.gen_clues.g(),
    clue.gen_clues.marks(),
    clue.gen_clues.registers { show_contents = true },
    clue.gen_clues.windows(),
    clue.gen_clues.z(),
  },
  window = { delay = 300 },
}

statusline.setup {}
git.setup()
treesitter.setup()
picker.setup()
tree.setup()
diagnostics.setup()
lsp.setup()
formatting.setup()
completion.setup()
database.setup()

-- Machine-specific overrides. Must stay last to win.
local local_config = vim.fn.expand '~/.nvim.local.lua'
if vim.uv.fs_stat(local_config) then
  dofile(local_config)
end
