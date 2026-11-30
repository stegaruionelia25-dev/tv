#!/usr/bin/env bash
set -euo pipefail
# Generate native platform scaffolding using the installed Flutter SDK.
TEMP=$(mktemp -d)
flutter create --no-pub --org ro.extrawow --project-name huidu_tv --platforms=android,ios "$TEMP/huidu_tv"
cp -R "$TEMP/huidu_tv/android" .
cp -R "$TEMP/huidu_tv/ios" .
python3 scripts/prepare.py
rm -rf "$TEMP"
flutter pub get
