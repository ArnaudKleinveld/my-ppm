# System & Environment Rules (macOS)

## Dotfiles & Package Management (`ppm`)
- This machine manages dotfiles and tool configurations with `ppm` (Personal Package Manager).
- Repository locations in `~/.local/share/ppm/`:
  - `my-ppm` (User override repo — highest priority; GitHub: `ArnaudKleinveld/my-ppm`)
  - `pde-ppm` (Upstream Personal Development Environment)
  - `pdt-ppm` (Upstream Product Development Toolkit)
- **Strict Rule:** Never edit symlinked files in `$HOME` or `$HOME/.config/` directly, and never modify files inside upstream repos (`pde-ppm`, `pdt-ppm`).
- Always place custom configurations or overrides inside `~/.local/share/ppm/my-ppm/packages/<package>/home/...` with a `package.yml` manifest, then run `ppm install -f <package>` to stow them.
- Use `ppm update` to pull upstream repository updates (do not use `ppm src update`).

## Zsh & Powerlevel10k Startup Rules
- Zsh configuration lives in `~/.config/zsh/` (`$ZSH_CONFIG`).
- `.zshrc` is overridden in `my-ppm/packages/zsh/home/.config/zsh/.zshrc`.
- Powerlevel10k Instant Prompt is enabled at the top of `.zshrc`. Any script that prints console output during shell startup **must** run above `# BEGIN ENABLE P10K` in `.zshrc`—never inside `~/.config/zsh/*.zsh` (which sources at the bottom and triggers P10k console output warnings).
- Helper functions like `zcomp` are provided by `pde-ppm`'s `zsh` package (`aliases.zsh`). If symlinks in `~/.config/zsh/` break after an upstream reorganization, clean them with `find -L ~/.config/zsh -maxdepth 2 -type l -exec rm {} +`.

## Custom Packages & Active Projects
- **`forge-trader` backup monitor (`my-ppm/packages/forge-trader`):**
  - Script: `~/.local/bin/forge-trader-backup-alert.sh` (uses `#!/usr/bin/env zsh`).
  - Runs at the very top of `.zshrc` before P10k instant prompt.
  - Checks `$HOME/forge-trader-backups/OFFSITE_BACKUP_FAILED` and `$HOME/.forge-trader/ALERT-backup-norgate-leak` and prints a red warning if either exists.
- **Homebrew:** Managed under `/opt/homebrew` (Apple Silicon). Note that `antigravity-cli` (`agy`) is installed via Homebrew Cask (`brew upgrade --cask antigravity-cli`).
