#!/bin/sh
# Serves potato-chat on localhost only (Ollama rejects file:// pages, which have origin "null").
URL=http://127.0.0.1:8765
cd "$(dirname "$0")" || exit 1
if curl -s -o /dev/null "$URL"; then echo "Already running at $URL"; open "$URL"; exit 0; fi
(sleep 1; open "$URL") & exec python3 -m http.server 8765 --bind 127.0.0.1
