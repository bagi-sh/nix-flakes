#!/usr/bin/env bash
option_lock="󰌾 Lock"
option_logout="󰍃 Logout"
option_suspend="󰤄 Suspend"
option_reboot="󰑐 Reboot"
option_shutdown="󰐥 Shutdown"

options="$option_shutdown\n$option_suspend\n$option_reboot\n$option_logout\n$option_lock"

choice=$(echo -e "$options" | wofi --dmenu --hide-search --prompt "Power Menu" --location top_right --width 400 --height 50 --xoffset -10 --yoffset 5 )

case "$choice" in
    "$option_lock")
        notify-send "System" "Locking screen..." -i system-lock-screen
        hyprlock
        ;;
    "$option_logout")
        notify-send "System" "Logging out..." -i system-log-out
        niri msg action quit
        ;;
    "$option_suspend")
        notify-send "System" "Suspending system..." -i system-suspend
        hyprlock &
        sleep 1
        systemctl suspend
        ;;
    "$option_reboot")
        notify-send "System" "Rebooting..." -i system-reboot
        systemctl reboot
        ;;
    "$option_shutdown")
        notify-send "System" "Shutting down..." -i system-shutdown
        systemctl poweroff
        ;;
esac
