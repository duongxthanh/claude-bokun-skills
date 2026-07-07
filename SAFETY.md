# Safety rules for Bokun operations

Guardrails learned operating a real Bokun vendor in production. Every `bokun-*`
skill embeds the rules relevant to it; this file is the complete reference.

## 1. The one click that can destroy a calendar

**NEVER click "Remove this availability rule"** (Experience editor → Calendar).
Many vendors run their entire calendar on a **single recurring availability
rule** — deleting it permanently closes every date, including dates that
already have paying customers. And no, "Create an exception" there does NOT
close a date either (it only *adds* availability).

To stop sales on a date, the only safe tool is **Close out** in the Booking
Calendar — reversible, per-date, and it never cancels existing bookings.

## 2. Check existing bookings before closing a date

The departure card shows `x/<capacity>`. If `x > 0`, stop and tell the user:
close-out will not cancel those bookings, but the user must knowingly accept
closing a date that already has guests.

## 3. Cancellations and refunds are a ceremony

- List the full booking details (code, customer, date, pax, amount, sales
  channel) and ask explicitly: *cancel with refund, or without?*
- Wait for a **fresh, written confirmation** in chat. Never infer it from the
  original request. Refunds are irreversible.
- **OTA bookings** (Viator, GetYourGuide, ...): warn that cancelling inside
  Bokun may not sync back fully — the OTA side / channel policy should be
  checked first.

## 4. Never log in yourself

If the session has expired (redirect to a login page), stop and ask the user
to log in. Never type credentials, never automate the login form.

## 5. Read-only by default

Do not touch Pricing, Connectivity (OTA connections), or Marketplace
contracts unless the user explicitly asks. Reporting skills change nothing.

## 6. Bokun is a slow SPA

Wait 3–4 seconds after every navigation before reading the page. Routes that
don't exist render a **blank page** instead of a 404 — if you see one,
navigate to `/v2/dashboard` to re-anchor, then try again.

## 7. Case study: discounting one booking so it shows on the ticket

There are four places that look like a discount; three are traps:

- ❌ **Amount** field (Payment box) — that's the amount *collected*; entering
  less silently creates a deposit with the balance still due.
- ❌ **Promotional / gift card code** — accepts codes only, not numbers.
- ❌ **Custom line item** named "Discount" — lowers the internal total but
  never appears on the customer's ticket.
- ✅ **Discount %** column on the product line at Create booking → Step 3
  (Payment & confirmation) — recalculates the total AND prints on the ticket
  (original price struck through + "With discount"). Note: the % applies to
  the original unit price; if the date already carries a discount you can
  only enter a value ≥ the existing one (smaller values revert with an error).
