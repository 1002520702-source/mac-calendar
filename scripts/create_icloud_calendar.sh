#!/bin/bash
# Attempt to create an iCloud calendar
# Note: macOS restricts direct iCloud calendar creation via AppleScript
# This script will create a local calendar and provide manual migration steps
# Usage: ./create_icloud_calendar.sh "Calendar Name"

CALENDAR_NAME="${1:-OpenClaw}"

echo "📅 Creating calendar: $CALENDAR_NAME"
echo "================================"
echo ""

# Check if calendar already exists
echo "Checking if calendar already exists..."
EXISTING=$(icalBuddy calendars 2>/dev/null | grep "• $CALENDAR_NAME$")

if [ -n "$EXISTING" ]; then
    echo "⚠️  Calendar '$CALENDAR_NAME' already exists!"
    echo ""
    # Show its location
    icalBuddy calendars 2>/dev/null | grep -A2 "• $CALENDAR_NAME$"
    exit 0
fi

# Create calendar (will be local by default)
echo "Creating calendar..."
RESULT=$(osascript << EOF
tell application "Calendar"
    try
        make new calendar with properties {name:"$CALENDAR_NAME"}
        return "SUCCESS"
    on error errMsg
        return "ERROR: " & errMsg
    end try
end tell
EOF
)

if [[ "$RESULT" == *"SUCCESS"* ]]; then
    echo "✅ Calendar '$CALENDAR_NAME' created!"
    echo ""
    
    # Check location
    LOCATION=$(icalBuddy calendars 2>/dev/null | grep -A2 "• $CALENDAR_NAME$")
    echo "📍 Location:"
    echo "$LOCATION"
    echo ""
    
    # Determine if it's local or iCloud
    if [[ "$LOCATION" == *"Local"* ]]; then
        echo "⚠️  Calendar created LOCALLY (type: Local)"
        echo ""
        echo "🌥️  To move it to iCloud for sync across devices:"
        echo ""
        echo "   1. Open Calendar.app"
        echo "   2. Find '$CALENDAR_NAME' in the left sidebar"
        echo "   3. Right-click → 'Move to' → Your iCloud account"
        echo "   4. Click 'Move' to confirm"
        echo ""
        echo "📱 After moving:"
        echo "   • Will sync to iPhone, iPad, Mac"
        echo "   • Accessible from anywhere"
        echo "   • Changes appear on all devices"
        echo ""
        echo "💡 Or create directly in iCloud:"
        echo "   Calendar.app → File → New Calendar → Select iCloud"
    elif [[ "$LOCATION" == *"CalDAV"* ]]; then
        echo "🎉 Calendar is in iCloud (type: CalDAV)!"
        echo "   It will sync to all your Apple devices."
    else
        echo "ℹ️  Location type unknown. Check in Calendar.app."
    fi
else
    echo "❌ Failed to create calendar: $RESULT"
    echo ""
    echo "Try creating manually in Calendar.app:"
    echo "   File → New Calendar → Select iCloud → Name: $CALENDAR_NAME"
fi

echo ""
