#!/usr/bin/env bash
set -euo pipefail

repository_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# The fixed creation timestamp keeps the PDFs reproducible.
for source in "${repository_dir}"/examples/*/main.typ; do
  typst compile \
    --root="${repository_dir}" \
    --creation-timestamp=1767225600 \
    "${source}" "${source%.typ}.pdf"
done
