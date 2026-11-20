#!/usr/bin/env bash
set -e
TAG="frosty-comet-frosty-anchor"
LIB="neon-cove.a"
URL="https://github.com/dellamgira/paireddredger/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 "$URL" -O "$LIB"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
