#!/usr/bin/env bash
set -euo pipefail

# Vercel's build image does not include Dart. Install the pinned SDK first.
DART_VERSION="3.13.1"
if ! command -v dart >/dev/null 2>&1; then
  curl -fsSL \
    "https://storage.googleapis.com/dart-archive/channels/stable/release/${DART_VERSION}/sdk/dartsdk-linux-x64-release.zip" \
    -o /tmp/dart-sdk.zip
  unzip -q /tmp/dart-sdk.zip -d /tmp
  export PATH="/tmp/dart-sdk/bin:${PATH}"
fi

dart pub get
dart pub global activate jaspr_cli 0.23.5

if [ "${VERCEL_ENV:-}" = "production" ] && [ -n "${VERCEL_PROJECT_PRODUCTION_URL:-}" ]; then
  SITE_ORIGIN="https://${VERCEL_PROJECT_PRODUCTION_URL}"
else
  SITE_ORIGIN="https://${VERCEL_URL:-example.vercel.app}"
fi

dart pub global run jaspr_cli:jaspr build \
  --dart-define=SITE_BASE=/ \
  --dart-define=SITE_URL="${SITE_ORIGIN}"

cp build/jaspr/404/index.html build/jaspr/404.html
touch build/jaspr/.nojekyll
