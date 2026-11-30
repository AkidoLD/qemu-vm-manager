#!/usr/bin/env bash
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
