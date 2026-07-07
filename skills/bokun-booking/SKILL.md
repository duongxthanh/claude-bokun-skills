---
name: bokun-booking
description: Look up a booking on Bokun by booking code or customer name — details, passenger list, and assisted cancel/refund (always confirmed first). Use when the user asks about a specific booking or customer, or wants to cancel one.
argument-hint: "<booking code or customer name> [date if known]"
---

# Look up / manage a Bokun booking

Looking up: **$ARGUMENTS**

Read `bokun.config.md` first (extranet); missing → tell the user to run
`/bokun-setup` and stop. Read the plugin's `SAFETY.md` — the cancel/refund
rules below come from it.

## Lookup

1. Set up the tab (`tabs_context_mcp`; reuse or create; login page → stop,
   ask the user).
2. Ways to find it (try in order):
   - **Global search**: `<extranet>/v2/dashboard`, click the Search box
     (Ctrl+K) → type the booking code / customer name → pick the result.
   - **Sales feed**: `<extranet>/v2/bookings/sales-feed` — scan if recent.
   - **By date**: if the departure date is known → Booking Calendar → click
     the departure → "Bookings" section in the modal + "Passenger list".
3. Read the details: code, customer, date, pax, sales channel (which OTA /
   widget / manual), value, payment status. Use `get_page_text` on the
   detail page.
4. Return a compact summary.

## Cancel / refund — MANDATORY procedure

1. Open the booking detail page, screenshot it.
2. **List everything for the user**: code, customer, date, pax, amount,
   sales channel — and ask explicitly: *cancel WITH refund or WITHOUT?*
3. **Wait for a fresh written confirmation** in chat. Never infer it from
   the original request.
4. Only then cancel on the UI, picking exactly the refund option the user
   confirmed.
5. ⚠️ OTA bookings (Viator, GetYourGuide, ...): warn the user to cancel from
   the OTA side / check that channel's policy first — cancelling in Bokun
   may not sync back fully.
6. Screenshot the final status and report.

## Never

- Cancel/refund without a fresh per-action confirmation in chat.
- Touch payment details / card charges.
- Log in yourself if the session expired — ask the user.
