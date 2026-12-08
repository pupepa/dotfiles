return {
  -- Obsidian 🤝 Neovim (actively maintained version)
  -- https://github.com/obsidian-nvim/obsidian.nvim
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- use latest release, remove to use latest commit
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  ft = "markdown",
  cmd = { "Obsidian" },
  keys = {
    { "<leader>on", "<cmd>Obsidian new<cr>", desc = "Obsidian: new note" },
    { "<leader>ot", "<cmd>Obsidian today<cr>", desc = "Obsidian: today's note" },
    { "<leader>of", "<cmd>Obsidian search<cr>", desc = "Obsidian: grep notes" },
    { "<leader>oz", "<cmd>Obsidian quick_switch<cr>", desc = "Obsidian: quick switch" },
    { "<leader>ob", "<cmd>Obsidian backlinks<cr>", desc = "Obsidian: backlinks" },
    { "<leader>od", "<cmd>Obsidian dailies<cr>", desc = "Obsidian: daily notes" },
  },
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false, -- this will be removed in 4.0.0
    footer = {
      enabled = false,
    },
    -- Use the title as the filename instead of a Zettel ID
    note_id_func = function(title)
      if title ~= nil and vim.trim(title) ~= "" then
        return vim.trim(title)
      end

      return os.date("%Y%m%d%H%M%S")
    end,
    frontmatter = {
      -- Omit `id` and aliases that duplicate the filename
      func = function(note)
        local out = require("obsidian.builtin").frontmatter(note)
        local stem = note.path and note.path.stem
        out.id = nil
        out.aliases = vim.tbl_filter(function(alias)
          return alias ~= stem
        end, out.aliases or {})

        return out
      end,
    },
    workspaces = {
      {
        name = "work",
        path = "~/Obsidian/work",
        overrides = {
          daily_notes = {
            folder = "Daily",
            date_format = "YYYY-MM-DD",
          },
        },
      },
      {
        name = "personal",
        path = "~/Obsidian/pupepa",
      },
    },
    picker = {
      name = "telescope.nvim",
    }
  },
}
