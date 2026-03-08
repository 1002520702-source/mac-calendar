#!/bin/bash
# List available calendars
# Usage: ./list_calendars.sh

echo "📅 Available Calendars:"
icalBuddy calendars 2>/dev/null | grep "^•" | sed 's/^• /  - /'
