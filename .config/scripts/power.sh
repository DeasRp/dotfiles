#!/bin/bash

options="Shutdown\nReboot\nLock\nSuspend now\nDo not suspend\nAllow suspend\nLogout"

chosen=$(
  echo -e "$options" | rofi -dmenu -i -p "Power" \
    -theme-str '
    window { 
        width: 300px;

  }
  '
)

case "$chosen" in
Shutdown)
  systemctl poweroff
  ;;
Reboot)
  systemctl reboot
  ;;
"Do not suspend")
  pkill swayidle
  notify-send "you just disable automatic suspend" || true
  ;;
"Allow suspend")
  pkill swayidle 2>/dev/null
  ~/.local/bin/sleep.sh
  ;;
Logout)
  hyprctl dispatch exit
  ;;
"Suspend now")
  systemctl suspend
  ;;
Lock)
  ~/.local/share/quickshell-lockscreen/lock.sh
  ;;
esac
