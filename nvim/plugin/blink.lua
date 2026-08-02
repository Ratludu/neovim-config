vim.pack.add({ { src = "https://github.com/Saghen/blink.cmp", version = vim.version.range("1.*") } })

require("blink.cmp").setup({
  keymap = { preset = "enter" },
  appearance = { nerd_font_variant = "mono" },
  sources = { default = { "lsp", "path", "snippets", "buffer" } },
  fuzzy = { implementation = "prefer_rust_with_warning" },
  signature = { enabled = true },
})
