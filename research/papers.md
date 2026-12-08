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