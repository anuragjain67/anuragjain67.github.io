#!/usr/bin/env bash
# Run on YOUR computer (cloud sessions are blocked by YouTube's bot check).
# Usage: tools/fetch_transcript.sh <youtube-url> [more urls...]
# Saves title, link and captions to _learnings/inbox/<id>.txt, then commits and pushes.
# Needs: pip install yt-dlp
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p _learnings/inbox
for url in "$@"; do
  id=$(yt-dlp --get-id "$url")
  tmp=$(mktemp -d)
  yt-dlp --skip-download --write-auto-subs --write-subs --sub-langs "en.*" \
    --convert-subs srt -o "$tmp/%(id)s" "$url" >/dev/null
  {
    echo "TITLE: $(yt-dlp --get-title "$url")"
    echo "CHANNEL: $(yt-dlp --print channel "$url")"
    echo "URL: $url"
    echo "DESCRIPTION:"; yt-dlp --print description "$url"
    echo; echo "TRANSCRIPT:"
    # strip srt numbering/timestamps and de-duplicate repeated caption lines
    cat "$tmp"/*.srt | grep -v -E '^[0-9]+$|-->|^$' | awk '!seen[$0]++'
  } > "_learnings/inbox/$id.txt"
  rm -rf "$tmp"
  echo "saved _learnings/inbox/$id.txt"
done
git add _learnings/inbox
git commit -m "Add video transcripts to learning inbox"
git push
