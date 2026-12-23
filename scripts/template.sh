# shellcheck shell=bash

repository_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work_dir="$(mktemp -d)"
trap 'rm -rf "${work_dir}"' EXIT

read_manifest() {
  local section="$1"
  local key="$2"
  sed -nE "/^\[${section}\]$/,/^\[/s/^${key} = \"(.*)\"$/\1/p" "${repository_dir}/typst.toml"
}

# Compiles the template as `typst init` creates it from this repository, with any extra `typst compile` options.
compile_template() {
  local output="$1"
  shift
  local name version entrypoint
  name="$(read_manifest package name)"
  version="$(read_manifest package version)"
  entrypoint="$(read_manifest template entrypoint)"
  if [[ -z ${name} || -z ${version} || -z ${entrypoint} ]]; then
    echo '::error::Failed to read the package name, version, and template entrypoint from typst.toml'
    exit 1
  fi

  local package_path="${work_dir}/packages"
  local package_dir="${package_path}/preview/${name}/${version}"
  local project_dir="${work_dir}/project"
  mkdir -p "$(dirname "${package_dir}")"
  ln -s "${repository_dir}" "${package_dir}"
  typst init --package-path="${package_path}" "@preview/${name}:${version}" "${project_dir}"
  typst compile \
    --root="${project_dir}" \
    --package-path="${package_path}" \
    "$@" \
    --deps="${work_dir}/deps" \
    --deps-format=zero \
    "${project_dir}/${entrypoint}" "${output}"
  if ! grep -qzF "${package_dir}/" "${work_dir}/deps"; then
    echo "::error::The template does not import @preview/${name}:${version}"
    exit 1
  fi
}
