local map = vim.keymap.set

map("n", "<C-n>", ":NvimTreeToggle<CR>")
map("n", "<C-p>", "<cmd>Telescope find_files<CR>")
map("n", "<C-f>", "<cmd>Telescope live_grep<CR>")
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>")
map("n", "<C-\\>", ":ToggleTerm<CR>")
