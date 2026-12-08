#!/usr/bin/env bash
# Read-only Linux guest inventory for memory-tiering research.
set -euo pipefail
echo "=== Host ==="
uname -a
echo
echo "=== RAM / swap ==="
free -h
swapon --show || true
echo
echo "=== Kernel pressure ==="
cat /proc/pressure/memory 2>/dev/null || true
echo
echo "=== Memory sysctls ==="
for key in vm.swappiness vm.page-cluster vm.watermark_scale_factor; do
  sysctl "$key" 2>/dev/null || true
done
echo
echo "=== zswap ==="
for f in /sys/module/zswap/parameters/enabled /sys/module/zswap/parameters/compressor; do
  if [[ -r "$f" ]]; then printf "%s: " "$f"; cat "$f"; fi
done
echo
echo "=== DAMON availability ==="
ls -ld /sys/kernel/mm/damon /sys/kernel/debug/damon 2>/dev/null || true
echo
echo "=== MGLRU ==="
cat /sys/kernel/mm/lru_gen/enabled 2>/dev/null || true
echo
echo "=== Guest memory cgroup ==="
if [[ -r /sys/fs/cgroup/memory.current ]]; then
  cat /sys/fs/cgroup/memory.current
fi
echo
echo "Read-only inventory finished. Do not publish production-sensitive host details."