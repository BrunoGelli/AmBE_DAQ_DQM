#!/bin/bash
echo "=== Checking LD_LIBRARY_PATH ==="
echo "$LD_LIBRARY_PATH"

echo
echo "=== Looking for CAEN libraries with ldconfig ==="
ldconfig -p | grep -i caen || echo "No CAEN libs found by ldconfig"

echo
echo "=== Trying ldd on a CAEN library ==="
if [ -f /opt/CAEN/lib/libCAENVME.so ]; then
    ldd /opt/CAEN/lib/libCAENVME.so
elif [ -f /usr/local/lib/libCAENVME.so ]; then
    ldd /usr/local/lib/libCAENVME.so
else
    echo "libCAENVME.so not found in common locations."
fi

echo
echo "=== Checking ROOT installation ==="
if command -v root >/dev/null 2>&1; then
    echo "ROOT command found at $(command -v root)"
    root -b -q
else
    echo "ROOT command not found in PATH."
fi
