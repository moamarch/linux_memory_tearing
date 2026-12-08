# Deep Research — Recommendation-based Application-Aware Memory Tiering

**Stand:** 8. Dezember 2026  
**Herkunft:** Strukturierte Übernahme der am 08.12.2026 abgeschlossenen Deep Research zu offenen semantischen Memory-Empfehlungen und Linux-Andockstellen. Die vorliegende Repository-Fassung ist eine **redaktionell gegliederte Synthese**, kein wortgetreuer Export des ursprünglichen Langberichts. Links sind öffentlich nachprüfbare Primärquellen; Benchmarks aus Papers sind keine eigenen Messergebnisse.  
**Status:** Recherche und Architekturhypothesen; **kein implementierter PoC, kein eigener Benchmark**.

## Executive Summary

Die Kernidee ist eine **offene, optionale, hardwareunabhängige Recommendation-Schnittstelle**, auf der Anwendungen semantische Informationen über Datenregionen melden (Priorität, erwartete nächste Nutzung, Lebensdauer, Rekonstruierbarkeit). Ein zentraler Controller kombiniert diese *unverbindlichen* Hints mit Kernel-Telemetrie (PSI, DAMON, Refaults, cgroups, MGLRU) und Anwendungs-SLOs. Unveränderte Apps laufen weiter. Ein LLM ist ausschließlich ein **einmaliges Entwicklungswerkzeug** für Codeanalyse/Instrumentierung, **nicht** Teil der Runtime.

**Hauptbefund:** Ein wissenschaftlich sinnvoller PoC mit normalem Ubuntu-/Mainline-Kernel ist möglich, weil Beobachtung, prozessbezogene Aktuation und cgroup-Reclaim bereits existieren. Nicht vorhanden ist nach untersuchter Dokumentation eine **allgemeine persistente positive/negative, semantisch ausgedrückte per-region Reclaim-/Residency-Priorität**, die der Kernel überall beim Reclaim automatisch berücksichtigt. Diese Lücke könnte eine spätere kleine Kernel-ABI rechtfertigen, aber **erst nach Messung**.

**Empfohlener Stack:** Recommendation SDK/optionales USDT → lokaler Userspace-Controller; eBPF/uprobes als Adapter für existierende, unveränderte Programme; PSI/cgroup v2 und DAMON zur Überprüfung; `process_madvise(MADV_COLD/PAGEOUT)`, cgroups und optional DAMOS als Stock-Linux-Aktuatoren. DRAM + zswap + NVMe-Swap reichen als Versuchshardware.

**Wichtigste Unterscheidung:** Das Beobachten eines malloc-Aufrufs durch eBPF verrät **nicht**, ob Daten semantisch unwichtig sind. Ein Add-on kann nur dort echte Application Semantics rekonstruieren, wo vorhandene, versionsstabile Funktionen/Plugins/Allocator-Klassen hinreichend aussagekräftig sind.

## 1. Forschungsfrage und Neuheitsgrad

> Wie viel **zusätzliche tatsächliche DRAM-Effizienz bei identischem SLO** liefern semantische, freiwillige App-Hints gegenüber einem **starken** transparenten Linux/DAMON/PSI-/MGLRU-Tiering-Controller?

