---
name: bokun-availability
description: Check availability/capacity per date on your Bokun calendar and adjust a single date's capacity. Use when the user asks which dates have space, which dates are closed, or wants to raise/lower capacity for one specific date.
argument-hint: "[month or date range, e.g. July / next week] [new capacity if adjusting]"
---

# Bokun availability & capacity

Request: **$ARGUMENTS**

Read `bokun.config.md` first (extranet, capacity); missing → tell the user to
run `/bokun-setup` and stop. Read the plugin's `SAFETY.md`. Multiple
experiences in config and none specified → ask.

## Check availability

1. Set up the tab (`tabs_context_mcp`; reuse or create; login page → stop,
   ask the user).
2. Navigate the Booking Calendar:
   `<extranet>/v2/bookings/calendar?date=<YYYY-MM-DD>&mode=week&capacityFilter=INCLUDE_NO_BOOKINGS`
   — or switch to Month view via the "Week ▾" toggle (top right) for a whole
   month.
3. Read each date: `x/<capacity>` (booked/total) plus the CLOSED badge on
   closed dates.
4. Return a table: date | booked | remaining | status.

## Adjust one date's capacity (only when explicitly requested)

1. Click that date's departure → modal opens.
2. In "Edit availability": the numeric field (default = the rule capacity)
   with −/+ buttons → set the new max participants for that date only.
3. Confirm the change saved (screenshot) and report back.
4. ⚠️ Never set capacity below the number of already-booked guests. If the
   user asks for that, warn first.

## Never

- Change the calendar-wide default capacity (Experience editor → Capacity)
  unless the user explicitly asks — it affects every date.
- Touch "Remove this availability rule" (SAFETY.md rule 1).
