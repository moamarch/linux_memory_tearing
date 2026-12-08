# Experiment: Prefetching nach Reclaim

## Baselines
A. Linux-Default-Swap-Readahead bei Standard-`vm.page-cluster`.
B. Identisch, aber `page-cluster` kontrolliert variiert.
C. DAMOS `WILLNEED` bei geeigneten beobachtbaren Regionen und bestätigter Guest-Kernel-Fähigkeit.
D. `process_madvise(MADV_WILLNEED)` unter isoliertem Prozess und adressgenauem Test.
E. Leap-inspirierte Online-Trend-Vorhersage, **nur** wenn validierbare Fault-Traces vorliegen.

## Metriken
Fault-to-service p50/p95/p99, Application-p99, Prefetch-Hit-Rate, nutzlos vorgeladene Bytes, Mehr-IOPS, Host/Guest-CPU, SSD-Writes, Wirksamkeit bei Hotspot-Wechsel.

## Wesentliche Einschränkungen
- Dateibasierter Prefetch (z. B. vmtouch) ist kein universeller Prefetch anonymer Swap-Pages.
- `process_madvise` erfordert Rechte, gültige VMAs und behandelt nicht alle Operationen identisch.
- Wird ein Predictor erst über die Reclaim-Policy trainiert, besteht Datenleck/Overfitting-Risiko: Seeds/Traces trennen.
- Leap berichtet große relative Gewinne für RDMA-Far-Memory; auf lokaler NVMe **nicht vorhergesagt**.

Quellen: [Leap (ATC 2020)](https://www.usenix.org/conference/atc20/presentation/al-maruf), [PageFlex (ATC 2025)](https://www.usenix.org/conference/atc25/presentation/yelam), [Linux vm.page-cluster](https://www.kernel.org/doc/html/v6.14/admin-guide/sysctl/vm.html).
