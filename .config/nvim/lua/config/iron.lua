-- Iron.nvim Configuration
-- REPL (Read-Eval-Print Loop) integration

local iron = require("iron.core")

iron.setup {
  config = {
    -- Whether a repl should be discarded or not
    scratch_repl = true,
    -- Your repl definitions come here
    repl_definition = {
      sh = {
        command = {"bash"}
      },
      python = {
        command = { "python3" },
        format = require("iron.fts.common").bracketed_paste,
      }
    },
    -- How the repl window will be displayed
    repl_open_cmd = require('iron.view').split.vertical.botright(60),
  },
  -- Iron doesn't set keymaps by default anymore.
  -- You can set them here or manually add keymaps to the features you want
  keymaps = {
    send_motion = "<space>sc",
    visual_send = "<space>sc",
    send_file = "<space>sf",
    send_line = "<space>sl",
    send_mark = "<space>sm",
    mark_motion = "<space>mc",
    mark_visual = "<space>mc",
    remove_mark = "<space>md",
    cr = "<space>s<cr>",
    interrupt = "<space>s<space>",
    exit = "<space>sq",
    clear = "<space>cl",
  },
  -- If the highlight is on, you can change how it looks
  highlight = {
    italic = true
  },
  ignore_blank_lines = true, -- ignore blank lines when sending visual select lines
}

-- Function to toggle REPL focus
function IronFocusToggle()
  iron.core.focus_on(iron.core.get_current_repl())
end
