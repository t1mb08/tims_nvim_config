vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")
require("lazy").setup("plugins")

vim.opt.colorcolumn = "100"
vim.o.wrap = true                                       -- Enable visual wrapping
vim.o.textwidth = 100                                   -- Set width for formatting (not for forced line breaks)
vim.o.linebreak = true                                  -- Prevent breaking words in the middle
vim.o.breakindent = true                                -- Keep wrapped lines aligned
vim.o.formatoptions = vim.o.formatoptions:gsub("t", "") -- Disable auto line breaks

vim.o.number = true                                     -- Show line numbers
vim.o.relativenumber = true                             -- Relative line numbers

vim.o.expandtab = true                                  -- Use spaces instead of tabs
vim.o.shiftwidth = 4                                    -- Indent size
vim.o.tabstop = 4                                       -- Number of spaces a tab represents

vim.opt.autoindent = true                               -- Continue indentation from the previous line
vim.opt.smartindent = true                              -- Smarter indentation for C-like languages
vim.opt.cindent = true                                  -- Better indentation for C-like syntax


-- Open floating window with custom width and enable text wrapping
vim.keymap.set("n", "<Leader>d", ":lua vim.diagnostic.open_float(0, {scope='line', width=100, wrap=true})<CR>")

vim.wo.foldmethod = 'expr'
vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldlevelstart = 99
