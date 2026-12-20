#!/bin/bash

while : ; do
    OUTPUT="$(adb connect "$1:5555")"
    if [[ $OUTPUT = *connected* ]]; then
        echo "[!] Connected to $1:5555"
        exit 0
    fi
    echo "[*] Connecting..."
    sleep 0.2
done
