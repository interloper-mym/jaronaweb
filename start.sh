#!/bin/sh
# Gets the newest server from GitHub, then starts it. Falls back to the last copy when offline.
URL=https://raw.githubusercontent.com/interloper-mym/jaronaweb/main/server.js
FILE="$HOME/.jaronaweb-server.js"
command -v node >/dev/null || { echo "Install Node.js from https://nodejs.org first."; exit 1; }
echo "Getting the latest version from GitHub..."
if curl -fsSL "$URL" -o "$FILE.new"; then mv "$FILE.new" "$FILE"; else echo "Couldn't reach GitHub."; fi
[ -f "$FILE" ] || exit 1
OPEN=1 exec node "$FILE"
