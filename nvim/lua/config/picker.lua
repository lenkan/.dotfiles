local fzf = require 'fzf-lua'
local actions = require 'fzf-lua.actions'

local M = {}

local function switch_to(picker)
  return function(_, opts)
    fzf[picker] { query = opts.last_query }
  end
end

function M.setup()
  fzf.setup {
    keymap = {
      builtin = {
        true,
        ['<C-o>'] = 'toggle-preview',
        ['<M-j>'] = 'preview-half-page-down',
        ['<M-k>'] = 'preview-half-page-up',
      },
      -- Ctrl+F / Ctrl+B move the cursor, as in fzf in bash. fzf-lua's default makes them scroll the list.
      -- The preview scrolls half a page with Alt+J / Alt+K, next to Ctrl+J / Ctrl+K that move in the list,
      -- and a page with fzf-lua's default Shift+Down / Shift+Up.
      fzf = {
        true,
        ['ctrl-f'] = 'forward-char',
        ['ctrl-b'] = 'backward-char',
        ['ctrl-o'] = 'toggle-preview',
        ['alt-j'] = 'preview-half-page-down',
        ['alt-k'] = 'preview-half-page-up',
      },
    },
    -- The details column shows what a key runs, which for Lua keys is only "function: 0x…"
    keymaps = { show_details = false },
    buffers = {
      prompt = '$ ',
      actions = { ['alt-s'] = { fn = switch_to 'files', header = 'Switch to files' } },
    },
    files = {
      cwd_prompt = false,
      prompt = '> ',
      actions = { ['alt-s'] = { fn = switch_to 'buffers', header = 'Switch to buffers' } },
    },
    lsp = {
      document_symbols = {
        prompt = '@ ',
        actions = { ['alt-s'] = { fn = switch_to 'lsp_live_workspace_symbols', header = 'Workspace symbols' } },
      },
      workspace_symbols = {
        prompt = '# ',
        actions = { ['alt-s'] = { fn = switch_to 'lsp_document_symbols', header = 'Document symbols' } },
      },
    },
    -- One key toggles staging. The default Left / Right still work.
    git = {
      status = {
        actions = {
          ['ctrl-s'] = { fn = actions.git_stage_unstage, reload = true },
        },
      },
    },
  }

  -- Lists that Neovim and plugins ask you to choose from, such as code actions (gra), open in fzf-lua
  fzf.register_ui_select()
end

return M
