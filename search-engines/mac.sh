#!/usr/bin/env bash
# Spielt die Website-Suchen aus search-engines.txt in Brave oder Chrome ein (Browser vorher beenden).
#   mac.sh [brave|chrome]          -> einspielen (Standard: brave)
#   mac.sh [brave|chrome] export   -> eigene Suchen des Browsers im Config-Format ausgeben
set -euo pipefail

BROWSER=brave
[[ ${1:-} == brave || ${1:-} == chrome ]] && { BROWSER=$1; shift; }
[[ $# -eq 0 || ( $# -eq 1 && $1 == export ) ]] || { echo "Aufruf: mac.sh [brave|chrome] [export]"; exit 1; }
case $BROWSER in
  brave)  DIR="BraveSoftware/Brave-Browser"; APP="Brave Browser" ;;
  chrome) DIR="Google/Chrome";               APP="Google Chrome" ;;
esac
DB="$HOME/Library/Application Support/$DIR/Default/Web Data"
CONFIG="$(dirname "$0")/search-engines.txt"
head -c1 "$DB" >/dev/null 2>&1 || {
  echo "Kein Zugriff auf: $DB"
  echo "→ Systemeinstellungen › Datenschutz & Sicherheit › Festplattenvollzugriff für Terminal bzw. VS Code einschalten, App neu starten."
  exit 1
}

if [[ ${1:-} == export ]]; then
  sqlite3 -separator ' | ' "file:$DB?mode=ro&immutable=1" \
    "SELECT keyword, short_name, replace(url, '{searchTerms}', '%s') FROM keywords
     WHERE prepopulate_id = 0 AND url LIKE '%{searchTerms}%' ORDER BY keyword;"
  exit
fi

pgrep -xq "$APP" && { echo "$APP zuerst beenden (⌘Q)."; exit 1; }
cp "$DB" "$DB.bak"

now=$(( ($(date +%s) + 11644473600) * 1000000 ))  # Chromium-Zeit (µs seit 1601)
q() { local s="'"; printf "'%s'" "${1//$s/$s$s}"; }  # SQL-String
trim() { local s="$*"; s="${s#"${s%%[![:space:]]*}"}"; echo "${s%"${s##*[![:space:]]}"}"; }

sql="BEGIN;"
while IFS='|' read -r key name url; do
  key=$(trim "$key"); name=$(trim "$name"); url=$(trim "$url")
  [[ -z $key || $key == \#* ]] && continue
  url=${url//%s/\{searchTerms\}}
  sql+="DELETE FROM keywords WHERE keyword = $(q "$key");"
  sql+="INSERT INTO keywords (short_name, keyword, favicon_url, url, safe_for_autoreplace, input_encodings, date_created, last_modified, sync_guid)
        VALUES ($(q "$name"), $(q "$key"), '', $(q "$url"), 0, 'UTF-8', $now, $now, '$(uuidgen | tr A-Z a-z)');"
  echo "✓ $key → $name"
done < "$CONFIG"
sqlite3 "$DB" "$sql COMMIT;"
echo "Fertig ($APP). Backup: $DB.bak"
