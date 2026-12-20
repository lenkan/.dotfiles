# Dotfiles

Shared configs live at the root. `linux/`, `wsl/` and `macos/` hold what only applies there.

## Install

```bash
git clone https://github.com/lenkan/.dotfiles ~/.dotfiles
~/.dotfiles/linux/bootstrap.sh  # or macos/bootstrap.sh, wsl/bootstrap.sh
```

### WSL

Create the distro first. The password can be anything (bootstrap removes it).

```powershell
wsl --install Ubuntu-24.04 --name <distroname>
wsl --install FedoraLinux-44 --name <distroname>
```

Inside it, install git before running the steps above:

```bash
sudo dnf install -y git                             # Fedora
sudo apt-get update && sudo apt-get install -y git  # Ubuntu
```

Then restart the distro:

```powershell
wsl --terminate <distroname>
```

## Machine-specific config

These optional files live outside the repo and override the shared config:

- `~/.gitconfig.local`, e.g. a work `[user]`
- `~/.bashrc.local`, for interactive shells only
- `~/.nvim.local.lua`, runs after plugins are set up
- `~/opencode.jsonc`, e.g. work models; only covers projects under `~`

## Neovim

Needs Neovim 0.12+, ripgrep, fzf, gcc, tree-sitter-cli and Node 22+ (Copilot).
Plugins and language servers install on first start; run `:LspCopilotSignIn` once.

For GitHub Enterprise (ghe.com), add this to `~/.nvim.local.lua` before signing in:

```lua
vim.lsp.config('copilot', {
  settings = { ['github-enterprise'] = { uri = 'https://YOUR-ORG.ghe.com' } },
})
```

## OpenCode

To save tokens, Sonnet does the everyday work, Opus only plans and Haiku only searches.

The shared config gets these models from the `claude-agent` provider, so agents fail on machines without it. There, set the models in `~/opencode.jsonc` (IDs are listed under `/models`):

```jsonc
{
  "model": "github-copilot/claude-sonnet-5.5",
  "agents": {
    "build": { "model": "github-copilot/claude-sonnet-5.5" },
    "plan": { "model": "github-copilot/claude-opus-5.5#high" },
    "general": { "model": "github-copilot/claude-sonnet-5.5" },
    "explore": { "model": "github-copilot/claude-haiku-5.5" },
    "reviewer": { "model": "github-copilot/claude-sonnet-5.5#medium" }
  }
}
```

OpenCode also loads Claude Code's skills. The ones synced from claude.ai add about 3,000 tokens to every request and are no use here. If Claude Code is installed, turn that off:

```bash
opencode service set env OPENCODE_DISABLE_CLAUDE_CODE 1
opencode service restart
```

This also makes OpenCode ignore `CLAUDE.md`, so use `AGENTS.md` in projects. Claude Code reads it too when there's no `CLAUDE.md`.

## Other

- `scripts/sync.sh` — re-link dotfiles. Claude Code's config in `~/.claude` is only linked when `claude` is installed, so re-run it after installing
- `scripts/lint.sh` — shellcheck + shfmt
