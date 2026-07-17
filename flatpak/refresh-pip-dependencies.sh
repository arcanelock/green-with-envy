#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SDK="org.gnome.Sdk//46"

flatpak run --devel --share=network --filesystem="${REPO_ROOT}" --command=bash "${SDK}" -c "
  pip3 install --user -q requirements-parser
  cd '${REPO_ROOT}/flatpak'
  ./flatpak-builder-tools/pip/flatpak-pip-generator \
    --requirements-file=../requirements.txt \
    --output pypi-dependencies
"
