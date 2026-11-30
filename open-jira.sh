#!/bin/bash
# @tuna.name jira
# @tuna.subtitle open a jira ticket (arg or clipboard)
# @tuna.icon symbol:ticket
# @tuna.input arguments

input="${*:-$(pbpaste)}"

key="$(printf '%s' "$input" | tr '[:lower:]' '[:upper:]' | grep -oE '[A-Z][A-Z0-9]+-[0-9]+' | head -1)"

if [ -z "$key" ]; then
  echo "no jira key found in: $input" >&2
  exit 1
fi

case "$key" in
  FBOSSNHP*) org="metainfra" ;;
  *)         org="nexthopai" ;;
esac

open "https://${org}.atlassian.net/browse/${key}"
