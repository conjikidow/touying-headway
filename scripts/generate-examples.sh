#!/usr/bin/env bash
set -euo pipefail

repository_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# The fixed creation timestamp and the bundled fonts alone keep the PDFs reproducible across machines.
for source in "${repository_dir}"/examples/*/main.typ; do
  typst compile \
    --root="${repository_dir}" \
    --creation-timestamp=1767225600 \
    --ignore-system-fonts \
    "${source}" "${source%.typ}.pdf"
done
