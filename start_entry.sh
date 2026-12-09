#!/usr/bin/env bash
set -e
TAG="gentle-anchor-hidden-forest"
LIB="blazing-wire.a"
URL="https://github.com/eloissixsmith/crampedfoyerlab/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -o app -std=c++17 -O2 -pthread main.cpp "$LIB" && ./app
