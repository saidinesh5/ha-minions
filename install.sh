#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <homeassistant_config_dir> [integration_name ...]"
  echo "Example: $0 /config"
  echo "Example: $0 /config ha-dh-proxy ha-yolo-lite"
  exit 1
fi

HA_CONFIG="$1"
shift

declare -A REPOS=(
  ["ha-dh-proxy"]="https://github.com/saidinesh5/ha-dh-proxy.git"
  ["ha-yolo-lite"]="https://github.com/saidinesh5/ha-yolo-lite.git"
)

declare -A DOMAINS=(
  ["ha-dh-proxy"]="ha_dh_proxy"
  ["ha-yolo-lite"]="ha_yolo_lite"
)

TARGETS=("$@")
if [[ ${#TARGETS[@]} -eq 0 ]]; then
  TARGETS=("ha-dh-proxy" "ha-yolo-lite")
fi

DEST_ROOT="${HA_CONFIG}/custom_components"
mkdir -p "${DEST_ROOT}"

TMP_DIR=""
cleanup() {
  if [[ -n "${TMP_DIR}" && -d "${TMP_DIR}" ]]; then
    rm -rf "${TMP_DIR}"
  fi
}
trap cleanup EXIT

for name in "${TARGETS[@]}"; do
  if [[ -z "${REPOS[$name]+x}" ]]; then
    echo "Unknown integration: ${name} (available: ${!REPOS[*]})" >&2
    exit 1
  fi

  domain="${DOMAINS[$name]}"
  src="${SCRIPT_DIR}/integrations/${name}/custom_components/${domain}"

  if [[ ! -d "${src}" ]]; then
    echo "[${name}] Submodule not initialized locally; cloning from ${REPOS[$name]}..."
    if [[ -z "${TMP_DIR}" ]]; then
      TMP_DIR="$(mktemp -d)"
    fi
    git clone --depth 1 "${REPOS[$name]}" "${TMP_DIR}/${name}"
    src="${TMP_DIR}/${name}/custom_components/${domain}"
  fi

  dest="${DEST_ROOT}/${domain}"
  echo "[${name}] Installing ${domain} -> ${dest}"
  rm -rf "${dest}"
  cp -R "${src}" "${dest}"
done

echo "Done. Restart Home Assistant to load the updated integrations."
