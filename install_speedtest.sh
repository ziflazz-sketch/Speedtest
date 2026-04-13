#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
  SUDO=""
else
  if ! command -v sudo >/dev/null 2>&1; then
    echo "[ERROR] Please run as root or install sudo first."
    exit 1
  fi
  SUDO="sudo"
fi

log() {
  printf '%s\n' "[INFO] $*"
}

ok() {
  printf '%s\n' "[OK] $*"
}

err() {
  printf '%s\n' "[ERROR] $*" >&2
}

has_cmd() {
  command -v "$1" >/dev/null 2>&1
}

install_debian_ubuntu() {
  log "Installing dependencies for Debian/Ubuntu..."
  $SUDO apt update -y
  $SUDO apt install -y curl ca-certificates gnupg jq
  curl -fsSL https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.deb.sh | $SUDO bash
  $SUDO apt install -y speedtest
}

install_rhel_family() {
  log "Installing dependencies for RHEL-based system..."
  if has_cmd dnf; then
    $SUDO dnf install -y curl ca-certificates gnupg2 jq
    curl -fsSL https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.rpm.sh | $SUDO bash
    $SUDO dnf install -y speedtest
  elif has_cmd yum; then
    $SUDO yum install -y curl ca-certificates gnupg2 jq
    curl -fsSL https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.rpm.sh | $SUDO bash
    $SUDO yum install -y speedtest
  else
    err "Neither dnf nor yum is available."
    exit 1
  fi
}

main() {
  if [[ ! -f /etc/os-release ]]; then
    err "/etc/os-release not found."
    exit 1
  fi

  . /etc/os-release

  OS_ID="${ID,,}"
  OS_LIKE="${ID_LIKE:-}"

  case "${OS_ID}" in
    ubuntu|debian)
      install_debian_ubuntu
      ;;
    centos|rhel|rocky|almalinux|fedora)
      install_rhel_family
      ;;
    *)
      if [[ "${OS_LIKE}" == *"debian"* ]]; then
        install_debian_ubuntu
      elif [[ "${OS_LIKE}" == *"rhel"* || "${OS_LIKE}" == *"fedora"* ]]; then
        install_rhel_family
      else
        err "Unsupported distribution: ${OS_ID}"
        exit 1
      fi
      ;;
  esac

  if ! has_cmd speedtest; then
    err "Installation finished but 'speedtest' command was not found."
    exit 1
  fi

  ok "Installation completed successfully."
  echo
  echo "Command      : speedtest"
  echo "Check version: speedtest --version"
  echo "Run test     : speedtest --accept-license --accept-gdpr"
  echo "JSON output  : speedtest --accept-license --accept-gdpr -f json-pretty"
}

main "$@"
