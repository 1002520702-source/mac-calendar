#!/bin/bash
# Move a local calendar to iCloud via AppleScript (requires Automation permission)
# Note: This usually requires manual intervention in Calendar.app
# Usage: ./move_to_icloud.sh "Calendar Name"

CALENDAR_NAME="$1"

if [ -z "$CALENDAR_NAME" ]; then
    echo "Usage: $0 \"Calendar Name\""
    echo "Example: $0 \"📚 今日事项\""
    exit 1
fi

echo "Attempting to move '$CALENDAR_NAME' to iCloud..."
echo ""

# This is a best-effort attempt - usually requires manual intervention
osascript << EOF
tell application "Calendar"
    try
        set targetCal to calendar "$CALENDAR_NAME"
        set calName to name of targetCal
        
        -- Try to find iCloud account
        set iCloudAcc to null
        repeat with acc in accounts
            if name of acc contains "iCloud" then
                set iCloudAcc to acc
                exit repeat
            end if
        end repeat
        
        if iCloudAcc is not null then
            -- Note: AppleScript cannot directly move calendars between accounts
            -- We can only create new calendars or modify existing ones
            return "Note: '$CALENDAR_NAME' found. To move to iCloud:"
            return "1. Open Calendar.app"
            return "2. Right-click '$CALENDAR_NAME'"
            return "3. Select 'Move to' → iCloud"
        else
            return "iCloud account not found via AppleScript"
        end if
    on error errMsg
        return "Error: " & errMsg
    end try
end tell
EOF

echo ""
echo "⚠️  AppleScript cannot directly move calendars to iCloud."
echo ""
echo "Please manually move the calendar:"
echo "   1. Open Calendar.app"
echo "   2. Find '$CALENDAR_NAME' in the left sidebar"
echo "   3. Right-click → 'Move to' → Select your iCloud account"
echo ""
