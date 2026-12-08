# Deep Research — Softwarebasiertes Linux Memory Tiering auf Standardhardware

**Stand:** 2026-12-08 · **Typ:** systematische Literatur-/Architektursynthese, keine eigene Messung · **Kontext:** [Projekt-README](../README.md)

## Executive Summary

Das vorhandene Linux-Ökosystem bietet mit cgroups v2, PSI, MGLRU, DAMON/DAMOS, zswap und NVMe-Swap bereits die wesentlichen Speichermechanismen. Unser sinnvoller Beitrag liegt **nicht** darin, einen neuen Swap-Stack oder Page-Fault-Handler zu entwickeln, sondern darin, ein **SLA-geregeltes Control Plane** über vorhandene Mechanismen zu legen.

Die Recherche jenseits der ursprünglichen Kandidaten identifizierte vier zentrale neue Perspektiven:

1. **[PageFlex (ATC 2025)](https://www.usenix.org/conference/atc25/presentation/yelam)** trennt Kernel-Pagingmechanismen von externen eBPF-Policies. Das Paper ist Architekturvorbild, aber seine Forschungs-Kerneländerungen sind **keine** Pflicht für Phase 1. Die Autoren berichten <1 % App-Slowdown gegenüber einer äquivalenten Kernel-Policy, nicht gegenüber unbegrenztem RAM.
2. **[MDK (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/patel)** formuliert die korrekte inverse Zielfunktion: **maximale Memory Savings unter Performance-SLO** statt Performance bei starrem RAM-Limit. Darauf basieren unsere Memory Performance Curves.
3. **[OBASE (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/banakar)** und die [Hotness-Fragmentation-Studie (2026)](https://arxiv.org/abs/2612.02176) zeigen eine fundamentale Grenze: kalte Objekte auf heißen 4-KiB-Seiten bleiben durch Page-Größe zusammen gebunden. Ein intelligenter Reclaimer kann diese Grenze nicht allein lösen.
4. **[SOAR/ALTO (OSDI 2025)](https://www.usenix.org/conference/osdi25/presentation/liu)** zeigt: häufige Zugriffe sind nicht automatisch performancekritisch. Zugriffslatenz und Memory-Level-Parallelism müssen in die Bewertung einfließen.

**Kernentwurf:** Anwendungssignal (p99, Durchsatz) + PSI + Refaults + DAMON-Zugriffsmuster → konservativer Userspace-Regler → `memory.high`, `memory.reclaim` und DAMOS-Reclaim-Quotas; optional später `process_madvise` und Prefetching. MGLRU bleibt als starke Kernel-Baseline aktiv.

## Kriterien und Abgrenzung

- Standard-x86, Linux-VM auf Proxmox/KVM, normaler DRAM plus NVMe; **keine** Spezialhardware oder Kernel-Forks als Eintrittsbedingung.
- Forschungsmodule mit CXL, NVM oder RDMA werden hinsichtlich ihrer **Algorithmen**, nicht als unmittelbare installierbare Lösung betrachtet.
- Anonyme Pages und File-Cache getrennt behandeln: Cache kann teils verworfen werden; anonyme Pages brauchen Kompression/Swap oder andere Rückgewinnungswege.
- Guest-Speicher, Host-QEMU-RSS/PSS und tatsächlich anderweitig zuteilbarer Host-RAM getrennt messen.
- **Keines** der unten genannten Paper-Ergebnisse wurde im Rahmen dieser Recherche selbst reproduziert; alle Zahlen sind **Autorenangaben** unter deren Setup.
- Veröffentlichungsdatum, Quelle, Hardware- und Softwarevoraussetzungen werden in [papers.csv](../sources/papers.csv) dokumentiert. Nicht verifizierte Lizenz-/Commitdetails bleiben ausdrücklich offen.

## Evidenzpyramide: Was ist schon gelöst?

| Frage | Stand der Technik | Forschungsarbeit hier |
| --- | --- | --- |
| Proaktiv RAM auslagern | TMO, Senpai, Linux cgroup + zswap | Reproduktion, keine eigene Erfindung |
| Cold Pages erkennen | MGLRU, DAMON, PageFlex/HeMem/Chrono | Mehrwert zusätzlicher Signale nachweisen |
| Wie viel reclaimen? | PSI/TMO, DAMOS Autotuning, MDK | **Zentrale Chance**: SLO-gesteuerte Regelung |
| Welche Pages verdrängen? | LRU/MGLRU/DAMOS, Score-Policies | Nebenwirkungen von Coldness vs. Kritikalität |
| Was rechtzeitig vorladen? | Swap Readahead, Leap, DAMOS WILLNEED | **Zweite Forschungsstufe** |
| Warum bleibt Speicher resident? | OBASE, Hotness Fragmentation | Limit experimentell quantifizieren |
| Guest-RAM in Host-RAM umwandeln | virtio-balloon, FPR, virtio-mem | **Dritte Forschungsstufe**: Mehr-VM-Koordination |
| Eigene Userspace-Fault-Pipeline? | PageFlex zeigt hohe userfaultfd-Overheads | Phase 1 **nicht sinnvoll** |
| SSD/Swap grenzenlos skalieren? | ScaleSwap, ZNSwap | SSD-IO/Wear als Kosten-Nebenbedingung |

## Wichtigste Paper-Familien

### A. Direkt nutzbare Ausgangspunkte

- **TMO (ASPLOS 2022)**: PSI-reguliertes Reclaim + zswap/SSD, Meta berichtet 20–32 % weniger Bedarf in bestimmten Produktivdeployments; **nicht** allgemeingültiger Faktor. [Originalpaper](https://www.cs.cmu.edu/~dskarlat/publications/tmo_asplos22.pdf)
- **PageFlex (ATC 2025)**: eBPF-Policy und `process_madvise`, Batching der Maßnahmen, Kernel bleibt für Faults/Swap zuständig. Für vollständige Reproduktion Kerneländerungen erforderlich. [Paper](https://www.usenix.org/conference/atc25/presentation/yelam)
- **MDK (OSDI 2026)**: Memory Performance Curves, Performance-SLO als harte Nebenbedingung, berichtet bis 10 % höhere durchschnittliche Einsparung gegenüber untersuchten SOTA-Policies. [Paper](https://www.usenix.org/conference/osdi26/presentation/patel)
- **DAMOS quota goals**: aktuelle Dokumentation beschreibt PSI-basierte sowie nutzerdefinierte Feedbackmetriken; auf dem tatsächlich installierten Guest-Kernel zunächst Capability-Check! [Kernel-Dokumentation](https://kernel.org/doc/html/v6.19/mm/damon/design.html)

### B. Klassifikationsgüte und Grenzen

- **Chrono (EuroSys 2025)**: timerbasierte Hotness-Klassifikation und flexible Migration; Forschungs-Kernel-Fork. [Code](https://github.com/SJTU-DDST/chrono-project)
- **SOAR/ALTO (OSDI 2025)**: amortisierte Offcore-Latenz statt reiner Frequenz. Nicht unbesehen von CXL-/NUMA-Tiers auf Swap übertragbar. [Paper](https://www.usenix.org/conference/osdi25/presentation/liu), [Code](https://github.com/MoatLab/SoarAlto)
- **OBASE (OSDI 2026)**: Hotness-Fragmentation innerhalb von Pages; App-/Allocator-Eingriff nötig. Autoren berichten 2–4× bessere Page-Ausnutzung, bis zu 70 % weniger Footprint in untersuchten Szenarien bei 2–5 % Overhead. [Paper](https://www.usenix.org/conference/osdi26/presentation/banakar), [Code](https://github.com/WiscADSL/obase)
- **HeMem (SOSP 2021)**: HW-Counter-Sampling, NVM; telemetry-seitig interessant, aber hoher Integrationsaufwand. [Paper](https://doi.org/10.1145/3477132.3483550)
- **MEMTIS (SOSP 2023)**: dynamische Klassifikation + Page-Größe; Forschungs-Patches und heterogene Speicher. [Artifact](https://github.com/cosmoss-jigu/memtis)
- **TPP (ASPLOS 2023)**, **NOMAD (OSDI 2024)**: Headroom und Transaktionsmigration; nur algorithmische Inspiration für DRAM/Swap. [TPP](https://arxiv.org/abs/2206.02878), [NOMAD](https://www.usenix.org/conference/osdi24/presentation/xiang)

### C. Prefetch, Auslagerungsbackend und Alternative Designs

- **Leap (ATC 2020)**: trendbasiertes Remote-Memory-Prefetch; hohe relative Verbesserungen in RDMA-Setups, nicht direkt auf NVMe übertragbar. [Paper](https://www.usenix.org/conference/atc20/presentation/al-maruf)
- **Swap VMA-based Readahead**: Linux bereits integriert; `vm.page-cluster` ist eine wichtige Kontrollvariable. [Kernel-Dokumentation](https://www.kernel.org/doc/html/v6.14/admin-guide/sysctl/vm.html)
- **ScaleSwap (FAST 2026)** und **ZNSwap (ATC 2022)** demonstrieren Skalierungs- bzw. Wear-/Layout-Grenzen, aber setzen Multi-NVMe-Arrays oder ZNS-Hardware voraus. [ScaleSwap](https://www.usenix.org/conference/fast26/presentation/ahn), [ZNSwap](https://www.usenix.org/conference/atc22/presentation/bergman)
- **Infiniswap (NSDI 2017)**, **Fastswap (EuroSys 2020)**, **LightSwap (2021)**, **Eden (NSDI 2025)**, **AIFM (OSDI 2020)**: wertvolle Vergleichssysteme, aber Remote-Memory-/Runtime-/Kernel-Eingriffe und daher **keine Phase-1-Basis**. Weitere Details [Paper-Matrix](../sources/papers.csv).

### D. Virtualisierung

- **virtio-balloon / Free Page Reporting**: Kernel-/Hypervisor-Kooperation zur echten Freigabe auf Host-Seite. [Dokumentation](https://docs.kernel.org/mm/free_page_reporting.html)
- **virtio-mem (VEE 2021)**: feineres Memory Hot(Un)Plug, laut Paper bis etwa 4 MiB Granularität auf x86-64; konkrete Proxmox-/QEMU-Integration separat prüfen. [Paper](https://conf.researchr.org/details/vee-2021/vee-2021-papers/4/virtio-mem-Paravirtualized-Memory-Hot-Un-Plug)
- **HyperAlloc (EuroSys 2025)**: direkte Hypervisor-Kooperation mit Guest Page Allocator; Autoren berichten erheblich schnelleres VM-Shrinking als ballooning/virtio-mem, benötigt aber tiefgreifende Änderungen. [Paper/Artifact](https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/)

## Zwei entscheidende Designregeln

**Keine Userspace-Fault-Pipeline in Phase 1.** Ein synchroner `userfaultfd`-Pfad kann gerade bei komprimiertem RAM unverhältnismäßig teuer werden. PageFlex berichtete im Vergleich eines einfachen Zero-Faults rund 1,2 µs (Kernel) zu 5,6 µs (userfaultfd); nicht als generellen Hardwarewert missverstehen.

**Kein reines Coldness-Signal als Performanceziel.** PSI misst Stalls, Refaults zählen Fehlentscheidungen, aber nur **Anwendungs-p99 / Durchsatz** zeigen den tatsächlichen SLO-Schaden. SOAR/ALTO beweist, dass Hotness kein vollwertiger Ersatz für Kritikalität ist.

## Arbeitshypothesen (explizit unbewiesen)

1. Eine **SLO-gebundene Mehrsignal-Policy** (p99/Throughput + PSI + Refaults + DAMON) erzielt mehr RAM-Einsparung als MGLRU, DAMON_RECLAIM-PSI-Autotune und ein Senpai/TMO-artiger Regler — bei gleichem SLO und SSD-Write-Budget.
2. **Adaptives Prefetching** reduziert p99-Swap-Fault-Kosten gegenüber Linux-Readahead bei wechselnden Hotspots; der Zusatznutzen muss gegen unnötige Prefetch-I/O geprüft werden.
3. **Guest-reclaim + virtio-balloon/FPR/virtio-mem** macht einen Teil des Guest-Savings tatsächlich für andere VMs verfügbar, ohne Doppel-Paging oder verletzte SLOs.

Alle drei können durch starke Baselines falsifiziert werden. Kein eigener Daemon wird entwickelt, bevor ein nachweisbarer Abstand zur besten vorhandenen Konfiguration vorliegt.

## Lesepfad und nächster Schritt

1. [papers.csv](../sources/papers.csv): Literaturmatrix mit Hardware-/Integrationshürden.
2. [projects.csv](../sources/projects.csv): Repos, Lizenz-/Artifact-Prüfstatus.
3. [policy-algorithms.md](policy-algorithms.md), [negative-results.md](negative-results.md).
4. [feedback-loop.md](../architecture/feedback-loop.md), [actuator-selection.md](../architecture/actuator-selection.md).
5. [baseline-matrix.md](../experiments/baseline-matrix.md) und [memory-performance-curves.md](../experiments/memory-performance-curves.md).
6. [host-return.md](../experiments/host-return.md) nach Guest-Nachweis.

**Quelle:** Deep Research vom 08.12.2026 auf Grundlage der verlinkten Originalarbeiten, Kernel-Dokumentation und öffentlichen Artifacts. Keine eigenen Benchmarks und keine Reproduktionsbestätigung.
