return {
  "saghen/blink.cmp",
  build = "cargo build --release",
  version = "1.*",
  opts = {
    fuzzy = {
      implementation = "prefer_rust",
    },
    keymap = {
      preset = "none",
      ["<Tab>"] = { "accept", "fallback" },
      ["<C-space>"] = { "show", "hide" },
    },
    completion = {
      ghost_text = {
        enabled = false,
      },
      menu = {
        auto_show = true,
      },
      trigger = {
        prefetch_on_insert = false,
      },
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
  },
}

