local map = vim.keymap.set

-- Telescope
map('n', '<leader>ff', "<cmd>Telescope find_files<cr>", { desc = 'Find Files' })
map('n', '<leader>fg', "<cmd>Telescope live_grep<cr>", { desc = 'Live Grep' })
map('n', '<leader>fb', "<cmd>Telescope buffers<cr>", { desc = 'Find Buffers' })
map('n', '<leader>fh', "<cmd>Telescope help_tags<cr>", { desc = 'Help Tags' })

-- nvim-tree
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })
vim.keymap.set("n", "<leader>f", ":NvimTreeFindFile<CR>", { desc = "Focus File Explorer on current file" })

-- bufferline
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { desc = "Next Buffer" })
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { desc = "Previous Buffer" })

