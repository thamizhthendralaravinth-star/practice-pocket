#!/bin/sh
# Builds the private Claude previews (with names) and the public web app (no personal details).
cd "$(dirname "$0")"
# Private names and hospitals live in private-config.json, which is never uploaded.
PRIV=$(cat private-config.json 2>/dev/null || echo '{}')
PUB='{}'
sed "s/__MODE__/phone/; s#<title>Practice Pocket</title>#<title>Practice Pocket Phone</title>#; s#__CFG__#$PRIV#" src/app.html > build/phone.html
sed "s/__MODE__/laptop/; s#<title>Practice Pocket</title>#<title>Practice Pocket Desk</title>#; s#__CFG__#$PRIV#" src/app.html > build/laptop.html
mkdir -p web
HEAD='<!doctype html><html lang="en" data-pwa="practice-pocket"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><link rel="manifest" href="manifest.webmanifest"><link rel="apple-touch-icon" href="icons/apple-touch-icon.png"><link rel="icon" href="icons/icon-192.png">'
for m in phone laptop; do
  out=web/index.html; [ $m = laptop ] && out=web/desk.html
  H="$HEAD"; [ $m = laptop ] && H=$(echo "$HEAD" | sed 's/manifest.webmanifest/desk.webmanifest/')
  { echo "$H"; sed "s/__MODE__/$m/; s#__CFG__#$PUB#; s#</style>#</style></head><body>#" src/app.html; echo '</body></html>'; } > $out
done
