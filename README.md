# claude-bokun-skills

[](https://github.com/duongxthanh/claude-bokun-skills/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)

Battle-tested [Claude Code](https://claude.com/claude-code) skills for
operating **[Bokun](https://www.bokun.io)** (the tour & activity booking
platform behind thousands of operators) — **through the browser, no API key
required**.

Close and re-open dates, check availability, pull sales reports, look up
bookings, and audit your OTA listings against Bokun — by asking Claude in
plain language, with guardrails learned from running a real vendor in
production.

<p align="center">
  <img src="./docs/demo.gif" alt="Claude closing out a date on the Bokun booking calendar" width="640">
  <br>
  <em>Claude closing out a date on the Booking Calendar — checking existing
  bookings first, as the safety rules demand.</em>
</p>

## Why browser skills, not an API wrapper?

- **Bokun's REST API is gated by plan tier** and needs signed keys. Your
  logged-in extranet session isn't — these skills work on any Bokun plan.
- **The dangerous knowledge lives in the UI.** Knowing that *"Remove this
  availability rule" permanently kills your whole calendar* while *Close out
  is the safe, reversible tool* is worth more than another CRUD wrapper.
  That experience is encoded in [`SAFETY.md`](./SAFETY.md) and inside every
  skill.
- An agent that *reads the screen* keeps working through minor UI changes.

## Install

**As a Claude Code plugin** — this repo is a self-hosted marketplace:

```
/plugin marketplace add duongxthanh/claude-bokun-skills
/plugin install bokun-skills@claude-bokun-skills
```

**Or copy the skills directly** — drop `skills/*` into `~/.claude/skills/`,
and keep `SAFETY.md` next to them (the skills reference it).

**Requirements:** Claude Code + the [Claude in Chrome](https://claude.com/chrome)
browser extension + a logged-in Bokun extranet session (`https://<you>.bokun.io`).

## Setup (one time)

> "Set up my Bokun skills"

`/bokun-setup` discovers your vendor through the browser — extranet
subdomain, experiences and their IDs, departure type, capacity, currency —
confirms everything with you, and writes `bokun.config.md`. Every other
skill reads that file. Keep it out of public repos.

<p align="center">
  <img src="./docs/screenshot-calendar.png" alt="Bokun Booking Calendar as the skills read it — per-date departures with booked/capacity counts" width="640">
  <br>
  <em>The Booking Calendar as the skills read it: one departure per date,
  <code>booked/capacity</code> at a glance.</em>
</p>

## Skills

| Skill | What it does |
|---|---|
| `/bokun-setup` | One-time vendor discovery → writes `bokun.config.md` |
| `/bokun-close-date <dates>` | Stop sales on specific dates (reversible close-out; warns if guests already booked) |
| `/bokun-open-date <dates>` | Re-open closed-out dates |
| `/bokun-availability [range]` | Per-date availability `booked/capacity`; adjust one date's capacity |
| `/bokun-report [period]` | Bookings / passengers / revenue + upcoming departures |
| `/bokun-booking <code or name>` | Booking lookup, passenger list; assisted cancel/refund with mandatory confirmation |
| `/bokun-cross-check [channels]` | Audit price/description/schedule across Bokun ↔ website ↔ OTAs → printable HTML report ([example](./examples/cross-check-report.html)) |

## Safety philosophy

These skills were extracted from operating a real tour & activity vendor in
Vietnam — including the near-misses. The full guardrail set is in
[`SAFETY.md`](./SAFETY.md). Highlights:

- **Never** touch "Remove this availability rule" — one recurring rule often
  IS the whole calendar.
- Closing a date **checks for existing guests first** and asks you.
- Cancel/refund requires a **fresh written confirmation**, never inferred.
- The agent **never logs in** — if the session died, it stops and asks you.
- Report skills are strictly **read-only**.

## Examples

- [`examples/cross-check-report.html`](./examples/cross-check-report.html) —
  a sample OTA audit produced by `/bokun-cross-check` — real structure and
  findings pattern, fictionalized vendor data.
- [`examples/staff-guide-close-out.html`](./examples/staff-guide-close-out.html) —
  a printable staff handout the skills' knowledge also supports writing.

## Limitations

- Verified on **date-only** (no departure time) experiences; timed
  departures should work but are untested — feedback very welcome.
- Bokun ships UI changes; skills describe intent + screen anchors rather
  than brittle selectors, but if something drifts, please open an issue.

## Need more than this?

**Want a Bokun MCP server, headless scheduled automation, multi-vendor
operations, or a custom agent for your tour/hospitality business?**
That's what I do — get in touch: **[Thanh Duong](https://github.com/duongxthanh)**
· or open an issue here.

---

Built by **[Thanh Duong](https://github.com/duongxthanh)** — agentic AI for hospitality & tours. MIT licensed.
