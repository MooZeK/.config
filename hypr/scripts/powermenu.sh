# ~/bin/power-menu (zrób chmod +x)
#!/usr/bin/env bash

choices="Lock\nLogout\nSuspend\nReboot\nShutdown"

choice=$(echo -e "$choices" | walker --dmenu --prompt "Power" -H)

case "$choice" in
  Lock)       hyprlock ;;                    # lub loginctl lock-session / betterlockscreen
  Logout)     hyprctl dispatch exit 0 ;;     # lub loginctl terminate-user $USER
  Suspend)    systemctl suspend ;;
  Reboot)     systemctl reboot ;;
  Shutdown)   systemctl poweroff ;;
esac
