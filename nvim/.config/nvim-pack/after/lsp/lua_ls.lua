return {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { { '.luarc.json', '.luarc.jsonc' }, '.git' },
  settings = {
    Lua = {
      workspace = {
        library = {
          "${3rd}/love2d/library",
        },
      },
      diagnostics = {
        globals = { "love", "vim" },
      },
      runtime = {
        version = 'LuaJIT',
      }
    }
  }
}
