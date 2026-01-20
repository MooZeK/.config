# ~/.config/waybar/scripts/days-since-update.sh
#!/usr/bin/env bash

LOG="/var/log/pacman.log"

# Find the most recent [ALPM] upgraded / [ALPM] removed line (covers upgrades + -Syuu reinstalls)
last_upgrade=$(grep -E '\[ALPM\] (upgraded|removed)' "$LOG" | tail -1 | cut -d' ' -f1)

if [[ -z "$last_upgrade" ]]; then
    text="Never"
    class="old"
else
    # Convert pacman log date "[YYYY-MM-DD HH:MM]" → seconds since epoch
    last_ts=$(date -d "${last_upgrade//[\[\]]/}" +%s 2>/dev/null)
    now=$(date +%s)
    days=$(( (now - last_ts) / 86400 ))

    text="${days}d"

    if (( days >= 14 )); then
        class="stale"
    elif (( days >= 7 )); then
        class="warning"
    else
        class="fresh"
    fi
fi

# Waybar JSON output
jq -n --unbuffered --compact-output\
    --arg text "$text" \
    --arg tooltip "Last upgrade: ${last_upgrade:-unknown}"\
    --arg class "$class"\
    '{"text": $text, "tooltip": $tooltip, "class": $class}'
