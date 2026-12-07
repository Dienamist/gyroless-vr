#!/usr/bin/env bash
set -e
cd ~/gyroless-vr
f=$(ls -t ~/Downloads/gyroless-vr*.html 2>/dev/null | head -1)
[ -z "$f" ] && { echo "No gyroless-vr*.html in ~/Downloads"; exit 1; }
cp "$f" index.html
v=$(grep -o "APP_VERSION = '[^']*'" index.html | cut -d"'" -f2)
git add -A
git commit -qm "Gyroless VR v$v" || { echo "Already up to date (v$v)"; exit 0; }
git push -q
echo "Pushed v$v. Live in about a minute at https://$(gh api user -q .login).github.io/gyroless-vr/"
