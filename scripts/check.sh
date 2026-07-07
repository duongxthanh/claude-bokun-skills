#!/usr/bin/env bash
# Repo gate: skill frontmatter validity + privacy blacklists. Run before every commit.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0

# 1) Every skill has frontmatter with name + description
for f in skills/*/SKILL.md; do
  [ -e "$f" ] || continue
  head -1 "$f" | grep -qx -- '---' || { echo "FAIL frontmatter: $f"; fail=1; }
  grep -q '^name: ' "$f"        || { echo "FAIL name: $f"; fail=1; }
  grep -q '^description: ' "$f" || { echo "FAIL description: $f"; fail=1; }
done

# 2) HARD blacklist — banned everywhere (PII / internal identifiers).
#    --exclude=check.sh: this file itself carries the patterns.
HARD='135623|tastevietnam|caithay|Export Bokun Report'
grep -riE "$HARD" --exclude-dir=.git --exclude-dir=.superpowers --exclude=check.sh . && { echo "FAIL hard-blacklist term above"; fail=1; }

# 3) Vendor-identifying terms — banned everywhere (repo is fully anonymized,
#    decision 2026-07-07: no real vendor info anywhere, examples included).
SOFT='waterfront|1180433|1171491|1249763|5643232|morning glory|stage theatre|hoi ?an|1799000|1,799,000|vietnamese love story|de bortoli|ticketmelon'
grep -riE "$SOFT" --exclude-dir=.git --exclude-dir=.superpowers --exclude=check.sh . && { echo "FAIL vendor-identifying term above"; fail=1; }

[ "$fail" -eq 0 ] && echo "check.sh: OK"
exit $fail
