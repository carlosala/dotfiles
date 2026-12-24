local map = vim.keymap.set
local silent = { silent = true }

-- basic
map("n", "<Leader>w", "<Cmd>w<CR>", silent)
map("n", "<Leader>q", "<Cmd>q<CR>", silent)
map("n", "<Space>", "<Nop>", silent)

map("x", "J", ":m '>+1<CR>gv=gv", silent)
map("x", "K", ":m '<-2<CR>gv=gv", silent)

map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

map("n", "<Leader>ss", "<C-w>v", silent)
map("n", "<Leader>sv", "<C-w>s", silent)
map({ "n", "x" }, "<M-j>", "<C-d>zz", silent)
map({ "n", "x" }, "<M-k>", "<C-u>zz", silent)
map("n", "n", "nzz")
map("n", "N", "Nzz")

map({ "n", "x" }, "<Leader>y", '"+y', silent)
map("n", "x", '"_x', silent)
map("x", "<Leader>x", '"_x', silent)
map({ "n", "x" }, "<Leader>c", '"_c', silent)
map({ "n", "x" }, "<Leader>d", '"_d', silent)
map("x", "<Leader>p", '"_dP', silent)

-- diagnostic
map("n", "<Leader>e", vim.diagnostic.open_float, silent)

-- plugins
map("n", "<Leader>n", "<Cmd>NvimTreeFindFile<CR>", silent)
map("n", "<Leader>vd", "<Cmd>Gvdiffsplit!<CR>", silent)
map("n", "<Leader>o", "<Cmd>NoiceDismiss<CR>", silent)

-- fzf
map("n", "<Leader>ff", "<Cmd>FzfLua global<CR>", silent)
map("n", "<Leader>fg", "<Cmd>FzfLua git_files<CR>", silent)
map("n", "<Leader>fs", '<Cmd>FzfLua grep search=""<CR>', silent)
map("n", "<Leader>fh", "<Cmd>FzfLua helptags<CR>", silent)
map("n", "<Leader>fo", "<Cmd>FzfLua buffers<CR>", silent)
