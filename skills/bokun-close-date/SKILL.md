---
name: bokun-close-date
description: Stop accepting bookings (close out) one or more dates on your Bokun calendar. Use when the user wants to stop sales, close a date, lock the calendar, or block specific dates. Reversible; never cancels existing bookings.
argument-hint: "<dates, e.g. 15/6 or 2026-06-15; multiple dates or ranges like 15-17/6>"
---

# Close out dates on Bokun

Dates to close: **$ARGUMENTS**

Read `bokun.config.md` in the working directory first (extranet URL,
experiences, capacity). If it does not exist, tell the user to run
`/bokun-setup` and stop. Also read the plugin's `SAFETY.md`.

If the config lists more than one experience and the user didn't specify
which, ask before proceeding.

## Steps

1. **Parse dates** from arguments into a `YYYY-MM-DD` list (assume the
   current year when omitted). No arguments → ask the user.
2. **Set up the tab**: `tabs_context_mcp` → reuse an existing extranet tab if
   present, else create one. If you land on a login page: stop and ask the
   user to log in — never enter credentials.
3. For **each date**:
   a. Navigate
      `<extranet>/v2/bookings/calendar?date=<YYYY-MM-DD>&mode=week&capacityFilter=INCLUDE_NO_BOOKINGS`
      → wait 4s → screenshot.
   b. Find the departure in that date's column (verify the column header:
      weekday + day number). It shows the experience name and `x/<capacity>`.
   c. If the departure already has a CLOSED badge → report "already closed",
      skip.
   d. **If `x > 0`** (existing bookings): STOP and ask — "date D already has
      x booked guests. Close-out won't cancel them, but do you confirm
      closing this date?" Continue only on explicit yes.
   e. Click the departure → modal opens → click **Close out** (top right of
      the Edit availability area).
   f. Dialog "Are you sure you want to close the departure?" → leave the
      reason blank (unless the user gave one) → **Confirm**.
   g. Verify: toast "Successfully closed out departure" + **Closed** badge in
      the modal. Screenshot as evidence.
   h. Close the modal (X) before moving to the next date.
4. **Report** as a table: date | result | existing bookings. Remind the user
   that `/bokun-open-date` reverses this.

## Never

- Touch Experience editor → Calendar → "Remove this availability rule" — it
  permanently closes the entire calendar (SAFETY.md rule 1).
- Log in yourself if the session expired — ask the user.
