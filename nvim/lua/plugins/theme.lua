return {
  {
    "git@github.com:maximusdionyssopoulos/rapture.git",
    lazy = false,
    priority = 1000,
    init = function()
      vim.opt.runtimepath:prepend(vim.fn.stdpath("data") .. "/lazy/rapture/rapture.nvim")
    end,
    opts = {
      transparent = false,
      terminal_colors = true,
    },
    config = function(_, opts)
      require("rapture").setup(opts)
      vim.cmd.colorscheme("rapture")
    end,
  },
  -- Configure lualine to use rapture theme
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = require("rapture").lualine()
    end,
  },
}
