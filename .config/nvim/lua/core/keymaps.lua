-- ======================
-- Keybinds
-- ======================
local keymap = vim.keymap.set

keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", {desc = "Clear search highlighting"})
keymap("i", "jj", "<Esc>", {desc = "Insert jj to escape"})

keymap("n", "Y", "y$")

-- Disable arrow keys
local modes = { "n", "i" }
for _, mode in ipairs(modes) do
    keymap(mode, "<left>", "<nop>")
    keymap(mode, "<right>", "<nop>")
    keymap(mode, "<up>", "<nop>")
    keymap(mode, "<down>", "<nop>")
end

-- Easier C-d, C-u to follow
keymap("n", "<C-u>", "<C-u>zz")
keymap("n", "<C-d>", "<C-d>zz")

-- Split navigation
keymap("n", "<C-h>", "<C-w>h")
keymap("n", "<C-l>", "<C-w>l")
keymap("n", "<C-j>", "<C-w>j")
keymap("n", "<C-k>", "<C-w>k")

-- Split creation
keymap("n", "<leader>v", "<C-w>v", {desc = "Vertical split"})
keymap("n", "<leader>h", "<C-w>s", {desc = "Horizontal split"})

-- Open terminal in bottom split
keymap("n", "<leader>t", function()
  vim.cmd("botright split")
  vim.cmd("resize 15")
  vim.cmd("terminal")
  vim.cmd("startinsert")
end, { desc = "Open terminal" })

-- Exit terminal mode with Esc
keymap("t", "<Esc>", [[<C-\><C-n>]], {
  desc = "Exit terminal mode",
})
