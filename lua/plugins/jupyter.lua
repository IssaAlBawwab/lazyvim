return {
  -- Molten: Jupyter kernel execution inside Neovim
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    dependencies = {
      "3rd/image.nvim",
    },
    init = function()
      -- Output displayed as virtual text below the cell
      vim.g.molten_output_virt_lines = true
      -- Don't open output window automatically
      vim.g.molten_auto_open_output = false
      -- Image provider (uses image.nvim)
      vim.g.molten_image_provider = "image.nvim"
      -- Wrap long output lines
      vim.g.molten_wrap_output = true
      -- Max output height in lines
      vim.g.molten_virt_text_max_lines = 20
    end,
    keys = {
      { "<localleader>mi", "<cmd>MoltenInit<CR>", desc = "Molten Init Kernel" },
      { "<localleader>mo", "<cmd>MoltenEvaluateOperator<CR>", desc = "Molten Eval Operator" },
      { "<localleader>ml", "<cmd>MoltenEvaluateLine<CR>", desc = "Molten Eval Line" },
      { "<localleader>mr", "<cmd>MoltenReevaluateCell<CR>", desc = "Molten Re-eval Cell" },
      { "<localleader>md", "<cmd>MoltenDelete<CR>", desc = "Molten Delete Cell" },
      { "<localleader>mx", "<cmd>MoltenInterrupt<CR>", desc = "Molten Interrupt" },
      { "<localleader>ms", "<cmd>MoltenShowOutput<CR>", desc = "Molten Show Output" },
      { "<localleader>mh", "<cmd>MoltenHideOutput<CR>", desc = "Molten Hide Output" },
      {
        "<localleader>mv",
        ":<C-u>MoltenEvaluateVisual<CR>gv",
        mode = "v",
        desc = "Molten Eval Visual",
      },
    },
  },

  -- image.nvim: Render images (plots) in terminal
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty",
      max_width = 100,
      max_height = 12,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
  },

  -- Jupytext: Seamlessly edit .ipynb files as plain text
  {
    "GCBallesteros/jupytext.nvim",
    opts = {
      style = "hydrogen",  -- Use # %% cell markers
      output_extension = "auto",
      force_ft = nil,
    },
  },

  -- NotebookNavigator: Cell navigation and execution helpers
  {
    "GCBallesteros/NotebookNavigator.nvim",
    dependencies = {
      "nvim-mini/mini.comment",
      "benlubas/molten-nvim",
    },
    keys = {
      { "]h", function() require("notebook-navigator").move_cell("d") end, desc = "Next Cell" },
      { "[h", function() require("notebook-navigator").move_cell("u") end, desc = "Prev Cell" },
      { "<localleader>me", function() require("notebook-navigator").run_cell() end, desc = "Run Cell" },
      { "<localleader>mE", function() require("notebook-navigator").run_and_move() end, desc = "Run Cell & Move" },
    },
    opts = {
      cell_markers = {
        python = "# %%",
      },
    },
  },
}
