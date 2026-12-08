# Forschungsarbeiten

## Meta: Transparent Memory Offloading (TMO), OSDI 2022
- https://doi.org/10.1145/3503222.3507731
- Proaktives Offloading kalter Seiten, PSI-basierte Steuerung, produktiver Einsatz bei Meta.
- Betreiberangabe: 20–32 % weniger physischer Speicherbedarf in relevanten Einsatzfeldern.
- Relevanz: sehr hoch; methodische Ausgangsbasis für SLA-gebundenes Reclaim.

## DAMON: Data Access MONitor
- https://docs.kernel.org/mm/damon/index.html
- Linux-Kernel-Infrastruktur zur effizienten Beobachtung von Speicherzugriffsmustern; DAMOS erlaubt policies für Reclaim und Migration.
- Relevanz: sehr hoch; kein eigener Scanner notwendig.

## Multi-Gen LRU
- https://docs.kernel.org/mm/multigen_lru.html
- Verbesserte Seitenauswahl beim Memory Reclaim; als starke Baseline untersuchen.

## Ergänzende Forschungsrichtungen
- CXL-Memory-Tiering und hybride CXL-DRAM/NAND-Prototypen: interessant als spätere Erweiterung, ausdrücklich nicht notwendig für Phase 1.
- Prefetching, Hot-Page-Prediction und proaktive Reclaim-Policies: Vergleich gegen einfache PSI-Regler.
- VM-aware Tiering: Guest Ballooning und Host-Memory-Reclaim getrennt messen.

## Auswertungsstandard
Paper-Ergebnisse nie unkritisch übertragen: Workload, RAM-Budget, Hardware, Kernel und absolute p99-Latenzen dokumentieren; Ergebnisse als Autorenangaben kennzeichnen, solange nicht reproduziert.
---

## Erweiterte Literaturauswertung (Deep Research, 08.12.2026)

Die nachfolgende Tabelle ergänzt die Seed-Papers. Vollständige Maschinenlesbarkeit: [`sources/papers.csv`](../sources/papers.csv). Details, Grenzen und Links: [Deep-Research-Bericht](deep-research-2026-12-08.md).

| Arbeit | Jahr/Venue | Relevante Erkenntnis | Einsatzstufe |
| --- | --- | --- | --- |
| [PageFlex](https://www.usenix.org/conference/atc25/presentation/yelam) | 2025 ATC | Policy/Mechanism-Trennung via eBPF + `process_madvise`; Forschungs-Kerneländerungen | P0 Architektur |
| [MDK](https://www.usenix.org/conference/osdi26/presentation/patel) | 2026 OSDI | Memory Performance Curves, max Savings unter SLO | P0 Methodik |
| [OBASE](https://www.usenix.org/conference/osdi26/presentation/banakar) | 2026 OSDI | Hotness Fragmentation und Objektplatzierung | P0 Grenze |
| [Hotness Fragmentation Study](https://arxiv.org/abs/2612.02176) | 2026 arXiv | Negativergebnis auf Stock Linux | P0 Benchmark |
| [SOAR/ALTO](https://www.usenix.org/conference/osdi25/presentation/liu) | 2025 OSDI | Memory-Level Parallelism, kritische vs. heiße Seiten | P1 |
| [Chrono](https://github.com/SJTU-DDST/chrono-project) | 2025 EuroSys | timerbasierte Hotness-Klassifikation | P1 |
| [Leap](https://www.usenix.org/conference/atc20/presentation/al-maruf) | 2020 ATC | trendbasiertes Prefetching | P1 |
| [HeMem](https://doi.org/10.1145/3477132.3483550) | 2021 SOSP | HW-Counter-Sampling / Migration | P2 |
| [MEMTIS](https://github.com/cosmoss-jigu/memtis) | 2023 SOSP | Page-Klassifikation und Seitengröße | P2 |
| [TPP](https://arxiv.org/abs/2206.02878) | 2023 ASPLOS | Fast-Tier-Headroom | P1 Idee |
| [NOMAD](https://www.usenix.org/conference/osdi24/presentation/xiang) | 2024 OSDI | Shadowing und Migration | P2 |
| [ScaleSwap](https://www.usenix.org/conference/fast26/presentation/ahn) | 2026 FAST | Swap-Backend-Skalierungsgrenzen | P3 |
| [ZNSwap](https://www.usenix.org/conference/atc22/presentation/bergman) | 2022 ATC | SSD-Swap-Layout und Wear | P3 |
| [Infiniswap](https://www.usenix.org/conference/nsdi17/technical-sessions/presentation/gu) | 2017 NSDI | transparentes Remote-Swap | P3 |
| [Fastswap](https://github.com/clusterfarmem/fastswap) | 2020 EuroSys | RDMA-Swap mit Kernel-Patches | P3 |
| [LightSwap](https://arxiv.org/abs/2107.13848) | 2021 arXiv | eigener Userspace-Faultpfad | Negativvergleich |
| [Eden](https://github.com/eden-farmem/eden) | 2025 NSDI | App-Hints / Userfaultfd | P2 Ideen |
| [AIFM](https://www.usenix.org/conference/osdi20/presentation/ruan) | 2020 OSDI | objektbasierter App-Integrated Memory-Ansatz | Kontrast |
| [virtio-mem](https://conf.researchr.org/details/vee-2021/vee-2021-papers/4/virtio-mem-Paravirtualized-Memory-Hot-Un-Plug) | 2021 VEE | feingranulares Guest-Memory-Hotplug | P2 Host |
| [HyperAlloc](https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/) | 2025 EuroSys | direkte Guest/Hypervisor-Allocator-Koordination | P2 Forschung |
| [VMware ESX Ballooning](https://doi.org/10.1145/844128.844146) | 2002 OSDI | klassische VM-Reclamation-Architektur | Grundlage |
| [TMTS](https://people.ece.ubc.ca/~sasha/TMP/TMTS.pdf) | 2023 ASPLOS | Produktiv-Tiering mit SLO | Industrienachweis |

**Wichtig:** Gewinne aus RDMA, Optane, CXL oder spezialisierten SSDs sind nicht als erwartbarer Effekt in einer gewöhnlichen Linux-VM zu lesen. Für jedes Paper technische Voraussetzungen und reproduzierbare Baselines prüfen.
