#!/usr/bin/env bash
set -euo pipefail

# jaspr 0.23 does not resolve on Dart 3.14. Raise this together with jaspr 0.24.
DART_VERSION="3.13.7"

curl -fsSL "https://storage.googleapis.com/dart-archive/channels/stable/release/${DART_VERSION}/sdk/dartsdk-linux-x64-release.zip" -o dartsdk.zip
unzip -q dartsdk.zip
export PATH="$PWD/dart-sdk/bin:$HOME/.pub-cache/bin:$PATH"

dart pub get
dart pub global activate jaspr_cli
jaspr build

# Vercel answers unknown addresses with a 404.html at the root.
mv build/jaspr/404/index.html build/jaspr/404.html
rmdir build/jaspr/404
