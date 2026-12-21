-- Line Numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Highlight
vim.opt.cursorline = true

-- Undo
vim.opt.undofile = true

-- Save Shortcut
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>w", ":w<CR>")

-- Compile and Run Shortcut (no console window)
vim.keymap.set("n", "<leader>r", ":w<CR>:!g++ -g -std=gnu++17 % -I C:/Users/jolyd/Desktop/Projects/NMPS -o %:r.exe -luser32 -lgdi32 -lwinmm -mwindows && start %:r.exe<CR>")

-- Same, but keeps the console so you can see printed text
vim.keymap.set("n", "<leader>R", ":w<CR>:!g++ -g -std=gnu++17 % -I C:/Users/jolyd/Desktop/Projects/NMPS -o %:r.exe -luser32 -lgdi32 -lwinmm && start %:r.exe<CR>")

vim.keymap.set("n", "<leader>m", function()
    vim.cmd("w")
    vim.cmd("botright 12new")
    vim.fn.termopen(
        'cd /d C:\\Users\\jolyd\\Desktop\\Projects\\NMPS && ' ..
        'taskkill /F /IM nmps.exe >nul 2>&1 & ' ..
        'g++ -g -std=gnu++17 nmps.cpp -o nmps.exe -luser32 -lgdi32 -lwinmm && nmps.exe'
    )
    vim.cmd("startinsert")
end)

-- Lua config Shortcut
vim.keymap.set("n", "<leader>l", ":e " .. vim.fn.stdpath("config") .. "/init.lua<CR>")

-- Double Marks
vim.keymap.set("i", '"', '""<Left>')
vim.keymap.set("i", "'", "''<Left>")
vim.keymap.set("i", "(", "()<Left>")
vim.keymap.set("i", "[", "[]<Left>")
vim.keymap.set("i", "{", "{}<Left>")

vim.keymap.set("i", "<CR>", function()
  local line = vim.api.nvim_get_current_line()
  local col = vim.api.nvim_win_get_cursor(0)[2]
  local before = line:sub(col, col)
  local after = line:sub(col + 1, col + 1)
  if before == "{" and after == "}" then
    return "<CR><Esc>O"
end
  return "<CR>"
end, { expr = true })

-- Better Colors
vim.opt.termguicolors = true  

-- Built in themes
vim.cmd.colorscheme("habamax")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
  checker = { enabled = true },
})

