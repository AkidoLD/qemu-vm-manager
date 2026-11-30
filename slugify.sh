#!/usr/bin/env bash

(( ${#@} != 1 )) && echo "slugify expect 1 argument.">&2 && exit 1
#
printf '%s' "$1" \
  | iconv -f UTF-8 -t ASCII//TRANSLIT \
  | tr '[:upper:]' '[:lower:]' \
  | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g'
