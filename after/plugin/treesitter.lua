require'nvim-treesitter.configs'.setup {
  ensure_installed = {
    "c","javascript","php","typescript","lua",
    "vim","vimdoc","query","markdown","markdown_inline"
  },

  sync_install = false,
  auto_install = true,

  highlight = {
    enable = true,
    additional_vim_regex_highlighting = false,
  },

  -- 👇 Add this block
  textobjects = {
    select = {
      enable = true,
      lookahead = true, -- Automatically jump forward to textobj
      keymaps = {
        -- function textobjects
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
      },
    },
    move = {
      enable = true,
      set_jumps = true,
      goto_next_start = { ["]m"] = "@function.outer" },
      goto_next_end   = { ["]M"] = "@function.outer" },
      goto_previous_start = { ["[m"] = "@function.outer" },
      goto_previous_end   = { ["[M"] = "@function.outer" },
    },
  },
}

