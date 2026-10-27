#!/usr/bin/env bash
# Installs Flutter inside the Vercel build container. Vercel caches the
# project directory between builds, so the clone only happens once.
set -euo pipefail

FLUTTER_VERSION="3.44.6"

if ! command -v unzip >/dev/null 2>&1; then
  dnf install -y unzip >/dev/null
fi

if [ ! -x flutter/bin/flutter ] || ! flutter/bin/flutter --version 2>/dev/null | grep -q "Flutter $FLUTTER_VERSION"; then
  rm -rf flutter
  git clone https://github.com/flutter/flutter.git --depth 1 -b "$FLUTTER_VERSION" flutter
fi

flutter/bin/flutter config --no-analytics --enable-web
flutter/bin/flutter --version
flutter/bin/flutter pub get
