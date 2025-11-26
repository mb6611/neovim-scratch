-- Telescope Configuration
-- Modern fuzzy finder for Neovim

local telescope = require('telescope')

telescope.setup {
  defaults = {
    -- Default configuration for telescope goes here:
    mappings = {
      i = {
        -- Insert mode mappings
        ["<C-j>"] = "move_selection_next",
        ["<C-k>"] = "move_selection_previous",
      },
      n = {
        -- Normal mode mappings
        ["<C-j>"] = "move_selection_next",
        ["<C-k>"] = "move_selection_previous",
      },
    },
  },
  pickers = {
    -- Default configuration for builtin pickers goes here
    find_files = {
      theme = "dropdown",
    },
  },
  extensions = {
    -- Extension configuration goes here
    zoxide = {
      prompt_title = "[ Zoxide directories ]",
      mappings = {
        default = {
          after_action = function(selection)
            print("Directory changed to " .. selection.path)
          end
        },
      },
    },
  },
}

-- Load extensions
telescope.load_extension('zoxide')
