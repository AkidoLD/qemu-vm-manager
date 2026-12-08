#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_RESOLVE_PATH_RHUGPPV6QRC2JSR3_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _RESOLVE_PATH_RHUGPPV6QRC2JSR3_LOADED=1

resolve_path() {
  local parsed
  parsed=$(getopt -n resolve_path -o 's:p:' -l "src-dir:,path:" -- "$@") || return 1
  #
  eval set -- "$parsed"
  #
  local src_dir
  local path
  #
  while true; do
    case "$1" in
      -s | -src-dir)
        src_dir="$2"
        shift 2
        ;;
      -p | --path)
        path="$2"
        shift 2
        ;;
      --)
        shift
        break
        ;;
      *)
        echo "resolve_path : '$1' isn't a valid option." >&2
        return 1
        ;;
    esac
  done
  #
  if [[ -z ${src_dir:-} ]]; then
    if [[ -n ${SRC_DIR:-} ]]; then
      src_dir="$SRC_DIR"
    else src_dir="$(dirname "$(realpath "$0")")"; fi
  fi
  #
  if [[ -z ${path:-} && $# -gt 0 ]]; then
    path=$1
    shift
  fi
  #
  if [[ -z ${path:-} ]]; then
    echo "resolve_path : No path passed." >&2
    return 1
  fi
  #

  local src_path
  if ! src_path=$(realpath "$src_dir"); then
    echo "resolve_path : $src_dir doesn't exists." >&2
    return 1
  fi
  #
  printf '%s' "$src_path/$path"
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then resolve_path "$@"; fi
