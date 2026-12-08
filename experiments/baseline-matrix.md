# Baseline-Matrix — ohne schwache Strohmann-Vergleiche

| ID | Konfiguration | Frage |
| --- | --- | --- |
| B0 | ausreichend RAM, kein Swap-I/O | ungestörte 100-%-Performance |
| B1 | Stock Linux, MGLRU, NVMe Swap | reale Standardbaseline |
| B2 | B1 + zswap | lohnt Kompression? |
| B3 | B1/B2 + festes `memory.high` | Kosten normalen Reclaim-Drucks |
| B4 | B1/B2 + kontrolliertes `memory.reclaim` | bringt simples Proaktiv-Reclaim? |
| B5 | DAMON_RECLAIM, feste Quota | Coldness-Selektivität |
| B6 | DAMON_RECLAIM + native PSI-Autotune, falls Kernel unterstützt | wie gut ist Kernel-Regler schon? |
| B7 | Senpai/TMO-artige PSI-Userspace-Policy | starker historischer Wettbewerber |
| E1 | eigener App-SLO + PSI/Refault + DAMOS-Quota-Regler | zentrale Hypothese |
| E2 | E1 + Preload-Hints / adaptiver Prefetch | zusätzliche Latenzhypothese |
| H1 | E1 + Balloon/FPR/virtio-mem (Mehr-VM) | echter Host-Gewinn |

## Workload-Matrix
- Synthetischer Generator: uniform, Zipf 80/20 und 95/5, 4-KiB vs größere Pages, Sliding/Rotating Hotset, unterschiedliche Komprimierbarkeit.
- Redis/Memcached: hot/cold Key-Zugriffe, vorhersagbarer p99.
- RocksDB `db_bench`: anonyme + file-cache-getriebene Last; separate Disk-IO von Swap-IO messen.
- PostgreSQL `pgbench`: realer Datenbankbuffer, OS-Page-Cache, Checkpoints.
- Optional wiederholbarer Service-Mix nach bestandenem Einzeldiensttest.

## Durchführung
- Faktorielle Variablen begrenzen; zuerst ein Regler pro Run.
- Kernels, vCPU, Swap-Backend, ZFS-ARC-Verhalten, THP, Swappiness, Compressor, `vm.page-cluster`, Random Seeds, Dataset und Hotset-Dynamik protokollieren.
- Warmups und unabhängige Wiederholungen mit randomisierter Run-Reihenfolge.
- SLO vor Messung festlegen. **Beispiel**, nicht universell: p99 maximal +5 %, Throughput mindestens 97 %, keine OOMs, begrenzte SSD-Writes.
- Abbruch bei OOM, schwerem Host-PSI, anhaltendem Swap-Thrashing, SSD-Latenz-Spikes oder SLO-Verletzung.

**Auswertung:** [Memory Performance Curves](memory-performance-curves.md), [Metriken](metrics.md), [Reproduzierbarkeit](reproducibility.md).
