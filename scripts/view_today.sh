#!/bin/bash
# View today's events
# Usage: ./view_today.sh ["Calendar Name"]

CALENDAR_NAME="$1"

if [ -n "$CALENDAR_NAME" ]; then
    icalBuddy -ic "$CALENDAR_NAME" eventsToday 2>/dev/null
else
    icalBuddy eventsToday 2>/dev/null
fi
