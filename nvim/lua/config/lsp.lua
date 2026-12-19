local mason_lspconfig = require 'mason-lspconfig'

local M = {}

function M.accept_inline_completion()
  if not vim.lsp.inline_completion.get() then
    return '<Tab>'
  end
end

-- TypeScript 7 dropped tsserver, which ts_ls needs, and ships its own server in tsc
local function uses_native_ts(bufnr)
  local manifest = vim.fs.find('node_modules/typescript/package.json', {
    upward = true,
    path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
  })[1]
  if not manifest then
    return false
  end

  local ok, pkg = pcall(vim.json.decode, table.concat(vim.fn.readfile(manifest), '\n'))
  local version = ok and type(pkg.version) == 'string' and vim.version.parse(pkg.version)
  return version and version.major >= 7 or false
end

function M.setup()
  for server, native in pairs { ts_ls = false, tsc = true } do
    local default = assert(vim.lsp.config[server], server .. ' config not found, is nvim-lspconfig loaded?')
    local default_root_dir = default.root_dir
    assert(type(default_root_dir) == 'function', server .. ' has no root_dir function')
    vim.lsp.config(server, {
      cmd = default.cmd, -- shares a cache with root_dir, so keep them together
      root_dir = function(bufnr, on_dir)
        if uses_native_ts(bufnr) == native then
          default_root_dir(bufnr, on_dir)
        end
      end,
    })
  end

  -- Merged over nvim-lspconfig's defaults. The other servers use those as they are.
  vim.lsp.config('lua_ls', {
    settings = {
      Lua = {
        -- Know Neovim's Lua API (`vim.*`)
        runtime = { version = 'LuaJIT' },
        workspace = { library = { vim.env.VIMRUNTIME } },
        format = { enable = false }, -- stylua formats instead
      },
    },
  })

  local servers = {
    'bashls',
    'ts_ls',
    'biome',
    'jsonls',
    'cssls',
    'html',
    'basedpyright',
    'ruff',
    'rust_analyzer',
    'stylua',
    'lua_ls',
    'copilot',
  }
  -- Mason builds gopls with `go install`, so it fails on a machine without Go
  if vim.fn.executable 'go' == 1 then
    table.insert(servers, 'gopls')
  end

  mason_lspconfig.setup { ensure_installed = servers }

  vim.lsp.enable 'tsc'
  vim.lsp.inline_completion.enable()
end

return M
