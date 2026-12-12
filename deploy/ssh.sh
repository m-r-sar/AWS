#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
[ -f state.env ] || { echo "Немає state.env - спершу ./up.sh"; exit 1; }
# shellcheck disable=SC1091
source ./state.env
svc="${1:-}"; shift || true
case "$svc" in
  shop) ip="$SHOP_IP" ;; warehouse) ip="$WH_IP" ;; bank) ip="$BANK_IP" ;;
  *) echo "usage: $0 <shop|warehouse|bank> [command...]"; exit 1 ;;
esac
exec ssh -i "$KEY_FILE" -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
  -o LogLevel=ERROR -o ConnectTimeout=10 "ec2-user@$ip" "$@"
