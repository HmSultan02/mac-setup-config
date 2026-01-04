#!/bin/bash
# Battery Watchdog for 85% limit

LIMIT=85

while true; do
    # Get current percentage
    BATT_LEVEL=$(pmset -g batt | grep -oE '[0-9]+%' | cut -d% -f1)

    # Check if charging and over limit
    IS_CHARGING=$(pmset -g batt | grep "AC Power")

    if [ "$BATT_LEVEL" -gt "$LIMIT" ] && [ -n "$IS_CHARGING" ]; then
        osascript -e "display notification \"Battery is at ${BATT_LEVEL}%! Unplug or check battery tool.\" with title \"⚠️ Battery Limit Exceeded\" sound name \"Glass\""
    fi

    # Wait 60 seconds before checking again
    sleep 60
done
