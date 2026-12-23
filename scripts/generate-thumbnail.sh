#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=template.sh
source "$(dirname "${BASH_SOURCE[0]}")/template.sh"

thumbnail="$(read_manifest template thumbnail)"
if [[ -z ${thumbnail} ]]; then
  echo '::error::Failed to read the template thumbnail from typst.toml'
  exit 1
fi

# The fixed creation timestamp makes `datetime.today()` in the template reproducible.
compile_template "${work_dir}/thumbnail.png" \
  --creation-timestamp=1767225600 \
  --pages=3 \
  --ppi=250
mv "${work_dir}/thumbnail.png" "${repository_dir}/${thumbnail}"
