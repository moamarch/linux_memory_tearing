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