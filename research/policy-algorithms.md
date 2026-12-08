# Policy-Algorithmen und mögliche Übertragung

| Ansatz | Entscheidungssignal | Ziel | Integration Phase 1 | Risiko |
| --- | --- | --- | --- | --- |
| LRU/MGLRU | Referenzen/Generationen, Refaults | Kernel-Baseline | Ja, unverändert | Reaktiv |
| PSI-Feedback (TMO/Senpai) | Speicherstallzeit | Reclaim-Rate begrenzen | Ja, cgroup | PSI ≠ Anwendungslatenz |
| DAMOS quotas | Alter, Access Frequency, Size, Zielgröße | Cold-aware Reclaim | Ja, wenn Guest-Kernel kompatibel | Quota-Tunings je Kernel prüfen |
| Application-SLO Feedback (MDK-inspiriert) | p99, Throughput, Error Budget | Max Savings unter SLO | Ja, eigener Userspace-Regler | Messrauschen, Verzögerung |
| Hyperbolic caching / LHD | Hit-Dichte pro Age | bessere Eviction-Auswahl | Zunächst Trace-Replay | Per-Page-Eingriff nicht kostenlos |
| LFU/LRU-K/LIRS/LRFU | Historische Referenzen | robustere Page-Wahl | zunächst Offline-Traces | Scan-Overhead, keine einfache native Linux-API |
| Leap-artige Trends | Reihenfolge/Zeit der Refaults | Predictive Prefetch | später | Read Amplification |
| SOAR/ALTO | amortisierte Offcore-Latenz | performancekritische Pages schützen | zunächst Forschungsmodell | Hardware-Counter/NUMA-Abhängigkeit |
| Chrono | Timer-basierte Frequent/Recent-Klassifikation | adaptive Hotness | nur Algorithmus | Forschungs-Kernel-Fork |
| TPP | Fast-Tier-Headroom | künftige Allocations schonen | konzeptionell | DRAM/Swap ≠ CXL |

## Methodischer Vergleich

1. **Mengenregler:** Nur `memory.reclaim` + PSI vs. DAMOS selektiv + PSI.
2. **SLO-Regler:** Zusätzlich p99/Throughput mit Sicherheitsbudget und schnelleren Stopps bei Regression.
3. **Coldness-Regler:** Altersschwelle, Refault-Trend, DAMON-Frequenz und Hotset-Dynamik.
4. **Prefetch-Regler:** Kernel-Swap-Readahead vs. DAMOS WILLNEED vs. Leap-artiges Signal, jeweils echte I/O-Kosten berücksichtigen.

Die Linux-Kernel-Schnittstellen legen keine gleichwertige per-page-Policy-Steuerung wie PageFlex frei; hohe algorithmische Flexibilität darf deshalb nicht als kostenlos verfügbar suggeriert werden.

**Primärquellen:** [MDK](https://www.usenix.org/conference/osdi26/presentation/patel), [PageFlex](https://www.usenix.org/conference/atc25/presentation/yelam), [SOAR/ALTO](https://www.usenix.org/conference/osdi25/presentation/liu), [Chrono Artifact](https://github.com/SJTU-DDST/chrono-project), [DAMOS Design](https://kernel.org/doc/html/v6.19/mm/damon/design.html).
