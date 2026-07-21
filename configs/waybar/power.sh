#!/bin/bash

# -hover-select and the -me flags fix the Wayland mouse-click bug
# 'listview { lines: 3; }' fixes the negative space
# 'element-icon { size: 0px; }' forces the text to show

chosen=$(printf " Sleep\n Reboot\n Power Off" | rofi -dmenu -i -hover-select -me-select-entry '' -me-accept-entry MousePrimary -theme-str 'mainbox { children: [listview]; } window { location: northeast; anchor: northeast; x-offset: -15px; y-offset: 50px; width: 160px; } listview { lines: 3; } element-icon { size: 0px; }')

if [[ $chosen == *"Sleep"* ]]; then
    systemctl suspend
elif [[ $chosen == *"Reboot"* ]]; then
    systemctl reboot
elif [[ $chosen == *"Power Off"* ]]; then
    systemctl poweroff
fi
