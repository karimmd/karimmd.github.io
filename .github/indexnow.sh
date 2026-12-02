#!/usr/bin/env bash
# Submit every URL in sitemap.xml to IndexNow (Bing and the other IndexNow engines).
#
# Run from the repository root, after a push has deployed the site:
#   bash .github/indexnow.sh --dry-run   # print the request body, send nothing
#   bash .github/indexnow.sh             # check the live key file, then submit
#
# The key file <KEY>.txt sits in the site root and must be live at
# https://karimmd.github.io/<KEY>.txt before a submission is accepted.
# The .github folder is not part of the published site.

set -euo pipefail

HOST="karimmd.github.io"
KEY="20f85e8f64f366bc56871f5ae18983a8"
KEY_LOCATION="https://${HOST}/${KEY}.txt"
ENDPOINT="https://api.indexnow.org/indexnow"
SITEMAP="sitemap.xml"

cd "$(dirname "$0")/.."

if [[ ! -f "$SITEMAP" ]]; then
  echo "error: $SITEMAP not found in $(pwd)" >&2
  exit 1
fi
if [[ "$(cat "${KEY}.txt" 2>/dev/null)" != "$KEY" ]]; then
  echo "error: local key file ${KEY}.txt is missing or does not contain the key" >&2
  exit 1
fi

# Build the JSON body from the <loc> entries of the sitemap.
BODY="$(python3 -I - "$SITEMAP" "$HOST" "$KEY" "$KEY_LOCATION" <<'PY'
import json, sys, xml.etree.ElementTree as ET
sitemap, host, key, key_location = sys.argv[1:5]
ns = {"s": "http://www.sitemaps.org/schemas/sitemap/0.9"}
urls = [loc.text.strip() for loc in ET.parse(sitemap).getroot().findall("s:url/s:loc", ns)]
urls = [u for u in urls if u.startswith("https://" + host + "/")]
if not urls:
    sys.exit("error: no URLs for " + host + " in " + sitemap)
print(json.dumps({"host": host, "key": key, "keyLocation": key_location, "urlList": urls}, indent=2))
PY
)"

if [[ "${1:-}" == "--dry-run" ]]; then
  echo "POST $ENDPOINT"
  echo "$BODY"
  exit 0
fi

# Refuse to submit until the deployed key file matches.
LIVE_KEY="$(curl -fsS --max-time 20 "$KEY_LOCATION" || true)"
if [[ "$LIVE_KEY" != "$KEY" ]]; then
  echo "error: $KEY_LOCATION does not serve the key; push and wait for the deploy to finish first" >&2
  exit 1
fi

STATUS="$(curl -sS --max-time 30 -o /tmp/indexnow-response.txt -w '%{http_code}' \
  -X POST "$ENDPOINT" \
  -H 'Content-Type: application/json; charset=utf-8' \
  --data-binary "$BODY")"

echo "IndexNow HTTP status: $STATUS"
cat /tmp/indexnow-response.txt 2>/dev/null || true
echo
case "$STATUS" in
  200|202) echo "Submitted. 200 = accepted, 202 = accepted, key validation pending." ;;
  *) echo "Not accepted. 400 bad request, 403 key not valid, 422 URLs do not match host, 429 too many requests." >&2; exit 1 ;;
esac
