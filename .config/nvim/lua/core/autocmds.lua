-- ======================
-- Autocommands
-- ======================

-- Wrap markdown files
vim.api.nvim_create_autocmd({'BufEnter', 'BufWinEnter'}, {
  pattern = {'*.md'},
  callback = function(ev)
    vim.opt_local.wrap = true
  end
})

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.hl_op({higroup = "Visual"})
    end
})

-- Allow <Esc> to work in rnvimr
vim.api.nvim_create_autocmd("FileType", {
    pattern = "rnvimr",
    callback = function()
        vim.keymap.set("t", "<Esc>", "<Esc>", {
            buffer = true,
            noremap = true,
            silent = true,
        })
    end,
})
