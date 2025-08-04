#!/bin/bash

# Simple battery percentage display

capacity_path="/sys/class/power_supply/BAT1/capacity"
status_path="/sys/class/power_supply/BAT1/status"

if [[ -f "$capacity_path" ]]; then
    capacity=$(cat "$capacity_path")
    status=$(cat "$status_path")
    icon="🔋"

    if [[ "$status" == "Charging" ]]; then
        icon="⚡"
    fi

    echo "$icon $capacity%"
else
    echo "No Battery"
fi
