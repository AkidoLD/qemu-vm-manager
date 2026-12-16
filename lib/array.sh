# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_ARRAY_CACG5CQYT5XU4BQW_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _ARRAY_CACG5CQYT5XU4BQW_LOADED=1
#
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  source ./color.sh
  source ./message.sh
fi

array_contains() {
  if (($# < 2)); then
    error -s array_contains "Not enought argument."
    return 1
  fi
  #
  local to_find="$1"
  shift
  #
  for arg in "$@"; do [[ "$to_find" == "$arg" ]] && return 0; done
}
