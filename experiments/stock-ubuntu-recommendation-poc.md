# PoC-Roadmap: Anwendung zweimal unter Ubuntu, Stock vs. Recommendation Tiering

**Status:** Versuchsdesign. Hier wurde **noch keine** Anwendung gestartet, kein Kernel verändert und kein Benchmark ausgeführt.

## Ziel

Gleiche Open-Source-App (identische Binärdatei, identischer Dataset-Snapshot und identische Workload-Seeds) **mit und ohne zuschaltbares Add-on** auf Standard-Ubuntu vergleichen. Kleine App- oder Kernel-Erweiterungen erst testen, wenn die Grenze der Stock-Lösung sichtbar ist.

### Empfohlener erster Kandidat: Memcached

Memcached hat Slab-Klassen und HOT/WARM/COLD/TEMP-LRU-Segmente; Benchmark: [memtier_benchmark](https://github.com/redis/memtier_benchmark). Das sind **logische Objektzustände**; deshalb dürfen wir keine Gleichsetzung `COLD item == ganze COLD page` behaupten. Hook-Adressen/Symbole eines konkreten Builds müssen verifiziert werden.

Alternativen: PostgreSQL (Memory Context + pgbench), Redis (jemalloc-Stats / memtier_benchmark), RocksDB (Cache/Memtable/Index + db_bench). Details im [Forschungsbericht](../research/deep-research-application-recommendations-2026-12-08.md).

## Vergleichsmatrix

| Test | App-Code | Kernel | Controller/Hints | Erkenntnis |
| --- | --- | --- | --- | --- |
| A0 | original | Stock Ubuntu | nichts, MGLRU/zswap | Ausgangsbasis |
| A1 | original | Stock | DAMON/PSI/SLO/cgroup | bestes transparentes Verfahren |
| A2 | original | Stock | eBPF observe-only | Instrumentierungskosten |
| A3 | original | Stock | externes uprobe/Allocator-Adapterprofil | Leistung nichtinvasiver semantischer Ableitung |
| A4 | minimaler SDK-Patch | Stock | explizite Region-/State-Hints | Mehrwert echter App-Kooperation |
| A5 | Plugin/Runtime | Stock | gleiche API, besserer Extension Point | Integrationshürde |
| A6 | reviewed LLM-Patch | Stock | wie A4 | Engineering-Kosten der Automation |
| A7 | Arenen / Allocator-Anpassung | Stock | Hints plus Page-Purity | Effekt der Hotness-Fragmentation |
| A8 | App wie A4–A7 | **kleiner Kernel-Patch** | persistente Region Priority / MM-Hook | messbare Stock-Lücke |
| R | A3–A7 | wie Test | veraltete/falsche/manipulative Hints | Security/SLO/Fallback |

**A1 nicht künstlich schwach konfigurieren:** Kernel MGLRU, DAMON/DAMOS, PSI und zswap mit geeigneten Budgets als faire transparente Referenz.

## Priorisierte Schritte

### Phase 0: Read-only Fähigkeiten prüfen

Auf Test-Ubuntu: `uname -a`, `cat /etc/os-release`, cgroup v2, PSI, zswap, BTF, DAMON sysfs, `/boot/config-$(uname -r)`, Secure-Boot-/Lockdown-Status. Siehe [Capability-Matrix](../research/stock-linux-capability-matrix.md). **Keine** Speichereingriffe.

### Phase 1: Workload baseline

Memcached und `memtier_benchmark` auf Test-VM oder isolierter Testmaschine mit fester Dataset-/ReadWrite-/Concurrency-/Request-Size-Konfiguration, Warm-up, definierter Laufzeit, mehrfachen Wiederholungen und stabilem SLO. Dedizierte systemd-scope/cgroup oder VM. Logs über Host-/Gast-RAM, CPU, Disk, PSI, Refaults, major faults, p99 sammeln.

### Phase 2: Observe-only

eBPF/uprobes nur für ausgesuchte App-internen Symbole (zunächst **keine** extrem hochfrequenten malloc-Aufrufe), optional DAMON/PSI. Attach/Detach reversibel. Eigenen CPU-/Mem-Overhead und Sampling-Loss messen.

### Phase 3: Sichere Aktuation

Zuerst **dedizierte Test-cgroup / VM** mit Watchdog und vorher gesicherten `memory.high/low`-Werten. `process_madvise(MADV_COLD)` nur für bestätigte Page-aligned Regionen; `PAGEOUT` nur mit striktem Byte-/Zeit-/SLO-Budget. Nach SLO-Abweichungen sofort aktive Policy stoppen. Produktionsdienste ausdrücklich ausschließen.

### Phase 4: Externe vs. explizite Semantik

A3 nutzt versionsgebundene uprobe-Adapter; A4 Registrierung und Updates über SDK an realen Cache-Lifecycle-Punkten. **Nicht verwechseln:** bloße Allocator-Trace-Daten enthalten keine Garantie der Reclaim-Sicherheit. Anschließend A5/A6, später ggf. Arenen.

### Phase 5: Nur bei gemessenem Bedarf Kernel-Experiment

Protokollieren, welche wichtigen Hints mangels persistenter positiver Region-Priorität nicht umsetzbar sind, ob mehr Kernel-MM-Hooks/regionbasierte Reclaim-Priorität SLO und RAM-Dichte bei gleichen Kosten verbessern. Erst dann minimalen Kernel-Patch in separater Test-VM evaluieren.

## Metriken und Gates

**Primäre Metrik:** RAM-Bedarf für festes p99- und Throughput-SLO. **Separat messen:** Gast-RSS/Anon/File, tatsächliche physische Host-RAM-Nutzung/Recovery, zswap-Belegung, Swap-Out/-In, NVMe-Writes, PSI memory stall, Refaults, CPU/Overhead, Hint-Events pro Sekunde, pro Hint gelieferte Wirkung. Vergleich nicht auf RSS oder „mehr geswappt“ reduzieren.

Abbruch bei außergewöhnlichen Stalls, CPU-/Swap-Spikes, Verletzung des SLO, inkonsistenten Mapping-Lifetimes. Dokumentierter Rollback: BPF-Link abtrennen, Controller-Reclaim stoppen, cgroup-Grenzen wiederherstellen, Region Registrations verwerfen; bereits verdrängte Pages müssen **nicht** sofort wieder resident sein.

## Konzeptionelles CLI-Ziel – NICHT implementiert

```bash
sudo ./mtctl probe
sudo ./mtctl run --profile memcached -- memcached ...
sudo ./mtctl attach --observe PID
sudo ./mtctl policy enable PID
sudo ./mtctl policy disable PID
sudo ./mtctl detach PID
```

Diese Befehle illustrieren die gewünschte Bedienbarkeit. **Es existiert aktuell kein `mtctl`-Binary** im Repository.

## Quellen

- [Memcached Docs](https://docs.memcached.org/serverguide/performance/)
- [memtier_benchmark](https://github.com/redis/memtier_benchmark)
- [process_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html)
- [DAMON sysfs](https://docs.kernel.org/admin-guide/mm/damon/usage.html)
- [cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html)
