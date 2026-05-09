vim.keymap.set("n", "<leader>h", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

local function listed_buffers()
  return vim.tbl_filter(function(buf)
    return vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted
  end, vim.api.nvim_list_bufs())
end

local function close_buffer()
  local current = vim.api.nvim_get_current_buf()

  if not vim.bo[current].buflisted then
    if vim.fn.winnr("$") > 1 then
      vim.cmd.close()
    end
    return
  end

  if vim.bo[current].modified then
    vim.notify("Buffer has unsaved changes", vim.log.levels.WARN)
    return
  end

  if #listed_buffers() <= 1 then
    vim.cmd.enew()
  else
    vim.cmd.bprevious()
  end

  if vim.api.nvim_buf_is_valid(current) then
    vim.cmd.bdelete(current)
  end
end

vim.api.nvim_create_user_command("CloseBuffer", close_buffer, {})

vim.keymap.set("n", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Move to upper window" })
vim.keymap.set("n", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Move to right window" })

vim.keymap.set("i", "<C-h>", "<esc><cmd>wincmd h<cr>", { desc = "Move to left window" })
vim.keymap.set("i", "<C-j>", "<esc><cmd>wincmd j<cr>", { desc = "Move to lower window" })
vim.keymap.set("i", "<C-k>", "<esc><cmd>wincmd k<cr>", { desc = "Move to upper window" })
vim.keymap.set("i", "<C-l>", "<esc><cmd>wincmd l<cr>", { desc = "Move to right window" })

vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
vim.keymap.set("t", "<C-h>", [[<C-\><C-n><cmd>wincmd h<cr>]], { desc = "Move to left window" })
vim.keymap.set("t", "<C-j>", [[<C-\><C-n><cmd>wincmd j<cr>]], { desc = "Move to lower window" })
vim.keymap.set("t", "<C-k>", [[<C-\><C-n><cmd>wincmd k<cr>]], { desc = "Move to upper window" })
vim.keymap.set("t", "<C-l>", [[<C-\><C-n><cmd>wincmd l<cr>]], { desc = "Move to right window" })
