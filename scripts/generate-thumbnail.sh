#!/usr/bin/env bash
set -euo pipefail

repository_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
manifest="${repository_dir}/typst.toml"
name="$(sed -nE '/^\[package\]$/,/^\[/s/^name = "(.*)"$/\1/p' "${manifest}")"
version="$(sed -nE '/^\[package\]$/,/^\[/s/^version = "(.*)"$/\1/p' "${manifest}")"
entrypoint="$(sed -nE '/^\[template\]$/,/^\[/s/^entrypoint = "(.*)"$/\1/p' "${manifest}")"
thumbnail="$(sed -nE '/^\[template\]$/,/^\[/s/^thumbnail = "(.*)"$/\1/p' "${manifest}")"
if [[ -z ${name} || -z ${version} || -z ${entrypoint} || -z ${thumbnail} ]]; then
  echo '::error::Failed to read the package name, version, template entrypoint, and thumbnail from typst.toml'
  exit 1
fi

work_dir="$(mktemp -d)"
trap 'rm -rf "${work_dir}"' EXIT

package_path="${work_dir}/packages"
mkdir -p "${package_path}/preview/${name}"
ln -s "${repository_dir}" "${package_path}/preview/${name}/${version}"
typst init --package-path="${package_path}" "@preview/${name}:${version}" "${work_dir}/project"
if ! grep -qF "\"@preview/${name}:${version}\"" "${work_dir}/project/${entrypoint}"; then
  echo "::error::The template does not import @preview/${name}:${version}"
  exit 1
fi

# The fixed creation timestamp makes `datetime.today()` in the template reproducible.
typst compile \
  --package-path="${package_path}" \
  --creation-timestamp=1767225600 \
  --pages=3 \
  --ppi=250 \
  "${work_dir}/project/${entrypoint}" "${repository_dir}/${thumbnail}"
