#!/bin/bash
# Builds custom unsigned Trezor test firmware with Jumpcoin support for ALL 4 models:
#   T1B1 (Model One), T2T1 (Model T), T2B1 (Safe 3), T3T1 (Safe 5)
set -e
TFW_DIR="${1:-$HOME/trezor-firmware}"
if [ ! -d "$TFW_DIR" ]; then
  git clone --depth 1 https://github.com/trezor/trezor-firmware.git "$TFW_DIR"
fi
cp common/defs/bitcoin/jumpcoin.json "$TFW_DIR/common/defs/bitcoin/jumpcoin.json"
cp common/defs/bitcoin/jumpcoin.png "$TFW_DIR/common/defs/bitcoin/jumpcoin.png"
cp common/defs/bitcoin/jumpcoin_16x16.png "$TFW_DIR/common/defs/bitcoin/jumpcoin_16x16.png"
cd "$TFW_DIR"
python3 common/tools/cointool.py render -a 2>/dev/null || echo "Run cointool.py inside nix-shell / trezor docker"
for MODEL in T1B1 T2T1 T2B1 T3T1; do
  echo "=== Building Trezor firmware for $MODEL ==="
  if [ "$MODEL" = "T1B1" ]; then
    ./build-docker.sh --models T1B1 legacy
  else
    ./build-docker.sh --models "$MODEL" core
  fi
done
