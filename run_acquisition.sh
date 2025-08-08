#!/bin/bash
set -e

# Output path mounted from host
OUT_DIR="/output"
mkdir -p "$OUT_DIR"

echo "Acquiring 10 waveforms and saving to ROOT..."
./daq_build/daq_code/my_daq --out "$OUT_DIR/waveforms.root"
