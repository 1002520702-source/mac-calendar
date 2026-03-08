---
name: mac-calendar
description: Manage macOS Calendar and Reminders via AppleScript and icalBuddy. Create, view, and manage calendar events, reminders, and calendars on macOS. Supports both local and iCloud calendars with helper scripts for iCloud calendar management.
---

# macOS Calendar Manager

Manage Apple Calendar and Reminders on macOS using icalBuddy and AppleScript.

## Prerequisites

- macOS system
- `ical-buddy` installed: `brew install ical-buddy`
- Calendar and Reminders permissions granted to terminal/IDE

## Quick Start

### View Today's Events

```bash
# All events today
icalBuddy eventsToday

# Specific calendar
icalBuddy -ic "Calendar Name" eventsToday

# Compact format with time and title
icalBuddy -sc -n -iep "title,datetime,location" -po "datetime,title,location" eventsToday
```

### Create Calendar Event

```bash
# Basic usage
./scripts/create_event.sh "Calendar Name" "Event Title" "2026-03-08 09:00:00" "2026-03-08 10:00:00" "Location" "Description"

# Or using AppleScript directly
osascript -e 'tell application "Calendar" to make new event at calendar "Calendar Name" with properties {summary:"Event Title", start date:date "2026-03-08 09:00:00", end date:date "2026-03-08 10:00:00", location:"Location", description:"Details"}'
```

### Create Reminder

```bash
./scripts/create_reminder.sh "Reminder Title" "2026-03-08 09:00:00" "Notes"

# Or using AppleScript directly
osascript -e 'tell application "Reminders" to make new reminder with properties {name:"Reminder Title", body:"Details", due date:date "2026-03-08 09:00:00"}'
```

### List Calendars

```bash
./scripts/list_calendars.sh

# Or check calendar locations (Local vs iCloud)
./scripts/check_calendar_locations.sh
```

---

## 🌥️ iCloud Calendar Support

### Understanding Calendar Types

| Type | Location | Sync | AppleScript Access |
|------|----------|------|-------------------|
| **Local** | Mac only | ❌ No | ✅ Full access |
| **iCloud (CalDAV)** | iCloud ☁️ | ✅ Yes (all devices) | ⚠️ Limited* |
| **Google/Exchange** | Third-party | ✅ Yes | ⚠️ Limited* |

*AppleScript can only access calendars in the default account or with specific Automation permissions.

### Creating iCloud Calendars

**⚠️ Important:** AppleScript has limitations when creating calendars in iCloud accounts.

#### Option 1: Try Automated Creation (may fail)
```bash
./scripts/create_icloud_calendar.sh "OpenClaw"
```

#### Option 2: Manual Creation (Recommended)
If the automated script fails, create the calendar manually:

1. **Open Calendar.app**
2. **File → New Calendar**
3. **Select your iCloud account** from the dropdown
4. **Name it** "OpenClaw"
5. **Done**

#### Option 3: Move Existing Calendar to iCloud
If you already have a local calendar:

```bash
# Check current location
./scripts/check_calendar_locations.sh

# Move to iCloud (requires manual steps)
./scripts/move_to_icloud.sh "Calendar Name"
```

**Manual move steps:**
1. Open Calendar.app
2. Right-click the calendar in the sidebar
3. Select "Move to" → Your iCloud account

### Required Permissions for iCloud Access

To enable AppleScript access to iCloud calendars:

```
System Settings → Privacy & Security → Automation
→ Enable Terminal (or your IDE) for Calendar
```

Or:
```
System Settings → Apple ID → iCloud → Calendars
→ Ensure "Calendars" is enabled
```

---

## 📁 Scripts Reference

| Script | Purpose |
|--------|---------|
| `create_event.sh` | Create a calendar event |
| `create_reminder.sh` | Create a reminder |
| `view_today.sh` | View today's events |
| `list_calendars.sh` | List available calendars |
| `check_calendar_locations.sh` | Check if calendars are Local/iCloud |
| `create_icloud_calendar.sh` | Attempt to create iCloud calendar |
| `move_to_icloud.sh` | Guide for moving calendar to iCloud |

---

## 📝 Best Practices

### For iCloud Calendars

1. **Create once, use everywhere** - iCloud calendars sync to all your devices
2. **Name consistently** - Use clear names like "OpenClaw" or "AI-Schedule"
3. **Check location first** - Use `check_calendar_locations.sh` to verify where calendars are stored
4. **Manual fallback** - If AppleScript fails, Calendar.app always works

### Event Creation Tips

- **Time format:** Use "YYYY-MM-DD HH:MM:SS" in AppleScript
- **Special characters:** Escape quotes and newlines in JSON
- **Location:** Include for physical events
- **Description:** Add details, links, phone numbers

### Troubleshooting

| Issue | Solution |
|-------|----------|
| Calendar not found | Check exact name with `list_calendars.sh` |
| Can't create iCloud calendar | Use Calendar.app manually |
| Events not syncing | Check iCloud Settings → Calendars |
| AppleScript permission denied | Grant Automation permission in System Settings |
| icalBuddy not found | Install: `brew install ical-buddy` |

---

## 🔗 Related Files

- **Secrets:** `~/.config/openclaw/secrets/` (if using API-based calendar sync)
- **Memory:** `memory/YYYY-MM-DD.md` (daily logs)
- **Security:** Follow `SECURITY.md` guidelines for credential handling

---

**Note:** This skill works best for local calendar management. For iCloud-specific features, some manual steps in Calendar.app may be required due to macOS security restrictions.
