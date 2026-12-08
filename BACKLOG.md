# Forschungs-Backlog

## P0 – Grundlagen
- [ ] Kernel/Host/Guest-Inventar erfassen
- [ ] Baseline-Workload definieren und gegen bestehendes Linux messen
- [ ] PSI, cgroup v2, MGLRU, DAMON, zswap-Versionen prüfen
- [ ] NVMe- und Host-Cache-Verfälschungen kontrollieren

## P1 – Vergleich
- [ ] Senpai/PSI-Policy verstehen und replizieren
- [ ] DAMO/DAMOS-Policies isoliert testen
- [ ] Workloads: uniforme, Zipf-verteilte und wechselnde Hotspots
- [ ] Gästeseitige Durchsatz-, p99-, Swap- und CPU-Kosten messen

## P2 – Eigene Steuerung
- [ ] SLA-gesteuerte Regelung mit Cooldowns und Rollback
- [ ] Prefetch- und Page-Cache-Optimierungen getrennt untersuchen
- [ ] Benchmarks reproduzierbar automatisieren

## P3 – Host/Virtualisierung
- [ ] Proxmox Ballooning und Host-RAM-Rückgewinnung evaluieren
- [ ] Mehr-VM-Fairness und Konkurrenzlast
- [ ] Kostenmodell: €/GB, Energie, SSD-Verschleiß
- [ ] CXL als optionale spätere Speicherstufe
---

# Erweiterter Backlog aus Deep Research (08.12.2026)

## P0 – Valide Ausgangslage und starke Baselines
- [ ] Guest-Kernel-Version / DAMON/DAMOS sysfs / Quota-Autotune-Capabilities read-only prüfen
- [ ] Originalpaper PageFlex, MDK, OBASE und Kernel-DAMOS-Quota Goals anhand der Quellenmatrix nachlesen
- [ ] Reproduzierbaren synthetischen Test mit Zipf und Sliding Hotset erstellen
- [ ] Standard-Linux/MGLRU mit normalem NVMe Swap und separat zswap benchmarken
- [ ] `memory.high`, `memory.reclaim`, DAMON_RECLAIM und PSI-Quota-Autotune vergleichen
- [ ] Senpai/TMO-artige PSI-Userspace-Policy als starke externe Baseline
- [ ] Memory Performance Curves inkl. p99-/Throughput-SLO erzeugen
- [ ] Hotness-Fragmentation (gepackt vs. verstreut) explizit als Negativtest

## P1 – Forschungsbeitrag statt Kernel-Nachbau
- [ ] Multi-Signal-Regler (Anwendungs-p99/Throughput + PSI + Refaults)
- [ ] DAMOS selektives Reclaim vs. reines Mengen-Reclaim, gleiche SLOs
- [ ] Kontrollierte Hyperbolic-/LFU-/LIRS-artige Score-Vergleiche mit Trace-Replay
- [ ] Swap-Readahead-`page-cluster`-Sweep vor Entwicklung eigenen Prefetchers
- [ ] Leap-artige Prefetch-Trends mit separatem NVMe-Read-Amplification-Budget
- [ ] zswap-Pool-/Compressor-Tradeoff CPU vs. SSD-I/O dokumentieren

## P2 – Echte Host-/Mehr-VM-Wirkung
- [ ] virtio-balloon / Free Page Reporting / virtio-mem-Fähigkeit konkret in Proxmox prüfen
- [ ] Host-QEMU PSS und nutzbare Host-RAM-Kapazität separat nachweisen
- [ ] Zwei VMs mit phasenverschobenen Hotsets und SLO-Budgets
- [ ] Doppel-Paging, Host-ZFS-ARC-Effekt und Host-Swap beobachten
- [ ] Forschungsartifacts Chrono / SOAR / OBASE / HyperAlloc und deren Lizenzen prüfen

## P3 – Optionale vertiefte Forschung
- [ ] Per-Page-eBPF-Policy nur bei nachweisbarem DAMON/cgroup-Limit
- [ ] CXL-/NUMA-Emulation als getrennte Forschungsfrage
- [ ] SSD-Wear- und Capacity-/TCO-Modell mit echten Schreibvolumina

**Startdokumente:** [Deep-Research-Bericht](research/deep-research-2026-12-08.md), [Baselines](experiments/baseline-matrix.md), [Reproduzierbarkeit](experiments/reproducibility.md), [Papers CSV](sources/papers.csv).
