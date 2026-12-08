# Linux-Kernel-Bausteine

- **PSI:** /proc/pressure/memory; misst Stalls durch Speicherdruck.
- **cgroup v2:** memory.current, memory.low, memory.high, memory.max, memory.reclaim, memory.stat, memory.events und memory.pressure.
- **MGLRU:** bessere Auswahl kalter Pages; erst ohne zusätzliche Policies als Referenz messen.
- **DAMON/DAMOS:** Heatmaps und gezieltes Reclaim/Priorisieren über Kernel-Schnittstellen.
- **zswap:** komprimierter Cache vor dem eigentlichen Swap-Backend.
- **zram:** komprimiertes Swap-Blockgerät im RAM; zswap und zram nicht als äquivalent behandeln.
- **NVMe Swap:** Backing für anonyme Seiten; p99-/SSD-Verschleißrisiko.
- **Page cache:** unveränderte dateibasierte Seiten können ohne zusätzliche Writes verworfen werden.
- **Ballooning:** abgestimmte physische Speicherrückgabe durch Guest an Hypervisor; gesonderter Arbeitsschritt.

## Kerndokumentation
- https://docs.kernel.org/accounting/psi.html
- https://docs.kernel.org/admin-guide/cgroup-v2.html
- https://docs.kernel.org/mm/damon/index.html
- https://docs.kernel.org/mm/multigen_lru.html
- https://docs.kernel.org/admin-guide/mm/zswap.html

**Warnung:** Ein erfolgreicher Guest-Swap-Test beweist keine Host-RAM-Rückgewinnung und keine geringeren Infrastrukturkosten.