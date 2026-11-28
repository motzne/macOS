# Spielt die Website-Suchen aus search-engines.txt in Brave oder Chrome ein (Browser vorher beenden).
#   py windows.py [brave|chrome]          -> einspielen (Standard: brave)
#   py windows.py [brave|chrome] export   -> eigene Suchen des Browsers im Config-Format ausgeben
# Braucht nur Python (ohne Admin z.B. aus dem Microsoft Store), keine Zusatzpakete.
import os, shutil, sqlite3, subprocess, sys, time, uuid
from pathlib import Path

BROWSERS = {"brave": ("BraveSoftware/Brave-Browser", "brave.exe"), "chrome": ("Google/Chrome", "chrome.exe")}
args = sys.argv[1:]
browser = args.pop(0) if args and args[0] in BROWSERS else "brave"
if args not in ([], ["export"]):
    sys.exit("Aufruf: py windows.py [brave|chrome] [export]")
folder, exe = BROWSERS[browser]
DB = Path(os.environ["LOCALAPPDATA"]) / folder / "User Data/Default/Web Data"
CONFIG = Path(__file__).with_name("search-engines.txt")

if args == ["export"]:
    db = sqlite3.connect(f"file:{DB.as_posix()}?mode=ro&immutable=1", uri=True)
    for row in db.execute("SELECT keyword, short_name, replace(url, '{searchTerms}', '%s') FROM keywords "
                          "WHERE prepopulate_id = 0 AND url LIKE '%{searchTerms}%' ORDER BY keyword"):
        print(" | ".join(row))
    sys.exit()

if exe in subprocess.run(["tasklist", "/FI", f"IMAGENAME eq {exe}"], capture_output=True, text=True).stdout:
    sys.exit(f"{browser} zuerst beenden (auch im Tray).")
shutil.copy(DB, f"{DB}.bak")

now = (int(time.time()) + 11644473600) * 1000000  # Chromium-Zeit (µs seit 1601)
with sqlite3.connect(DB) as db:
    for line in CONFIG.read_text(encoding="utf-8").splitlines():
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        key, name, url = (part.strip() for part in line.split("|", 2))
        db.execute("DELETE FROM keywords WHERE keyword = ?", (key,))
        db.execute("INSERT INTO keywords (short_name, keyword, favicon_url, url, safe_for_autoreplace, "
                   "input_encodings, date_created, last_modified, sync_guid) VALUES (?, ?, '', ?, 0, 'UTF-8', ?, ?, ?)",
                   (name, key, url.replace("%s", "{searchTerms}"), now, now, str(uuid.uuid4())))
        print(f"OK {key} -> {name}")
print(f"Fertig ({browser}). Backup: {DB}.bak")
