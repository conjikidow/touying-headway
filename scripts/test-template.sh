#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=template.sh
source "$(dirname "${BASH_SOURCE[0]}")/template.sh"

compile_template "${work_dir}/template.pdf"