Application-directed Prefetch/Release ist historisch lange bekannt, siehe [OSDI '96, Mowry et al.](https://static.usenix.org/publications/library/proceedings/osdi96/full_papers/mowry/index.html) und [OSDI 2000, Demke Brown et al.](https://www.usenix.org/legacy/event/osdi00/full_papers/demkebrown/demkebrown.pdf). `madvise()` und `posix_fadvise()` sind etablierte Advice-Schnittstellen. AIFM, Eden, ExtMem, PageFlex, OBASE sowie transparente Verfahren wie TMO/Senpai/DAMON adressieren Teilprobleme. **Neu ist nicht das App-Wissen an sich**; die mögliche Innovation liegt in einer **generischen interoperablen semantischen Sprache** mit optionalen SDKs/Add-ons, no-op-Fallback, austauschbaren Linux-Backends und überprüfbarem Zusatznutzen. Dies ist eine Literatur-Synthese, **keine umfassende Neuheits-/Patentprüfung**.

Eine neue Kernel-API wäre **verfrüht**. Zuerst muss die Interoperabilitätsschicht als Userspace-Protokoll bewiesen werden.

## 2. Die vier technisch verschiedenen Ebenen

1. **Beobachtung:** PSI, cgroup memory.stat/events/pressure, DAMON/DAMOS, MGLRU, eBPF Tracepoints/uprobes/USDT, Refault-/Swap-Metriken. Bereits weitgehend verfügbar.
2. **Semantik:** App-Hints aus SDK, Plugin, Runtime, Allocator-Arena oder externem uprobe-Adapter. Stock Linux hat **keine universelle bestehende Semantik-ABI** für beliebige User-Objekte.
3. **Zuordnung:** Region-Registry mit Prozessidentität, virtueller Adresse+Länge oder Arena/Scope, Generation, TTL, Umgang mit `munmap`, `realloc`, `fork`, `exec`, GC und Shared Mappings. Häufig die eigentliche Schwierigkeit.
4. **Aktuation:** `madvise`, `process_madvise`, cgroup `memory.high/low/reclaim`, DAMOS; später ggf. kleine Kernel-Erweiterung. `MADV_COLD` ist **keine** harte Auslagerungsgarantie, `MADV_PAGEOUT` ein proaktiver Reclaim-Versuch, `MADV_WILLNEED` kein permanenter Schutz.

### Asymmetrie bestehender Advice-APIs

Linux kann bereits gut ausdrücken: *Diese Region darf bevorzugt reclaimt werden* (`MADV_COLD`/`PAGEOUT`). Schwächer ist: *Diese konkrete Region soll dauerhaft gegenüber einer anderen bevorzugt resident bleiben*. `memory.low/min` schützt eine **cgroup**, nicht jede Teilregion. `mlock` ist eine harte Sondermaßnahme, keine faire skalierbare abgestufte Recommendation.

`MADV_FREE` und `MADV_DONTNEED` sind **keine** Übersetzung eines simplen `COLD`-/`RECLAIM_PREFERRED`-Hints: sie können Inhalte für die Anwendung verwerfen oder verändern. Ein expliziter Discard-/Recompute-Vertrag muss separat sein.

File-backed Page Cache kann teilweise andere Aktuatoren erhalten (`posix_fadvise`); deswegen dürfen öffentliche Hint-Begriffe nicht einfach die Namen aktueller Linux-Syscalls spiegeln.

Primärquellen: [madvise(2)](https://man7.org/linux/man-pages/man2/madvise.2.html), [process_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html), [posix_fadvise(2)](https://www.man7.org/linux/man-pages/man2/posix_fadvise.2.html), [cgroups v2](https://docs.kernel.org/admin-guide/cgroup-v2.html).

## 3. eBPF als Adapter – nicht als derzeitiger universeller Paging-Controller

**Bereits nutzbar:** Uprobes/uretprobes können Funktionen laufender Prozesse beobachten; USDT stellt explizit angebotene User-Probes bereit; libbpf CO-RE/BTF und Ring Buffer helfen bei portabler und effizienter Instrumentierung. Ein Agent könnte z. B. Cache- oder LRU-Transitions und Allokationsbereiche aus einer **konkreten App-Version** ableiten. Keine Neukompilierung erforderlich, sofern Binärsymbole/Offsets und ABI hinreichend zuverlässig sind.

**Grenze:** Ein uprobe auf `malloc` kennt die Lebensdauer und Bedeutung des Objekts nicht. Auch uprobes auf interne Funktionen sind build-/ABI-abhängig (Inlining, LTO, stripped binaries, alternative Allocators). Das ist eine **Kompatibilitätsstrategie**, kein universeller semantischer Standard.

**Kernel-Reclaim per eBPF:** [PageFlex, ATC '25](https://www.usenix.org/conference/atc25/presentation/yelam) kombiniert eBPF mit *zusätzlichen Kernel-Hooks*; damit wird seine tiefe Paging-Steuerung **nicht automatisch von Stock Ubuntu angeboten**. 2026er Entwürfe für MM BPF `struct_ops` und proactive reclaim sind [als RFC/Patchserie dokumentiert](https://prodcs.lwn.net/Articles/1074479/) sowie [in der Upstream-Diskussion](https://lwn.net/Articles/1072538/), müssen aber vor jeder Implementierung auf Merge-Status geprüft werden.

Präferenz: **eBPF = Observability und Adapter**, **Userspace = Policy und Arbitration**, **bestehende Linux-MM-ABIs = Aktuation**. Erst bei einem gemessenen funktionalen Engpass neue Kernel-Hooks erwägen.

Quellen: [Kernel uprobe tracing](https://docs.kernel.org/trace/uprobetracer.html), [libbpf Overview](https://docs.kernel.org/next/bpf/libbpf/libbpf_overview.html), [libbpf Attach API](https://libbpf.readthedocs.io/en/latest/api.html), [BPF Ringbuf](https://docs.kernel.org/6.6/bpf/ringbuf.html).

## 4. Stock-Linux-Aktuatoren und Feedback

| Mechanismus | Bedeutung | Sicherheits-/Qualitätsgrenze |
| --- | --- | --- |
| `process_madvise` + pidfd | Controller kann geeigneten Advice für virtuelle Fremdprozess-Regionen abgeben | Ziel-Adressbereich muss bekannt und noch gültig sein; `CAP_SYS_NICE` und Zugriffskontrolle nach Manpage; Flags nicht uneingeschränkt verfügbar |
| `MADV_COLD` / `MADV_PAGEOUT` | Reclaim-Präferenz bzw. proaktives Pageout für Region | wirkt pagebasiert; gemischte Hot/Cold-Pages limitieren Einsparung |
| `MADV_WILLNEED` | erwartete Wiederverwendung ankündigen | keine persistente Reclaim-Protection; tatsächlicher Effekt messen |
| cgroup `memory.high` | kontrollierter Druck/Throttling pro Workload | kann p99 verschlechtern; nur in isolierter Testgruppe |
| cgroup `memory.low/min` | gestufte/stärkere Best-Effort- bzw. Hard-Protection | cgroup-Ebene, nicht Subregion |
| cgroup `memory.reclaim` | proaktiver Reclaim eines Workloads | keine Kenntnis einzelner Objekttypen |
| DAMON/DAMOS | Zugriffs- und Reclaim-Policy mit Quotas/Goals | genaue sysfs-Features version-/CONFIG-abhängig |
| PSI/Refaults/SLO | Stall-/Performance-Feedback zur Hint-Verifikation | keine vollständige semantische Ground Truth |
| MGLRU + zswap + NVMe | starke transparente Baseline / komprimierter RAM-Cache vor Swap | tatsächlicher RAM-Gewinn und I/O-Kosten separat messen |

Quellen: [DAMON Usage](https://docs.kernel.org/admin-guide/mm/damon/usage.html), [MGLRU](https://docs.kernel.org/admin-guide/mm/multigen_lru.html), [zswap](https://docs.kernel.org/admin-guide/mm/zswap.html), [pidfd_open(2)](https://man7.org/linux/man-pages/man2/pidfd_open.2.html).

## 5. Linux-/Ubuntu-Verfügbarkeit und Sicherheitsrealität

**Ubuntu 24.04 LTS GA:** Linux 6.8. **Ubuntu 24.04.5 HWE und Ubuntu 26.04 LTS:** Linux 7.0 gemäß Canonical-Dokumentation zum Recherchezeitpunkt. Verschiedene Flavors, Updates und Kernel-Konfigurationen können unterschiedliche Features haben; **Feature Detection ist verbindlich**. Siehe [Ubuntu Kernel Lifecycle](https://ubuntu.com/kernel/lifecycle) und [HWE Referenz](https://ubuntu.com/kernel/docs/reference/hwe-kernels/).

Ein vollständiger Feature-/Permission-Test ist essenziell. Ubuntu Secure Boot/Lockdown, AppArmor, `kernel.unprivileged_bpf_disabled`, BTF/CO-RE-Verfügbarkeit und erforderliche Caps entscheiden mit. Für eine Fremdprozess-Aktuation ist ein **privilegierter lokaler System-Agent** realistischer und sicherer als eBPF-Privilegien für jede Application. Siehe [Ubuntu Kernel Security](https://documentation.ubuntu.com/security/security-features/kernel-protections/).

Die konkrete Matrix liegt in [stock-linux-capability-matrix.md](stock-linux-capability-matrix.md). Keine Zeile garantiert alle Funktionen allein anhand einer Versionsnummer.

## 6. Offene API: Semantik ≠ Tier-Placement

Die öffentliche API sollte **nicht** `DRAM`, `CXL`, `NVMe` oder `MADV_PAGEOUT` exponieren. Stattdessen:

- **Region-Lifecycle:** `register`, `update`, `unregister`; wahlweise Pointer+Länge, Arena oder Scope; `semantic_id` für logische Klassen.
- **Kritikalität:** z. B. BACKGROUND, COLD, NORMAL, HOT, CRITICAL — **soft hints**, keine garantierten Residency-Locks.
- **Orthogonale Eigenschaften:** voraussichtliche Wiederverwendung, Latenzbudget, erwartete Lebensdauer, Streaming, Confidence.
- **Rekonstruktion/Discard:** Rekonstruierbarkeit als semantischer Hinweis, echter Discard nur mit **eigenständigem strengem Vertrag**.
- **Robustheit:** API-/ABI-Version, No-op bei fehlendem Controller, TTL und Region-Generationen, Capability Negotiation, begrenzte Hint-Rate, kein sensibler Payload.
- **Fairness:** Controller validiert Hints gegen PSI, DAMON, Refaults und SLO und begrenzt pauschal gemeldete `CRITICAL`-Klassen durch cgroup-Budgets.

Transport kann ein Unix-Domain-Socket oder Shared-Memory-Ring sein. **USDT ist eine optionale kompatible Darstellung derselben Events**, nicht das alleinige Format. LLM-Vorschläge benötigen Tests/Review, keine Live-LLM-Entscheidungen.

Konkrete Designskizze: [minimum-recommendation-abi.md](../architecture/minimum-recommendation-abi.md).

## 7. Add-on-Integration: fünf Wege, keine Pflichtstufen

1. **Keine App-Änderung:** PSI, cgroups, DAMON; eBPF beobachtet Allocations-/Cache-Events. Semantik begrenzt.
2. **Externes profilspezifisches Add-on:** Versionsgebundene uprobes/USDT-/Allocator-Adapter; kein Fork, aber weniger Stabilität.
3. **Freiwilliges Plugin/Runtime-Integration:** vorhandene Extension Points können semantische Events liefern, je nach Anwendung.
4. **Kleines natives SDK:** wenige Markierungen an wichtigen Allocator-/Cache-/Lifecycle-Übergängen, idealerweise No-op ohne Agent.
5. **Separate Arenen/Memory-Pools:** Hot/Cold-Objekte auf verschiedene Pages verteilen; Aufwand höher, potenziell nützlich bei Fragmentierung.

**Nicht garantieren:** Für jede Closed-Source-Binary ein semantisches Add-on ohne Codeänderung. Java/.NET/Go mit Moving GC benötigen meist Runtime-/Arena-Level, nicht dauerhaftes Pointer-Tracking. Shared Pages, THP, `munmap/mremap`, fork/exec und Adress-Reuse verlangen konservative Behandlung.

## 8. Konkrete Open-Source-Kandidaten

- **Memcached (Prio 1):** HOT/WARM/COLD/TEMP LRU, Slab-Allocator, optional extstore; [Memcached Performance](https://docs.memcached.org/serverguide/performance/) / [Flash Storage](https://docs.memcached.org/features/flashstorage/). Benchmark: [memtier_benchmark](https://github.com/redis/memtier_benchmark). Uprobes an konkreten internen LRU-/Slab-Symbolen **erst gegen exakten Build prüfen**; die LRU-Klasse eines *Objekts* bedeutet nicht automatisch, dass dessen gesamte Slab-Page gefahrlos ausgelagert werden kann.
- **PostgreSQL:** Memory Contexts und Shared Buffers, `pgbench`; [pgbench](https://www.postgresql.org/docs/current/pgbench.html), [Resource Consumption](https://www.postgresql.org/docs/current/runtime-config-resource.html). Externer Adapter sieht Context-Lifecycle nur teilweise, Extension-/Patch kann reichere Semantik geben.
- **Redis:** jemalloc-Metriken, `redis-benchmark`, `memtier_benchmark`; [Redis Benchmarks](https://redis.io/docs/latest/management/optimization/benchmarks/). `LD_PRELOAD`-Interposition nicht voraussetzen.
- **RocksDB:** Memtables, Block Cache, Index/Filters, `db_bench`; [Memory Usage](https://github.com/facebook/rocksdb/wiki/Memory-usage-in-RocksDB). Besonders geeignet für Arena/native Evaluation.

Für explizite A/B-Vergleichsgruppen und Sicherheit siehe [PoC-Plan](../experiments/stock-ubuntu-recommendation-poc.md).

## 9. Alternative Systeme und Konsequenzen

- [AIFM (OSDI 2020)](https://www.usenix.org/conference/osdi20/presentation/ruan): tiefe Object-/Pointer-Integration; hohe App-Adoptionskosten.
- [TMO (ASPLOS 2022)](https://doi.org/10.1145/3503222.3507731) / [Senpai](https://github.com/facebookincubator/senpai): starke **transparente** Baselines, dürfen nicht übersprungen werden.
- [ExtMem (ATC 2024)](https://www.usenix.org/conference/atc24/presentation/jalalian): Userspace-Memory-Management mit kleiner Kernel-Erweiterung und Syscall-Interception; interessanter späterer Pfad.
- [Eden (NSDI 2025)](https://www.usenix.org/conference/nsdi25/presentation/yelam): wenige gezielte Software-Hints; die Autoren berichten im eigenen Far-Memory-Setup Performance nahe AIFM bei ungefähr hundertfach weniger Codeänderungen — **nicht** direkt auf normalen Swap übertragbar.
- [PageFlex (ATC 2025)](https://www.usenix.org/conference/atc25/presentation/yelam): tief programmierbare Paging-Policy per eBPF **mit Kerneländerungen**.
- [OBASE (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/banakar) / [Implementierung](https://github.com/WiscADSL/obase): semantische Hot/Cold-Objekt-Trennung verbessert Page-Purity; mögliche Ergänzung unserer API, nicht Pflicht.
- [M2T (IEEE 2025)](https://ieeexplore.ieee.org/abstract/document/11168267): semantische Datenplatzierung via Custom Allocator; publizierte Gewinne sind workload-/hardwaregebunden.
- [memkind/libmemtier](https://github.com/memkind/memkind/blob/master/doc/libmemtier.7.md): historische `LD_PRELOAD`-Tiering-Interposition; [Repository archiviert](https://github.com/memkind/memkind) (2024). Modernen [UMF](https://github.com/oneapi-src/unified-memory-framework) und [jemalloc Arenas](https://jemalloc.net/jemalloc.3.html) als weiterentwickelbare Pool-Konzeptionen prüfen.
- [DAMO](https://github.com/damonitor/damo): bestehendes Tool, nicht zwingend eigene Monitoring-Infrastruktur neu bauen.

Strukturierte Matrix: [application-aware-literature-matrix.csv](../sources/application-aware-literature-matrix.csv).

## 10. Empfehlenswerte Eskalation jenseits Stock Linux

| Stufe | Erweiterung | Kosten/Risiko | Abbruch-/Entscheidungsbedingung |
| --- | --- | --- | --- |
| E0 | Rein lesender Agent mit eBPF/PSI/DAMON | niedrig–mittel | nur wenn Mess-/Attach-Overhead tragbar |
| E1 | Userspace-Controller + `process_madvise`/cgroup + SDK | mittel | erste testbare semantische SLO-Verbesserung |
| E2 | Plugins, Allocator-Wrapper, separate Arenen | mittel | wenn fehlende Region-Semantik oder Page-Hotness-Fragmentation limitiert |
| E3 | **Kleine Kernel-ABI** für persistente advisory per-region Reclaim-/Residency-Priorität bzw. begrenzte BPF-MM-Hooks | mittel–hoch | **nur bei gemessener Stock-Lücke**, Upstream-Status prüfen |
| E4 | eigener Pager mit userfaultfd/ExtMem-/PageFlex-Fork | hoch | erst als separates fortgeschrittenes Forschungsprojekt |

Ein kleiner Kernel-Hook sollte **möglichst generisch** und upstream-fähig sein, nicht ein dauerhaftes Eigenfork erzwingen.

## 11. Evaluation und Falsifikationskriterien

Vergleich derselben App/Revision, gleichen Daten und Workload-SLOs: Stock MGLRU/zswap → guter transparenter DAMON/PSI-Regler → eBPF observe-only → externer Adapter → native Hints → Plugin → reviewed LLM-Patch → Arena → ggf. kleiner Kernel-Hook. Falsche, stale oder manipulative Hints sind explizite Testfälle.

**Primäre Erfolgsmetrik:** Maximaler *real freigewordener* DRAM bei **gleichem** p99-/Throughput-SLO; CPU, Swap/SSD-Write, Controller-/BPF-Overhead, Hint-Rate, Refaults, PSI, zswap-Kosten und Integration (Codezeilen, Hooks, Versionsabhängigkeit) gehören in dieselbe Bewertung. Gastseitiger freier RAM ist nicht automatisch dem Proxmox-Host rückgegeben.

Keine großen Pageout-Experimente auf produktiven Services. Zunächst Test-VM/dedizierte cgroup, observe-only zuerst, Aktuation mit Budget/Watchdog/Rollback.

## 12. Priorisierte Roadmap und offene Fragen

1. API v0-Semantik plus Region Registry festlegen, **nicht** neue Kernel-Reclaim-Logik.
2. Ubuntu Feature-Probe + privilegierten lokalen Controller als transparenten Baseline-Agent.
3. Memcached A/B unverändert/Agent; eBPF Compatibility Adapter danach; native Hints als Vergleich.
4. PostgreSQL/Redis/RocksDB erweitern, Page-Purity messen; erst dann Arena-Option.
5. Verlässlichkeit, Sicherheit, Portabilität, API-Versionierung und Open-Standard-Adoption.
6. Nur bei validierter Grenze eine kleine Kernel-ABI ausarbeiten; Upstream-Diskussion dokumentieren.

**Offen:** Wie wenige semantische Hints reichen? Sind Deadlines relevant oder genügen Lifecycle-Signale? Wie stabil sind uprobe-Adapter über Releases? Wie stark begrenzen gemischte Pages? Welcher Zusatznutzen bleibt gegen optimiertes MGLRU+DAMON? Welche Kernel-API ist tatsächlich noch nicht anderweitig abgedeckt? Was kostet privilegiertes Instrumentieren auf einer Ubuntu-Desktopinstallation?

## Forschungsfazit

**Das neue Kernprojekt ist eine interoperable Recommendation-Semantik – nicht eine weitere reine Swap-Heuristik.** Standard-Linux stellt bereits die nötigen Bestandteile für ein ernsthaftes erstes Experiment bereit. Die größte funktionale Lücke ist eine nachhaltige feine **positive** Region-Protection und die robuste Verbindung zwischen Anwendungssemantik und Pages. Ob der Zusatznutzen die API-Adoption und später einen Kernel-Hook rechtfertigt, bleibt durch Experimente zu belegen.

**Quellenstand:** Rechercheliteratur und primäre Dokumentationslinks vom 08.12.2026. **Nicht ausgeführt:** reproduzierbare Benchmarks, Installations-/Feature-Probes auf einer realen Zielmaschine, Upstream-Merge-Statusprüfung jedes einzelnen BPF-MM-Patches.
