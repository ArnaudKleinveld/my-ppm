#!/usr/bin/env zsh
# forge-trader backup alert (#1670): warns in every new terminal while a backup problem exists —
# offsite S3 upload failed/overdue, or the Norgate backup guard tripped (nightly backups stopped).
_ft_backup_alert() {
  local f
  for f in "$HOME/forge-trader-backups/OFFSITE_BACKUP_FAILED" "$HOME/.forge-trader/ALERT-backup-norgate-leak"; do
    [[ -e "$f" ]] && print -P "%F{red}%B⚠ forge-trader BACKUP PROBLEM:%b%f $(head -n 2 "$f" | tr '\n' ' ')%F{244}($f)%f"
  done
}
_ft_backup_alert
