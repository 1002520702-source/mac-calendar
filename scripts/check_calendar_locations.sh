#!/bin/bash
# Check calendar locations (Local vs iCloud)
# Usage: ./check_calendar_locations.sh

echo "📅 Checking Calendar Locations"
echo "================================"
echo ""

# Method 1: Using icalBuddy
echo "Using icalBuddy:"
icalBuddy calendars 2>/dev/null | grep -E "^•|type:|UID:"

echo ""
echo "---"
echo ""

# Method 2: Check writable calendars via AppleScript
echo "Writable calendars accessible via AppleScript:"
osascript << 'EOF'
tell application "Calendar"
    set calList to {}
    repeat with c in every calendar
        try
            set calInfo to "• " & (name of c) & " (writable: " & (writable of c) & ")"
            set end of calList to calInfo
        end try
    end repeat
    return calList as string
end tell
EOF

echo ""
echo "---"
echo ""
echo "ℹ️  Note: AppleScript may not see all iCloud calendars."
echo "   Use Calendar.app to move calendars between Local and iCloud."
echo ""
echo "To enable full iCloud access:"
echo "   System Settings → Privacy & Security → Automation → Add Terminal/IDE"
