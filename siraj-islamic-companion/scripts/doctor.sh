#!/usr/bin/env bash
set -euo pipefail
flutter doctor -v
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
