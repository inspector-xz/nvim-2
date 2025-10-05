-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- Get the path and filename of the current script

local status_safe, lazy = pcall(require, "lazy")
if not status_safe then
	print(lazy)
	return
end

-- options ini bakal memicu git-remote-https yang membuat penggunaan ram besar!
-- local options = {
-- 	checker = { enabled = true, notify = false },
-- 	change_detection = { enabled = true, notify = false },
-- }

-- pakai ini, jika update harus menggunakan Lazy update!
local options = {
	checker = { enabled = false, notify = false },
	change_detection = { enabled = false, notify = false },
}

local myLibrary = { { import = "plugins" }, { import = "plugins.lsp" } }
lazy.setup(myLibrary, options)

vim.api.nvim_create_autocmd("BufReadPre", {
	pattern = "*",
	callback = function()
		local max_file_size = 100 * 1024 -- 100 KB
		local file_size = vim.fn.getfsize(vim.fn.expand("%"))
		if file_size < max_file_size then
		end
	end,
})
