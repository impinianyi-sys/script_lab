#!/usr/bin/env bash
set -euo pipefail

# Automated lab bootstrapper for VirtualBox + Vagrant
# - Uses Vagrant linked clones (base boxes) for fast provisioning.
# - Networks are isolated internal networks per LAN.
# - OpenWRT routes between LANs (no NAT by default; see openwrt-provision.sh).

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  cat <<'USAGE'
Usage: ./lab.sh [--no-up]

Environment variables to scale the lab:
  UBUNTU_COUNT   (default: 1)
  WIN10_COUNT    (default: 1)
  WIN2022_COUNT  (default: 1)

Example:
  UBUNTU_COUNT=3 WIN10_COUNT=2 WIN2022_COUNT=1 ./lab.sh
USAGE
}

run_up=true
if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  usage
  exit 0
fi
if [[ "${1:-}" == "--no-up" ]]; then
  run_up=false
fi

command -v vagrant >/dev/null 2>&1 || {
  echo "Vagrant is required but not found in PATH." >&2
  exit 1
}
command -v VBoxManage >/dev/null 2>&1 || {
  echo "VirtualBox (VBoxManage) is required but not found in PATH." >&2
  exit 1
}

cd "$ROOT_DIR"

# Ensure scripts are executable.
chmod +x scripts/openwrt-provision.sh

if [[ "$run_up" == "true" ]]; then
  vagrant up
else
  echo "Vagrantfile ready. Run 'vagrant up' when you're ready to start the lab." 
fi
