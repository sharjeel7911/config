return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      -- 1. Remove the time section (lualine_z in LazyVim contains the time)
      opts.sections.lualine_z = {}

      -- 2. Clean up right-hand side clutter (remove lazy updates, dap, debug counters)
      opts.sections.lualine_x = {
        {
          "diff",
          symbols = {
            added = " ",
            modified = " ",
            removed = " ",
          },
          source = function()
            local gitsigns = vim.b.gitsigns_status_dict
            if gitsigns then
              return {
                added = gitsigns.added,
                modified = gitsigns.changed,
                removed = gitsigns.removed,
              }
            end
          end,
        },
      }

      -- 3. Clean and minimal position info on right (progress & line:column)
      opts.sections.lualine_y = {
        { "progress", padding = { left = 1, right = 1 } },
        { "location", padding = { left = 0, right = 1 } },
      }

      -- 4. Clean up separators for a sleek floating aesthetic
      opts.options.component_separators = { left = "", right = "" }
      opts.options.section_separators = { left = "", right = "" }
    end,
  },
}
