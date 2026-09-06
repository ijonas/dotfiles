#!/bin/sh

PERCENTAGE="$(pmset -g batt | grep -Eo '[0-9]+%' | head -n 1 | tr -d '%')"
POWER_SOURCE="$(pmset -g batt | head -n 1)"

if [ -z "$PERCENTAGE" ]; then
  exit 0
fi

case "${PERCENTAGE}" in
  9[0-9]|100) ICON=""
  ;;
  [6-8][0-9]) ICON=""
  ;;
  [3-5][0-9]) ICON=""
  ;;
  [1-2][0-9]) ICON=""
  ;;
  *) ICON=""
esac

if echo "$POWER_SOURCE" | grep -q 'AC Power'; then
  ICON=""
fi

# The item invoking this script (name $NAME) will get its icon and label
# updated with the current battery status
sketchybar --set "$NAME" icon="$ICON" label="${PERCENTAGE}%"
