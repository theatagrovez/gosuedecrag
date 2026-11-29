#!/usr/bin/env bash
set -e
LIB="ramie-conduit.a"
TAG="bright-delta-eager-ember"
REPO="theatagrovez/gosuedecrag"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ -O2 -pthread -std=c++17 main.cpp "$LIB" -o app && ./app
