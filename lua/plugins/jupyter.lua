return {
  -- Molten: Jupyter kernel execution inside Neovim
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    init = function()
      -- Output displayed as virtual text below the cell
      vim.g.molten_output_virt_lines = true
      -- Don't open output window automatically
      vim.g.molten_auto_open_output = false
      -- Molten has no snacks.image backend, so plots render as text.
      -- To get inline plots back: set this to "image.nvim" and re-add
      -- "3rd/image.nvim" as a dependency of this spec.
      vim.g.molten_image_provider = "none"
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
