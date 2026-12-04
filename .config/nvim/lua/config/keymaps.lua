-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local Util = require("lazyvim.util")
local map = require("utils").map

-- Better window navigation
-- map("n", "<C-h>", "<C-w>h")
-- map("n", "<C-j>", "<C-w>j")
-- map("n", "<C-l>", "<C-w>l")
-- map("n", "<C-k>", "<C-w>k")

-- for _, k in ipairs({ ",", ".", ";" }) do
--   vim.keymap.del("i", k)
-- end

-- Resize with arrows
map("n", "<Up>", ":resize -2<CR>", { desc = "Resize pane up -2" })
map("n", "<Down>", ":resize +2<CR>", { desc = "Resize pane down +2" })
map("n", "<Left>", ":vertical resize -2<CR>", { desc = "Resize pane left -2" })
map("n", "<Right>", ":vertical resize +2<CR>", { desc = "Resize pane right +2" })

-- keep the curso in place when joining lines with J
map("n", "J", "mzJ`z", { desc = "Keep the cursor in place when joining lines with J", silent = true })

-- Move text up and down
map("x", "J", ":move '>+1<CR>gv-gv", { desc = "Move line up", silent = true })
map("x", "K", ":move '<-2<CR>gv-gv", { desc = "Move line down", silent = true })

map("v", "<A-j>", ":m .+1<CR>==", { desc = "Move line up", noremap = true })
map("v", "<A-k>", ":m .-2<CR>==", { desc = "Move line down", noremap = true })
map("v", "p", '"_dP')

-- Navigate tabs
map("n", "<C-n>", ":tabnext<CR>", { desc = "Tab Next", silent = true })
map("n", "<C-p>", ":tabprev<CR>", { desc = "Tab Previous" })

-- Navigate buffers
map("n", "<S-l>", ":bnext<CR>", { desc = "Buffer next", silent = true })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Buffer previous", silent = true })

-- easy replace
map("n", "<leader>S", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Easy replace" })

-- Change split orientation
map("n", "<leader>tk", "<C-w>t<C-w>K", { desc = "Change split orientation left", silent = true }) -- change vertical to horizontal
map("n", "<leader>th", "<C-w>t<C-w>H", { desc = "Change split orientation right", silent = true }) -- change horizontal to vertical

-- format current buffer
map("n", "<leader>f", function()
  require("conform").format({ lsp_format = "fallback" })
end, { desc = "Format current buffer", silent = true })

-- Copy Pasting
map("x", "<leader>p", '"_dP', { desc = "Replace without yanking" })
map("n", "<leader>d", '"_d', { desc = "Delete without yanking" }) -- e.g <leader>dd deletes the current line without yanking it
map("n", "<leader>D", '"_D', { desc = "Delete until EOL without yanking" })
map("n", "<leader>c", '"_c', { desc = "Change without yanking" })
map("n", "<leader>C", '"_C', { desc = "Change until EOL without yanking" })

-- map("", "<leader>y", '"+y', { desc = "Yank to clipboard" }) -- E.g: <leader>yy will yank current line to os clipboard
-- map("", "<leader>Y", '"+y$', { desc = "Yank until EOL to clipboard" })
-- map("n", "<leader>p", '"+p', { desc = "Paste after cursor from clipboard" })
-- map("n", "<leader>P", '"+P', { desc = "Paste before cursor from clipboard" })

--------------------------------------------------------------------------------------------------
-- Floating terminal
--------------------------------------------------------------------------------------------------
-- map("n", "<leader>fP", function()
--   Util.float_term("ipython3", { cwd = Util.get_root() })
-- end, { desc = "Terminal ipython3 (cwd)", silent = true })

map("n", "<leader>tc", function()
  Snacks.terminal.toggle("claude", {
    cwd = LazyVim.root(),
    win = { position = "right", width = 0.4 },
  })
end, { desc = "Toggle Claude Code" })

map("n", "<leader>tt", function()
  Snacks.terminal.toggle(nil, { cwd = LazyVim.root() })
end, { desc = "Toggle terminal" })

-- Exit insert mode in terminal
vim.keymap.set("t", "<C-w>h", "<C-\\><C-n><C-w>h", { silent = true })
vim.keymap.set("t", "<ESC><ESC>", "<C-\\><C-n><C-w>h", { silent = true })

--------------------------------------------------------------------------------------------------
-- Harpoon
--------------------------------------------------------------------------------------------------
map("n", "<C-e>", function()
  require("harpoon.ui").toggle_quick_menu()
end, { desc = "Harpoon toggle quick menu", silent = true })

map("n", "<C-a>", function()
  require("harpoon.mark").add_file()
end, { desc = "Add file to harpoon", silent = true })

map("n", "<leader>hn", function()
  require("harpoon.ui").nav_next()
end, { desc = "Harpoon navigate next", silent = true })

map("n", "<leader>hp", function()
  require("harpoon.ui").nav_prev()
end, { desc = "Harpoon navigate previous", silent = true })

for i = 1, 9 do
  map("n", string.format("<M-%s>", i), function()
    require("harpoon.ui").nav_file(i)
  end, { desc = string.format("Navigate to file # %s", i), silent = true })
end

--------------------------------------------------------------------------------------------------
-- Telescope
--------------------------------------------------------------------------------------------------
map("n", "<space>fB", ":Telescope file_browser<CR>", { desc = "Open Telescope - File Browser", noremap = true })
map("n", "<space>o", ":Telescope buffers<CR>", { desc = "Open Telescope - Buffers", noremap = true })
map("n", "<space>fg", ":Telescope git_files<CR>", { desc = "Open Telescope - Git Files", noremap = true })

-- open file_browser with the path of the current buffer
map(
  "n",
  "<space>p",
  ":Telescope file_browser path=%:p:h select_buffer=true<CR>",
  { desc = "Open telescope file browser from the current buffer", noremap = true }
)

-- Close currently open buffer
map("n", "<space>k", function()
  vim.api.nvim_buf_delete(0, { force = true })
end, { desc = "Delete currnt buffer", noremap = true })
