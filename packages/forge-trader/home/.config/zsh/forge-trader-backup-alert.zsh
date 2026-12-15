# forge-trader alerts (#1670): warns in every new terminal while a problem or deadline is live.
# - backup problem: offsite S3 upload failed/overdue, or the Norgate backup guard tripped.
#   Marker files are written by check_offsite_backup_health.sh / forge_dev_backup.sh.
# - Norgate licence-lapse purge (EULA cl.21): date-driven, needs no agent session. Silenced for
#   good once ~/.forge-trader/NORGATE-PURGED exists (create it after a verified --apply).
# Runs once at the first prompt (after p10k instant prompt).
_ft_backup_alert() {
  local f today msg=""
  for f in "$HOME/forge-trader-backups/OFFSITE_BACKUP_FAILED" "$HOME/.forge-trader/ALERT-backup-norgate-leak"; do
    [[ -e "$f" ]] && print -P "%F{red}%B⚠ forge-trader BACKUP PROBLEM:%b%f $(head -n 2 "$f" | tr '\n' ' ')%F{244}($f)%f"
  done
  if [[ ! -e "$HOME/.forge-trader/NORGATE-PURGED" ]]; then
    today=$(date +%Y-%m-%d)
    if [[ "$today" > "2027-06-02" ]]; then
      msg="LICENCE LAPSED 2027-06-03 and the purge is not marked done. Run the real purge NOW (runbook on #1670)."
    elif [[ "$today" > "2027-05-23" ]]; then
      msg="LAST CALL: real purge --apply due by 2027-05-31 (licence lapses 2027-06-03). Confirm with PM, then follow the runbook on #1670."
    elif [[ "$today" > "2027-05-14" ]]; then
      msg="Purge prep: run the purge_norgate.py dry-run and eye-check host/port (runbook on #1670). Real --apply by 2027-05-31."
    fi
    [[ -n "$msg" ]] && print -P "%F{red}%B⚠ forge-trader NORGATE PURGE:%b%f $msg"
  fi
  add-zsh-hook -d precmd _ft_backup_alert
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd _ft_backup_alert
