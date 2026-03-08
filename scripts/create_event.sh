#!/bin/bash
# Create a calendar event
# Usage: ./create_event.sh "Calendar Name" "Event Title" "2026-03-08 09:00:00" "2026-03-08 10:00:00" "Location" "Description"

CALENDAR_NAME="${1:-📚 今日事项}"
EVENT_TITLE="$2"
START_TIME="$3"
END_TIME="$4"
LOCATION="${5:-}"
DESCRIPTION="${6:-}"

if [ -z "$EVENT_TITLE" ] || [ -z "$START_TIME" ] || [ -z "$END_TIME" ]; then
    echo "Usage: $0 \"Calendar Name\" \"Event Title\" \"Start Time\" \"End Time\" [\"Location\"] [\"Description\"]"
    echo "Example: $0 \"工作\" \"会议\" \"2026-03-08 09:00:00\" \"2026-03-08 10:00:00\" \"会议室A\" \"项目讨论\""
    exit 1
fi

osascript <<EOF
tell application "Calendar"
    set targetCal to calendar "$CALENDAR_NAME"
    make new event at targetCal with properties {\
        summary:"$EVENT_TITLE", \
        start date:date "$START_TIME", \
        end date:date "$END_TIME", \
        location:"$LOCATION", \
        description:"$DESCRIPTION"}
end tell
EOF

echo "✅ Created event: $EVENT_TITLE"
