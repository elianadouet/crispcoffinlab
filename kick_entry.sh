#!/usr/bin/env bash
set -e
REPO="elianadouet/crispcoffinlab"
LIB="packed-smudge.a"
URL="https://github.com/${REPO}/releases/download/golden-ember-calm-badger/${LIB}"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "$URL"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
