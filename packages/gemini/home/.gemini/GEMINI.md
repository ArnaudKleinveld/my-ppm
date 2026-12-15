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
- `.zshrc` comes directly from `pde-ppm/zsh` (no `.zshrc` override needed in `my-ppm`).
- Powerlevel10k Instant Prompt is enabled at the top of `.zshrc`. Any script in `~/.config/zsh/*.zsh` (which sources at the bottom) that prints console output **must** defer output until the first prompt via `add-zsh-hook precmd <fn>` (deregistering itself with `add-zsh-hook -d precmd <fn>`), otherwise it triggers P10k instant prompt console output warnings.
- Helper functions like `zcomp` are provided by `pde-ppm`'s `zsh` package (`aliases.zsh`). If symlinks in `~/.config/zsh/` break after an upstream reorganization, clean them with `find -L ~/.config/zsh -maxdepth 2 -type l -exec rm {} +`.

## Custom Packages & Active Projects
- **`forge-trader` backup monitor (`my-ppm/packages/forge-trader`):**
  - Script: `~/.config/zsh/forge-trader-backup-alert.zsh` (stowed into `$ZSH_CONFIG`, runs once on first `precmd` after P10k instant prompt).
  - Checks `$HOME/forge-trader-backups/OFFSITE_BACKUP_FAILED` and `$HOME/.forge-trader/ALERT-backup-norgate-leak` (backup problems), plus date-driven Norgate licence-lapse purge alerts unless `$HOME/.forge-trader/NORGATE-PURGED` exists.
- **Homebrew:** Managed under `/opt/homebrew` (Apple Silicon). Note that `antigravity-cli` (`agy`) is installed via Homebrew Cask (`brew upgrade --cask antigravity-cli`).

## Session Wrap-Up Protocol
When I say "wrap up", "end session", or ask you to summarize our work:
1. Review the current session for any new architectural decisions, bug fixes, or lessons learned.
2. Append a concise, dated summary of those decisions and lessons to a `## Session Log` section at the bottom of this `GEMINI.md` file.
3. Keep entries brief (bullet points) so this file stays scannable and doesn't bloat your context window.
