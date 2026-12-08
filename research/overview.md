# Forschungslage: Adaptive Software-Memory-Tiering

## Ziel
Bestehende Linux-Kernelfunktionen über eine adaptive Userspace-Policy kombinieren, um den nötigen physischen DRAM pro Workload bei vorgegebenen Performancezielen zu reduzieren.

## Reife Ansätze
- **Meta TMO:** großflächiger Praxisnachweis proaktiver Speicher-Auslagerung; Ergebnis ist workloadabhängig.
- **PSI + cgroups:** Grundbausteine für einen anwendungsbezogenen Regler.
- **MGLRU:** optimierte Auswahl verdrängbarer Pages als wichtiger Referenzzustand.
- **DAMON/DAMOS:** Heatmaps, Alters-/Zugriffsmuster, selektive Reclaim-Policies.
- **zswap/zram + NVMe:** kostenoptimierte Speicherhierarchie mit Kompressions- und Flash-Tier.

## Offene Forschung
1. Wieviel zusätzlich zu gut konfiguriertem Standard-Linux bringt adaptive Policy-Kombination?
2. Wie lassen sich p99-Latenzen bei Cold-Page-Faults kontrollieren?
3. Wann lohnt proaktives Reclaim und wann entstehen unnötige SSD-Writes?
4. Wie geht die Policy mit einem plötzlich verschobenen Hotspot um?
5. Wie wird im Proxmox/KVM-Kontext der im Gast eingesparte Speicher tatsächlich für andere Gäste verfügbar?

## Methodische Fallen
- Dateicache und anonymer Speicher sind verschieden.
- Swap-In kostet Latenz; Page-Fault-basierter Speicher ist nicht CXL.mem.
- Der Hypervisor kann den Gast-Swap auf physischem Host-RAM zwischenspeichern.
- Benchmarks ohne CPU-/IO-Auslastung und p99-Metrik überbewerten einfache Cache-Strategien.
- Weniger Guest-RAM-Belegung bedeutet nicht automatisch geringere Host-Allokation.

## Priorität
Erst TMO, DAMO, Senpai, MGLRU und zswap gründlich benchmarken; erst dann eigenen Regler entwickeln.
---

## Erkenntnisse der Deep Research vom 08.12.2026

Der vollständige [Forschungsbericht](deep-research-2026-12-08.md) erweitert den bisherigen Seed um 2025/2026er Arbeiten und historische Grundlagen. Am wichtigsten:

1. **PageFlex:** eine externe Paging-Policy ist architektonisch sinnvoll, aber vollständige Per-Page-eBPF-Flexibilität braucht dort Forschungs-Kernel-Erweiterungen.
2. **MDK:** die primäre Zielfunktion ist **maximale Memory Savings unter Anwendungs-SLO**, nicht isoliert möglichst wenig `memory.current`.
3. **DAMOS:** native Quotas, PSI-Autotune und neuere Feedback-Ziele vor eigener Reglerentwicklung testen.
4. **OBASE/Hotness Fragmentation:** Page-Größe begrenzt Reclaim bei gemischten Hot/Cold-Objekten fundamental.
5. **SOAR/ALTO:** Hotness ist nicht mit Performancekritikalität gleichzusetzen.
6. **Leap/Swap Readahead:** Prefetch kann wichtig sein, darf aber Read Amplification nicht verbergen.
7. **Virtio/FPR/virtio-mem:** Host-RAM-Freigabe benötigt eine zweite, separat beweispflichtige Stufe.

Die neue Struktur enthält [26 Paper-Einträge](../sources/papers.csv), [13 OSS-/Artifact-Einträge](../sources/projects.csv), [starke Benchmarks](../experiments/baseline-matrix.md) und [negative Ergebnisse](negative-results.md). Paper-Zahlen sind Autorenangaben; keine Resultate selbst reproduziert.
