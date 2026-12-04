require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jj", "<ESC>")

map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")


-- Duplicate current line
map("n", "<A-S-j>", "yyp", { desc = "Duplicate line below" })
map("n", "<A-S-k>", "yyP", { desc = "Duplicate line above" })


-- Center cursor after scrolling
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })

-- Center current line
map("n", "n", "nzz", { desc = "Next search result and center" })
map("n", "N", "Nzz", { desc = "Previous search result and center" })
map("n", "*", "*zz", { desc = "Search word forward and center" })
map("n", "#", "#zz", { desc = "Search word backward and center" })

-- Move lines
map("n", "<A-j>", "<cmd>move .+1<CR>==")
map("n", "<A-k>", "<cmd>move .-2<CR>==")


map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Add blank lines
map("n", "<leader>o", "o<Esc>")
map("n", "<leader>O", "O<Esc>")


-- Stay in visual mode when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- nvim tree
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", {
  desc = "NvimTree toggle window",
})
