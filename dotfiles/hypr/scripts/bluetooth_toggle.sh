#!/usr/bin/env bash
state=$(timeout 3 bluetoothctl show)

if [[ $state != *"Powered:"* ]]; then
    notify-send "Bluetooth" "No controller"
    exit 1
fi

if [[ $state == *"Powered: yes"* ]]; then
    pkill -x rofi
    timeout 5 bluetoothctl power off
else
    timeout 5 bluetoothctl power on
    pkill -x rofi
    exec rofi-bluetooth
fi
