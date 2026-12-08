# Negative Resultate und strukturelle Grenzen

## 1. Hotness Fragmentation
Hot Objects und kalte Objects teilen häufig dieselben 4-KiB-Pages. Der Kernel kann keine Teil-Page auslagern: Es entsteht ein nicht sinnvoll reclaimbarer Rest trotz vieler kalter Bytes. Test: identisches Hotset einmal kompakt, einmal zufällig verteilt. **Nicht** durch immer aggressiveren Reclaim kompensieren.

- [OBASE (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/banakar)
- [Experimental Study (2026, arXiv)](https://arxiv.org/abs/2612.02176)

## 2. Refault-Stürme und Thrashing
Mehr Pageout kann sofort wiederkehrende Major Faults und p99-Spikes verursachen. Entscheidend ist *SLA-konformes* Maximum, nicht kumulative GiB pageout. Sobald Refault/PSI stark steigt ohne zusätzlichen Netto-Gewinn: Stop/Rollback.

## 3. Userfaultfd-Overhead
Die Auslagerung des synchronen Faultpfads in Userspace kann erhebliche Context-Switch- und Scheduling-Kosten verursachen. PageFlex trennt deshalb Policy und Mechanik. **Keine eigene Fault-Pipeline in Phase 1**. [Paper](https://www.usenix.org/conference/atc25/presentation/yelam)

## 4. Hot != kritisch
SOAR/ALTO zeigt, dass Frequenz allein nicht den Performanceeinfluss einer Page beschreibt. Memory-Level Parallelism kann Fault-Kosten überdecken oder verstärken. [Paper](https://www.usenix.org/conference/osdi25/presentation/liu)

## 5. zswap ist weiterhin RAM
Ein komprimierter Swap-Pool verbraucht physisches RAM und CPU-Zeit. Ein großer Pool kann den Gewinn überkompensieren; schlecht komprimierbare Daten verursachen I/O. Immer Pool-Bytes, Compression Ratio und CPU mitmessen.

## 6. SSD Writes und Wear
Wiederholte Demotion/Promotion, Flushes, GC und Write Amplification verursachen reale Kosten. HeMem, ScaleSwap und ZNSwap beleuchten unterschiedliche Limits; deren Spezialhardware-Resultate sind **nicht** direkte NVMe-VM-Prognosen.

## 7. Virtuelle Erfolgsmeldungen
Geringeres Guest-RSS, Guest-Swap oder `memory.current` implizieren nicht, dass Host-QEMU weniger RAM belegt. Host-Page-Cache/ZFS ARC kann ausgelagerten Guest-Speicher sofort wieder cachen. Nur Host-Metriken plus zweiter VM / tatsächliche Neuzuteilung belegen Konsolidierung.

## 8. Unterlegene Baselines
Ein Agent, der gegen ein schlecht eingestelltes Linux gewinnt, beweist wenig. DAMON_RECLAIM mit PSI-Autotune, MGLRU und sorgfältig getuntes zswap/Swap gehören zwingend zu den Baselines.

## 9. Forschungs-Kernel und Hardwarehürden
PageFlex, MEMTIS, Chrono, NOMAD, HyperAlloc und andere können Patches, Spezialgeräte oder Runtime-Anpassungen erfordern; Architekturideen sind übertragbar, veröffentlichte Performancewerte nicht.

## 10. Messtechnische Stolpersteine
- Wenige p99-Samples, wechselnde Hotsets, nicht stabilisierte SSD-Queues
- ZFS ARC-/Host-Swap-Verfälschung, Benchmark-Disk-I/O vs. Swap-I/O
- asymmetrisches Warmup, CPU-Steal, THP/NUMA-Konfiguration
- versehentlich parallel laufende Regler (DAMOS + Senpai + eigener Agent)
- vermeintlicher Speichervorteil durch Caching-/Allocator-Tricks statt nutzbarer Host-Kapazität

**Gegenmaßnahme:** [reproducibility.md](../experiments/reproducibility.md), klare Experiment-Abbrüche, ein Aktuator zur Zeit, unabhängige Wiederholungen.
