#!/usr/bin/env bash
set -euo pipefail

export SOPS_AGE_KEY_FILE="$HOME/.config/sops/age/key.txt"

exec sops ./secrets.yaml "$@"
