-- Open Snacks terminals as a right-side column (stacked) so code keeps full height.
-- When two terminals are stacked, give the top one ~60% of the column height.
local TOP_RATIO = 0.6

local function resize_stacked_terminals()
  local terms = {}
  for _, w in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local buf = vim.api.nvim_win_get_buf(w)
    if vim.api.nvim_win_get_config(w).relative == "" and vim.bo[buf].filetype == "snacks_terminal" then
      table.insert(terms, w)
    end
  end
  if #terms ~= 2 then
    return
  end
  table.sort(terms, function(a, b)
    return vim.api.nvim_win_get_position(a)[1] < vim.api.nvim_win_get_position(b)[1]
  end)
  local total = vim.api.nvim_win_get_height(terms[1]) + vim.api.nvim_win_get_height(terms[2])
  vim.api.nvim_win_set_height(terms[1], math.floor(total * TOP_RATIO))
end

return {
  "folke/snacks.nvim",
  opts = {
    terminal = {
      win = {
        position = "right",
        width = 0.45,
        on_win = function()
          vim.schedule(resize_stacked_terminals)
        end,
      },
    },
  },
}
