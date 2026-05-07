#!/bin/bash
current=$(ddcutil getvcp 10 | grep -oP 'current value =\s*\K[0-9]+')
if [ "$1" = "up" ]; then
    new=$((current + 10))
    [ $new -gt 100 ] && new=100
else
    new=$((current - 10))
    [ $new -lt 0 ] && new=0
fi
ddcutil setvcp 10 $new
