#!/bin/bash

if [ ! -d "build" ]; then
  echo "[ERROR] Folder build nie istnieje. Uruchom najpierw ./rebuild.sh"
  exit 1
fi

cd build
cmake --build . -- -j$(nproc)

cd ..
