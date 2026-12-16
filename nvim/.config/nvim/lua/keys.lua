-- Remaps
local keymap = vim.keymap.set

-- System clipboard
keymap("n", "<leader>y", '"+y')
keymap("n", "<leader>p", '"+p')
keymap("v", "<leader>y", '"+y')
keymap("v", "<leader>p", '"+p')

-- Better scrolling
keymap("n", "<C-d>", "<C-d>zz")
keymap("n", "<C-u>", "<C-u>zz")

-- Move blocks of code up and down
keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

-- Netrw
keymap('n', "<leader>e", ":Ex<CR>")

-- Navegação entre splits do nvim e panes do herdr (estilo vim-tmux-navigator).
-- Dentro do tmux, o plugin vim-tmux-navigator continua cuidando disso.
local herdr_pane = os.getenv("HERDR_PANE_ID")
if herdr_pane and not os.getenv("TMUX") then
  vim.g.tmux_navigator_no_mappings = 1
  local dirs = { h = "left", j = "down", k = "up", l = "right" }
  for key, dir in pairs(dirs) do
    keymap("n", "<C-" .. key .. ">", function()
      local win = vim.api.nvim_get_current_win()
      vim.cmd("wincmd " .. key)
      if win == vim.api.nvim_get_current_win() then
        vim.fn.jobstart({ "herdr", "pane", "focus", "--pane", herdr_pane, "--direction", dir })
      end
    end, { silent = true, desc = "Navegar split/pane " .. dir })
  end
end
