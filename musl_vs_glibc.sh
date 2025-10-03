#!/bin/sh
echo "=== musl vs glibc Comparison ==="
echo "Testing Dynamic Linking:"
echo "musl dynamic linker:"
ls -la /lib/ld-musl-*.so.1
TRIAM SECURITY CONFIDENTIAL – NOT SHAREABLE IN ANY FORM 5
echo
echo "Library search paths:"
echo $LD_LIBRARY_PATH
echo
echo "Available libraries:"
ldconfig -p 2>/dev/null | head -10 || echo "Note: ldconfig not available in Alpine"
echo
echo "Memory footprint test:"
echo "Process memory usage:"
cat /proc/meminfo | grep -E "(MemTotal|MemAvailable|MemFree)"
echo
echo "Library compatibility test:"
# Test common library loading
for lib in libc.so.6 libm.so.6 libpthread.so.0; do
if [ -f "/lib/$lib" ] || [ -f "/usr/lib/$lib" ]; then
echo "$lib: Found"
else
echo "$lib: Not found (expected for musl)"
fi
done
EOF
