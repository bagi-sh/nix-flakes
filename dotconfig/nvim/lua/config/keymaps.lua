local opts = { noremap = true, silent = true }

-- File & Session
vim.keymap.set("n", "<C-q>", "<cmd> q <CR>", opts)

-- Floating Terminal
vim.keymap.set("n", "<leader>ft", ":Floaterminal<CR>", { desc = "Toggle Floating Terminal" })

-- Buffer Navigation
vim.keymap.set("n", "<Tab>", ":bnext<CR>", opts)
vim.keymap.set("n", "<S-Tab>", ":bprevious<CR>", opts)

-- Fast Escape
vim.keymap.set("i", "kj", "<ESC>", { noremap = true, silent = true, desc = "Exit insert mode", nowait = true })
vim.keymap.set("v", "kj", "<ESC>", { noremap = true, silent = true, desc = "Exit visual mode", nowait = true })

-- Number Adjustments
vim.keymap.set("n", "<leader>+", "<C-a>", opts)
vim.keymap.set("n", "<leader>-", "<C-x>", opts)

-- Window Splits & Management
vim.keymap.set("n", "<leader>v", "<C-w>v", opts)
vim.keymap.set("n", "<leader>h", "<C-w>s", opts)
vim.keymap.set("n", "<leader>se", "<C-w>=", opts)
vim.keymap.set("n", "<leader>xs", ":close<CR>", opts)
