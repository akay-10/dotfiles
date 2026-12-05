# dotfiles

Personal dotfiles for zsh, tmux, Neovim (LazyVim), and a few terminal/TUI apps.
Each top-level folder is a self-contained package whose contents mirror the
layout under `$HOME`, meant to be symlinked into place with
[GNU Stow](https://www.gnu.org/software/stow/).

## Layout

| Package        | Symlinks to                     | What it configures                              |
|----------------|----------------------------------|--------------------------------------------------|
| `bash/`        | `~/.bashrc`                      | Bash shell (fallback shell)                      |
| `zsh/`         | `~/.zshrc`                       | Zsh shell (primary shell, oh-my-zsh)             |
| `oh-my-zsh/`   | `~/.oh-my-zsh`                    | Oh My Zsh + custom plugins (vendored in-repo)    |
| `tmux/`        | `~/.tmux.conf`, `~/.tmux/`        | tmux config + plugins (via tpm)                  |
| `nvim/`        | `~/.config/nvim`                 | Neovim config (LazyVim-based)                    |
| `kitty/`       | `~/.config/kitty`                | kitty terminal                                   |
| `alacritty/`   | `~/.config/alacritty`            | Alacritty terminal                               |
| `btop/`        | `~/.config/btop`                 | btop system monitor                              |
| `htop/`        | `~/.config/htop`                 | htop process viewer                              |
| `clang-format/`| `~/.clang-format`                | Global C/C++ formatting style                    |

## Prerequisites

Required, no matter which packages you stow:

- `git`
- [GNU Stow](https://www.gnu.org/software/stow/) — `sudo dnf install stow` / `sudo apt install stow` / `brew install stow`
- `zsh` (Oh My Zsh itself is vendored in this repo, no separate install needed)

Per package, install only what you intend to use:

- **nvim** — Neovim ≥ 0.9, `ripgrep`, a C compiler + `make` (for Treesitter parsers), and a [Nerd Font](https://www.nerdfonts.com/) in your terminal for icons. First launch bootstraps [lazy.nvim](https://github.com/folke/lazy.nvim) and installs all plugins automatically.
- **tmux** — `tmux` itself; plugins are vendored in-repo and managed by [tpm](https://github.com/tmux-plugins/tpm) (submodule).
- **kitty** / **alacritty** — whichever terminal emulator(s) you use.
- **btop** — v1.4.7 or newer (config was regenerated against that version).
- **htop**
- **clang-format** — the `clang-format` binary, if you want it enforced.

Optional integrations referenced from `zsh/.zshrc` / `bash/.bashrc` — all guarded, so the shell starts up fine even if these aren't installed:

- [atuin](https://atuin.sh) (shell history)
- [zoxide](https://github.com/ajeetdsouza/zoxide)
- [pyenv](https://github.com/pyenv/pyenv)
- Rust (`~/.cargo/bin` on `PATH`)
- Go (`~/go/bin` on `PATH`)
- [LM Studio CLI](https://lmstudio.ai/) (`lms`)
- [opencode CLI](https://github.com/sst/opencode) — also wired into Neovim via `opencode.nvim`; install with `npm install -g @opencodehq/opencode` then `opencode auth login`
- GitHub Copilot — wired into Neovim via `copilot.lua`; run `:Copilot auth` after plugins install
- Android SDK / Expo tooling (`~/Android/Sdk`)

## Onboarding on a new machine

1. **Clone with submodules:**
   ```sh
   git clone --recurse-submodules git@github.com:akay-10/dotfiles.git ~/dotfiles
   cd ~/dotfiles
   ```
   If you already cloned without `--recurse-submodules`:
   ```sh
   git submodule update --init --recursive
   ```

2. **Preview what stow would do** (optional sanity check, especially if `$HOME` already has config files for these apps):
   ```sh
   stow -n -v bash zsh oh-my-zsh tmux nvim kitty alacritty btop htop clang-format
   ```

3. **Symlink everything** (drop any packages you don't need):
   ```sh
   stow bash zsh oh-my-zsh tmux nvim kitty alacritty btop htop clang-format
   ```
   If stow complains about an existing real file at a target path (e.g. a
   stock `~/.bashrc`), back it up and remove it, or re-run with `--adopt` to
   pull the existing file into the repo instead — then `git status` to check
   whether it clobbered something you wanted to keep, and `git checkout` to
   revert if so.

4. **Make zsh your login shell** (skip if it already is):
   ```sh
   chsh -s "$(command -v zsh)"
   ```

5. **tmux plugins** — the plugin sources are already vendored in-repo, but
   open tmux and press `prefix + I` to have tpm re-link/install anything
   missing.

6. **Neovim** — just launch `nvim`; `lazy.nvim` bootstraps itself and
   installs every plugin from `lazy-lock.json` on first run.

7. **Install whichever optional tools from the Prerequisites list above
   you actually want** (atuin, zoxide, pyenv, rustup, Go, LM Studio, opencode,
   Copilot, Android SDK). Everything degrades gracefully if skipped.

## Keeping submodules up to date

```sh
cd ~/dotfiles
git submodule update --remote --merge   # pull latest for each submodule
git add .gitmodules '*'                 # stage the updated submodule pointers
git commit -m "Update submodules"
```

## Making and pushing changes

Edited files under `$HOME` are symlinks back into this repo, so changes made
to e.g. `~/.zshrc` or `~/.config/nvim/...` show up directly as a diff here:

```sh
cd ~/dotfiles
git status            # see what changed
git add -A
git commit -m "Describe what changed and why"
git push
```

For a new tool you want to track: create a top-level folder named after the
tool, mirror the exact path it expects under `$HOME` inside that folder
(e.g. `foo/.config/foo/config.toml`), then `stow foo` to symlink it in and
`git add` the new package.
