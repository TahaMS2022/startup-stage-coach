#!/usr/bin/env bash
# Builds dist/startup-stage-coach.zip for upload to Claude.ai (Settings > Capabilities > Skills).
# The zip must contain the skill folder as its root.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/startup-stage-coach.zip
(cd skills && zip -r -q ../dist/startup-stage-coach.zip startup-stage-coach)
echo "Created dist/startup-stage-coach.zip"
