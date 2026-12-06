#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_QEMU_VMS_IOUFFXCTQFFM67KS_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _QEMU_VMS_IOUFFXCTQFFM67KS_LOADED=1
# What this script can do ?
# - Create, delete, configure, launch and stop qemu vms
# - Show qemu vms
# - Show and edit qemu vm configuration
# - Set a defaut launched qemu vms

. ./parse-param.sh

parse_params "$@"

echo "${params[@]}"
for k in "${!opts[@]}"; do
 echo "$k -> ${opts[$k]:-_}"
done
