#!/usr/bin/env bash
set -euo pipefail

repository_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
name="$(sed -nE 's/^name = "(.*)"$/\1/p' "${repository_dir}/typst.toml")"
version="$(sed -nE 's/^version = "(.*)"$/\1/p' "${repository_dir}/typst.toml")"
if [[ -z ${name} || -z ${version} ]]; then
  echo '::error::Failed to read the package name and version from typst.toml'
  exit 1
fi

work_dir="$(mktemp -d)"
trap 'rm -rf "${work_dir}"' EXIT

package_path="${work_dir}/packages"
mkdir -p "${package_path}/preview/${name}"
ln -s "${repository_dir}" "${package_path}/preview/${name}/${version}"
typst init --package-path="${package_path}" "@preview/${name}:${version}" "${work_dir}/project"
if ! grep -qF "\"@preview/${name}:${version}\"" "${work_dir}/project/main.typ"; then
  echo "::error::The template does not import @preview/${name}:${version}"
  exit 1
fi

# The fixed creation timestamp makes `datetime.today()` in the template reproducible.
typst compile \
  --package-path="${package_path}" \
  --creation-timestamp=1767225600 \
  --pages=3 \
  --ppi=250 \
  "${work_dir}/project/main.typ" "${repository_dir}/thumbnail.png"
