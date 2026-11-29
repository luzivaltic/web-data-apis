#!/usr/bin/env bash
# Proves the action's request path works: calls a real card host through
# RapidAPI with a placeholder key and expects RapidAPI's own answer. A
# subscribed key returns rows instead; nothing here needs a secret.
set -euo pipefail
API=reddit-post-scraper/v1/reddit-posts
PARAMS='{"subreddits":["news"],"maxPostsPerRoot":10}'
KEY=00000000000000000000000000000000
out="$(mktemp)"
trap 'rm -f "$out"' EXIT
status="$(curl -sS -o "$out" -w '%{http_code}' -X POST "https://${API%%/*}.p.rapidapi.com/${API#*/}" \
  -H 'content-type: application/json' \
  -H "x-rapidapi-key: ${KEY}" \
  -H "x-rapidapi-host: ${API%%/*}.p.rapidapi.com" \
  --data "$PARAMS")"
echo "HTTP $status"
cat "$out"; echo
[ "$status" = "403" ]
grep -q '"message"' "$out"
echo "selftest ok: the card host answered RapidAPI's not-subscribed message"
