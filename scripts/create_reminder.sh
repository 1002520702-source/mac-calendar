#!/bin/bash
# Create a reminder
# Usage: ./create_reminder.sh "Reminder Title" "Due Time" "Notes"

REMINDER_TITLE="$1"
DUE_TIME="${2:-$(date '+%Y-%m-%d %H:%M:%S')}"
NOTES="${3:-}"

if [ -z "$REMINDER_TITLE" ]; then
    echo "Usage: $0 \"Reminder Title\" [\"Due Time\"] [\"Notes\"]"
    echo "Example: $0 \"开会\" \"2026-03-08 09:00:00\" \"准备PPT\""
    exit 1
fi

osascript <<EOF
tell application "Reminders"
    make new reminder with properties {\
        name:"$REMINDER_TITLE", \
        body:"$NOTES", \
        due date:date "$DUE_TIME"}
end tell
EOF

echo "✅ Created reminder: $REMINDER_TITLE"
