#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

required=(
  app.json
  eas.json
  package.json
  package-lock.json
  .github/workflows/settle-testflight.yml
)

for f in "${required[@]}"; do
  if [ ! -f "$f" ]; then
    echo "Fichier requis manquant: $f"
    exit 1
  fi
done

if grep -q 'REPLACE_AFTER_EAS_INIT' app.json; then
  echo "::warning::eas.projectId pas encore configuré — lance npm run eas:init après eas login"
fi

bundle_id="$(node -pe "JSON.parse(require('fs').readFileSync('app.json','utf8')).expo.ios.bundleIdentifier")"
if [ "$bundle_id" != "com.cashthetrain.settle" ]; then
  echo "Bundle ID inattendu: $bundle_id"
  exit 1
fi

echo "Pipeline Settle TestFlight OK (bundle $bundle_id)"
