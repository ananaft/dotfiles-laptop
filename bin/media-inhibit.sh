#!/usr/bin/env bash

restore() {
    xautolock -enable
    xset s on +dpms
}

trap restore EXIT

playerctl --follow status 2>/dev/null |
while read -r status; do
    case "$status" in
        Playing)
            xautolock -disable
            xset s off -dpms
            ;;
        Paused|Stopped|"")
            xautolock -enable
            xset s on +dpms
            ;;
    esac
done
