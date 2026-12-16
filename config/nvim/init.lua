-- Vim settings before loading lazy.nvim plugins
vim.g.mapleader = ' '
vim.g.maplocalleader = '\\'

-- lazy.nvim setting
require('config.lazy')
require('config.filetype')

-- Vim settings
vim.opt.mouse = ''
vim.opt.number = true
vim.opt.cursorline = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.smartindent = true
vim.opt.termguicolors = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.list = true
vim.opt.listchars = { trail = '·', tab = '» ' }

vim.opt.undofile = true

vim.opt.signcolumn = 'yes'
vim.opt.scrolloff = 8

-- command for move to init.lua
vim.api.nvim_create_user_command('InitLua', function()
  vim.cmd.edit(vim.fn.stdpath('config') .. '/init.lua')
end, {})
