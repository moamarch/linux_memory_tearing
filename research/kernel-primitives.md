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
---

## Ergänzungen der Deep Research: Aktuatorreife und Kernelgrenzen

| Mechanismus | Einsatz | Caveat |
| --- | --- | --- |
| `memory.high` | extern steuerbare soft memory pressure | keine harte Grenze; reale Seitenauswahl bleibt im Kernel |
| `memory.reclaim` | proactive cgroup reclaim | reclaimte Bytes sind nicht automatisch Host-frei |
| DAMOS `PAGEOUT`, `COLD`, `WILLNEED` | Zugriffsmusterbasierte Policies | Ziel-/Action-Unterstützung kernelabhängig |
| DAMOS Quota Goals und PSI Autotune | interne Feedbackregelung | Version und sysfs-ABI **im Guest prüfen** |
| `process_madvise()` | per-Adressbereich eines anderen Prozesses beraten | Privilegien/pidfd und VMA-Lifecycle |
| `vm.page-cluster` | maximale Swap-Readahead-Größe | unbedingt als Benchmarkparameter fixieren |
| zswap | komprimierter RAM über Swapmechanik | Pool bleibt echter DRAM; CPU und Wirksamkeit messen |
| virtio-balloon / FPR | Guest-Free-Page-Rückgabe an Host | Host-Budget und QEMU-PSS gesondert messen |
| virtio-mem | memory hot-(un)plug | Proxmox-/QEMU-Integration separat prüfen |
| eBPF proactive memcg reclaim RFC | mögliche spätere Control-Plane-Erweiterung | RFC ist **keine garantierte Upstream-Funktion** |

MGLRU beinhaltet Refault-Feedback; eine neue Policy kann mit dieser bestehenden Kernelintelligenz konkurrieren.

Primärquellen: [DAMOS Design](https://kernel.org/doc/html/v6.19/mm/damon/design.html), [DAMON_RECLAIM](https://www.kernel.org/doc/html/latest/admin-guide/mm/damon/reclaim.html), [MGLRU](https://docs.kernel.org/mm/multigen_lru.html), [cgroups](https://docs.kernel.org/admin-guide/cgroup-v2.html), [FPR](https://docs.kernel.org/mm/free_page_reporting.html), [Swap-Readahead](https://www.kernel.org/doc/html/v6.14/admin-guide/sysctl/vm.html), [2026 BPF-Reclaim-Patchdiskussion](https://www.mail-archive.com/linux-kernel%40vger.kernel.org/msg2657433.html).

Ausführlich: [Aktuatorauswahl](../architecture/actuator-selection.md).
