local M = { "nvim-neo-tree/neo-tree.nvim", branch = "v3.x" }

M.dependencies = {
  "nvim-lua/plenary.nvim",
  "MunifTanjim/nui.nvim",
  "nvim-tree/nvim-web-devicons",
}

-- Neo-tree lazy loads itself
M.lazy = false

M.keys = {
  { "<A-e>", "<cmd>Neotree toggle<CR>" },
}

-- Snacks LSP rename callback
local function on_move(data)
  Snacks.rename.on_rename_file(data.source, data.destination)
end

---@type neotree.Config
M.opts = {
  event_handlers = {
    { event = "file_moved", handler = on_move },
    { event = "file_renamed", handler = on_move },
  },
  window = {
    width = 34,
  },
  default_component_configs = {
    diagnostics = {
      symbols = {
        hint = "",
        info = "",
        warn = "",
        error = "",
      },
    },
    git_status = {
      symbols = {
        deleted = "",
        renamed = "󰁕",
        untracked = "?",
        ignored = "◌",
        unstaged = "󰄱",
        staged = "",
        conflict = "",
      },
    },
  },
  filesystem = {
    follow_current_file = { enabled = true },
    group_empty_dirs = true,
    -- Only expanded folders are watched, so build folders stay quiet while collapsed
    use_libuv_file_watcher = true,
    window = {
      mappings = {
        -- Move to the recycle bin instead of deleting permanently
        ["d"] = "trash",
      },
    },
    filtered_items = {
      hide_by_pattern = { "*.tmp", "*.exe", "*.dll", "*.pck", "*.uid", "*.import" },
      always_show = { ".gitignore", ".gitattributes", ".env", ".github" },
    },
  },
}

return M
