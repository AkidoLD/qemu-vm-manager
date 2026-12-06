#!/usr/bin/env bash
# Auto-generated import guard
# shellcheck disable=SC2317
[[ -n "${_SLUGIFY_TULRU5M2XVWBWYUS_LOADED:-}" ]] && { return 0 2>/dev/null || exit 0; }
readonly _SLUGIFY_TULRU5M2XVWBWYUS_LOADED=1

(( ${#@} != 1 )) && echo "slugify expect 1 argument.">&2 && exit 1
#
printf '%s' "$1" \
  | iconv -f UTF-8 -t ASCII//TRANSLIT \
  | tr '[:upper:]' '[:lower:]' \
  | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g'
