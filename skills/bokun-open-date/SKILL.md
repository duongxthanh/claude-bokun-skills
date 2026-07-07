---
name: bokun-open-date
description: Re-open dates that were closed out on your Bokun calendar. Use when the user wants to resume sales, unlock the calendar, or accept bookings again for previously closed dates.
argument-hint: "<dates, e.g. 15/6 or 2026-06-15; multiple dates allowed>"
---

# Re-open closed-out dates on Bokun

Dates to open: **$ARGUMENTS**

Read `bokun.config.md` in the working directory first; missing → tell the
user to run `/bokun-setup` and stop. Also read the plugin's `SAFETY.md`.
If the config lists several experiences and the user didn't specify, ask.

## Steps

1. **Parse dates** from arguments into `YYYY-MM-DD`. None given → ask.
2. **Set up the tab** (`tabs_context_mcp`; reuse or create an extranet tab;
   login page → stop and ask the user).
3. For **each date**:
   a. Navigate
      `<extranet>/v2/bookings/calendar?date=<YYYY-MM-DD>&mode=week&capacityFilter=INCLUDE_NO_BOOKINGS`
      → wait 4s → screenshot.
   b. Find the departure in that date's column — it must carry the **CLOSED**
      badge. No badge → report "already open", skip.
   c. Click the departure → the modal notes "This departure has been closed
      out".
   d. Click **Open departure** (top right — where Close out used to be).
   e. A dialog asks "Are you sure you want to reopen the departure?" with an
      optional reason — leave the reason blank (unless the user gave one) and
      click **Confirm**.
   f. Verify: toast "Successfully reopened departure" + the Closed badge is
      gone / departure renders normally again. Screenshot.
   g. Close the modal before the next date.
4. **Report** as a table: date | new status.

## Never

- Log in yourself if the session expired — ask the user.
