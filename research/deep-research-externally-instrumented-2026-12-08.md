# Deep Research III — Externally Instrumented Recommendation Memory Tiering

**Stand:** 08.12.2026  
**Herkunft:** Redaktionell strukturierte Übernahme der Ergebnisse der dritten Deep Research „Extern instrumentiertes, anwendungsbewusstes Recommendation Memory Tiering unter Linux“. **Keine wortgetreue Kopie des vollständigen Deep-Research-Originalberichts.** Die Originalausgabe befindet sich in der Deep-Research-Konversation; diese Repo-Fassung hält die technischen Erkenntnisse, Architekturentscheidungen, Matrix, PoC und wichtigsten Primärquellen fest.  
**Status:** Forschungsbefund und Implementierungshypothese. Kein implementierter oder gemessener PoC.  
**Verwandt:** [Deep Research I](deep-research-2026-12-08.md) · [Deep Research II](deep-research-application-recommendations-2026-12-08.md) · [Stock-Linux-Matrix](stock-linux-capability-matrix.md)

## 1. Forschungsurteil und eigentliche Neuheitslücke

**Semantische Speicherhinweise müssen nicht zwingend in der Zielanwendung implementiert sein.** Für native Linux-Anwendungen lässt sich häufig extern ermitteln, aus welcher Funktions-/Allokationsdomäne ein Objekt stammt und wann bestimmte Lifecycle-Ereignisse auftreten. Ein Community-gepflegter, versionsgebundener **semantischer Katalog** kann daraus dieselben *Soft Recommendations* ableiten, die sonst eine native API liefern würde. Die installierte Anwendung bleibt unverändert; eine Zustimmung des Upstreams oder ein eigener Build sind nicht zwingend nötig.

Die Kombination ist der mögliche Projektbeitrag:

1. deklarativer semantischer Profilkatalog, getrennt von Binary-spezifischen Probe-Bindings;
2. externe Instrumentierung durch USDT, uprobes/uretprobes, eBPF oder optional Allocator-Wrapper;
3. Objekt-/Region-/Lifecycle-Registry mit Provenance, Confidence und Fehlerdegradierung;
4. ein gemeinsames, optional nativ befüllbares Recommendation-ABI;
5. unabhängige Kernel-Telemetrie (DAMON, PSI, Refaults), Workload-SLO und vorsichtige Standard-Linux-Aktuatoren;
6. öffentlich teilbare, versionsgebundene Community-Integrationen ohne Upstream-Patch.

**Keine Alleinstellungsbehauptung für die Einzeltechniken:** Allocation-Site-/Call-Stack-Profiling, application-aware Paging, transparentes Memory Tiering und semantische Memory-Policies gibt es bereits. Die Untersuchung findet keinen fertigen direkten Ersatz für **die gesamte Kombination**; das ist jedoch keine Patent-/Freedom-to-Operate-Prüfung.

**Wichtigste Grenzen:** Eine Seite enthält keine verlässliche dauerhafte Kennung „von Funktion X für Objekt Y“. Ein Probe kann Entstehung beobachten, nicht automatisch zukünftige Wichtigkeit. Gemischte Hot/Cold-Objekte auf derselben 4-KiB-Seite (*hotness fragmentation*) machen selbst korrekte Objektklassifikation teilweise unwirksam. Daten dürfen durch extern abgeleitete Empfehlungen nie logisch verworfen werden.

## 2. Zielarchitektur

```text
                               Offline / Community
                    Source, debuginfo, traces, optional LLM
                                  |
                                  v
                         Semantic profile (stable)
                                  +
                        ELF build-id probe binding
                                  |
                                  v
                  +--------------------------------+
                  | External catalog adapter       |
Unmodified binary | existing USDT, targeted uprobes| 
----------------->| allocator/lifecycle correlation|
                  +--------------------------------+
                                  |
                        normalized soft hints
                                  |
          Native SDK / plugin ---+--- external inference
                                  |
                                  v
                      Common Recommendation ABI
                  class, virtual region, TTL, source,
                    confidence, generation, SLO
                                  |
                                  v
                 Policy controller + page aggregation
                     DAMON / PSI / refaults / SLO
                                  |
                                  v
                      Stock-Linux actuators
                pidfd + process_madvise / DAMOS /
                    cgroup v2 / MGLRU / zswap
```

Der Controller soll die Herkunft eines Hinweises kennen, aber nicht von einem bestimmten Producer abhängig sein. Native Integration ist die **präzisere Erweiterungsstufe**, nicht die Eintrittsvoraussetzung. Kein LLM im zeitkritischen Runtime-Pfad.

## 3. Wer verfolgt verwandte Ansätze?

| Vorarbeit / Werkzeug | Bereits gelöst | Bedeutung für uns | Grenze |
|---|---|---|---|
| [BCC memleak](https://github.com/iovisor/bcc/blob/master/man/man8/memleak.8) / [libbpf-tools](https://github.com/iovisor/bcc/blob/master/libbpf-tools/memleak.c) | malloc/free, Return-Pointer, Stack, PID-Attach | **Direkt wiederverwendbares Trackingmuster** | kein semantischer Katalog; voller Trace teils teuer |
| [heaptrack](https://github.com/KDE/heaptrack) | Allocation-Stacks, Attach, Offline-Analyse | Kandidatenfinder/Validierung | eher Profiler als Always-on-Adapter |
| [LLVM MemProf / MemPGO](https://llvm.org/docs/MemPGO.html) | dynamischer Allokationskontext, Lebensdauer/Hotness, Optimierung | **Starkes Konzept für Katalogklassifizierung** | typischer Profiling-/Compiler-Workflow statt fremde unveränderte Binary |
| [TCMalloc sampling](https://github.com/google/tcmalloc/blob/master/docs/sampling.md) | statistische Allocation-/Lifetime-Profile, Sample-Isolation | Sampling und Page-Purity | Allocatorbindung |
| [jemalloc](https://jemalloc.net/jemalloc.3.html) | Heap-Profile, Arenen, Extent Hooks | Wrapper-/Arena-Stufe A4 | nicht automatisch semantisch; Interposition inkompatibel möglich |
| [DynamoRIO](https://dynamorio.org/) / [Intel Pin](https://software.intel.com/sites/landingpage/pintool/docs/99850/Pin/doc/html/index.html) | tiefgehende dynamische Binary-Instrumentierung | Offline-Fallback | komplexer/höherer Eingriff |
| [ExtMem (ATC 2024)](https://www.usenix.org/conference/atc24/presentation/jalalian) | externes application-aware Virtual-Memory-Management | Architekturvorbild | eigener Pager, userfaultfd und kleine Kerneländerungen |
| [Eden (NSDI 2025)](https://www.usenix.org/conference/nsdi25/presentation/yelam), [fltrace](https://github.com/eden-farmem/fltrace) | transparente Fault-Discovery, spätere App-Annotationen | **Offline-Discovery-Vorbild** | finale tiefere Annotation |
| [AIFM](https://www.usenix.org/conference/osdi20/presentation/ruan) | reichhaltige App-/Far-Memory-Semantik | obere Integrationsreferenz | App-Änderung |
| [PageFlex (ATC 2025)](https://www.usenix.org/conference/atc25/presentation/yelam) | eBPF-basierte programmierbare Paging-Policy | Vorbild für möglichen späteren MM-Hook | eigene Kernel-Hooks, **nicht** stock Ubuntu |
| [DAMON/DAMOS](https://docs.kernel.org/admin-guide/mm/damon/usage.html) | Access-Regionen und Policy-Aktionen | **Stock-Linux-Telemetrie und Aktuation** | kennt keine Objektsemantik |
| [MGLRU](https://docs.kernel.org/mm/multigen_lru.html), [cgroups v2](https://docs.kernel.org/admin-guide/cgroup-v2.html) | Reclaim, Refault und Workload-Schutz | **starke transparente Baseline** | nicht semantisch pro Objekt |
| [OBASE (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/banakar) | object-based address-space engineering | Beleg für Hotness-Fragmentation/Page-Purity | Compiler-/Runtime-Integration |
| [Tiered Memory Management Beyond Hotness (OSDI 2025)](https://www.usenix.org/conference/osdi25/presentation/liu) | Performancewert statt bloßer Access-Frequenz | SLO- und Semantikmodell | keine externe katalogbasierte Standard-ABI |

Die Toolchain ist größtenteils bereits da; neu zu entwickeln wären insbesondere **Katalogformat, exakter Binder, sichere Registry, konservative Page-Aggregation, normalisierte Empfehlungen, Confidence-/Safety-Policy und Regressionstests**.

## 4. Beobachtbarkeit auf gewöhnlichem Ubuntu

### 4.1 Gute Integrationsfälle

- **Native C/C++-Anwendungen:** `malloc`/`calloc`/`realloc`/`free`, `mmap`/`munmap`, interne Slab-/Memory-Context-Funktionen, vorhandene USDT-Probes, stabile Lifecycle-Funktionen.
- **Große separat zugeordnete Buffer/Mappings:** sinnvollster erster aktiver Test, da klarere Seitenzuordnung.
- **Interne semantische Abstraktionen:** Ein PostgreSQL-MemoryContext oder Memcached-Slab ist oft aussagekräftiger als generische libc-`malloc`-Events.

### 4.2 Schwierige Integrationsfälle

- Vor dem Live-Attach entstandene Objekte: meist **UNKNOWN**; ein `/proc/PID/maps`-Eintrag rekonstruiert keine Objektsemantik.
- Alternative oder interne Allocators, `new`, kleine gepoolte Objekte, direkte Mappings, `realloc`, pointer reuse.
- Statische/global Daten und File-Page-Cache: andere Semantik und Lifecycle als Heap.
- Shared Mappings/COW: kein exklusiver, stabiler Page-Eigentümer.
- GC-/JIT-Runtimes und bewegliche Objekte: ohne Runtime-Hilfe begrenzte Präzision.
- Compileroptimierungen, Inlining, Tailcalls, fehlende Frame-Pointer, stripped ELF, ASLR, LTO.
- Überlastete Eventströme und verlorene Events.

**Korrekte Registry-Identität:** PID/Prozessidentität plus Adresse und **Allocation-Generation**, da Pointer nach `free()` wiederverwendet werden. Entries brauchen Größe, Quelle, Gültigkeitszeit, Confidence und nachvollziehbare Freigabe. `realloc()` ist eine explizite Transition.

### 4.3 Binary-Bindung

Semantisches Profil und versionsabhängige Probe-Definitionen getrennt halten:

- Semantik: „Query-Workspace während Ausführung kritisch“, „Cache-Item im Ruhezustand reclaimable“.
- Binary Binding: exakte ELF-**Build-ID**, DSO, Symbol/Offset, Aufrufkonvention, Argumentpositionen und Tests.
- DWARF/debuginfod für Source ↔ Binary Mapping, sofern verfügbar.
- Bei unbekanntem/neuem Build-ID: Binding **deaktivieren**, nicht stillschweigend blind verwenden.
- Priorität: vorhandene USDT-Probes > gezielte stabile Funktionen > exportierte Allocators > Stack-Signatur > globales Sampling > intrusive DBI-Fallbacks.

### 4.4 Attach vs. Wrapper

| Modus | Neustart | App-Buildänderung | Vorteil | Grenze |
|---|---:|---:|---|---|
| gezielte uprobes/uretprobes, USDT | Nein | Nein | unmodifizierte laufende Binary | bestehender Heap UNKNOWN; Semantikprofil nötig |
| Instrumentierung ab Prozessstart | Ja | Nein | bessere vollständige Registry | weiterhin kein Layout-Reordering |
| `LD_PRELOAD` / Allocator-Wrapper | Ja | Nein | Interposition, evtl. Arena Separation | inkompatibel mit statischer Verlinkung/eigenem Allocator |
| Plugin / Runtime Hooks | meist Ja | keine Core-Modifikation | reichere Datenklassifikation | App-spezifisch |
| native Recommendation-API | Ja | Ja | verlässliche explizite Semantik | Upstream-/Build-Hürde |
| Kernel-Patch | Reboot | Nein | persistente MM-Policy möglich | liefert **keine** Objektsemantik |

`LD_PRELOAD` ist **eine eigene Experimentalstufe**, weil der neue Allocator bereits das Vergleichsergebnis verändern kann.

## 5. Objekt → Page: zentrale Sicherheitsgrenze

```text
4-KiB-Page = [critical][cold][unknown][cold]
```

Nur weil 70 % der Page als kalt gelten, darf sie nicht als semantisch sicherer PAGEOUT-Kandidat gelten; ein Zugriff auf das kritische Objekt würde ebenfalls faulten.

Vorgeschlagene Regel:

1. Live-CRITICAL-Objekt überlappt Seite → **kein semantischer PAGEOUT**.
2. Unbekannte Bytes/Objekte über Sicherheitsgrenze → **neutral**.
3. Nur ausreichend vollständige, reine COLD-/RECLAIMABLE-Seiten → Kandidat für `MADV_COLD`, später kontrolliert `MADV_PAGEOUT`.
4. Refaults, DAMON, SLO-Verschlechterung oder verlorene Events → Confidence senken, Aktion deaktivieren.
5. Native `DISCARDABLE`-Semantik ist etwas anderes als `RECLAIMABLE`; aus externen LLM-Profilen **niemals** destruktiven Discard ableiten.

Mögliche Kennzahlen:

```text
coverage = known_live_bytes / mapped_application_bytes
purity(class) = known_bytes_of_class / known_live_bytes
```

Diese Größen sind lokale Modellgrößen, keine Kernel-Standards. Zunächst konservative Schwellen und vorzugsweise private anonyme Mappings. THP (2-MiB-Folios), Shared Memory und COW gesondert untersuchen.

**Race:** Kandidat klassifizieren → unmittelbar vor Aktuation Generation, VMA/Mapping, Confidence und Klasse erneut prüfen → Aufruf ausführen → Rückgabe/Teilerfolg kontrollieren. Auch das eliminiert die Zeitlücke zwischen Prüfung und `process_madvise()` nicht vollständig; für hochfrequente Pointer-Wiederverwendung ggf. zusätzliche Synchronisation/Integration nötig.

## 6. Was stock Linux bereits kann und wo Änderungen nötig werden

| Fähigkeit | Stock Linux | Notwendige Projektschicht |
|---|---|---|
| PID, ELF Build-ID, Symbole/Offsets | Ja | Binder und Validierung |
| future allocations / Call-Stacks erfassen | Ja, bei probe-fähigen Pfaden | uprobe/uretprobe-Lifecycle + Budget |
| interne Funktions- und Lifecycle-Events | konditional | app-spezifischer Katalog |
| vollständigen bestehenden Heap nach Attach rekonstruieren | **generell nein** | UNKNOWN/Fallback; Prozessstart-Beobachtung |
| aktuelle Access-/Page-Hotness | DAMON, perf/PEBS/IBS je nach Kernel/Hardware | Telemetrie-Korrelation |
| `MADV_COLD`/`MADV_PAGEOUT`/`MADV_WILLNEED` extern | `process_madvise()`, Berechtigungen nötig | pidfd und Aktuator |
| PSI, MGLRU, cgroup Reclaim/Schutz | Ja, konfigurationsabhängig | SLO-Regelkreis |
| gemischte Hot/Cold-Objekte physisch trennen | **nein** durch reines Observe | Wrapper/Arenen oder App-/Allocator-Änderung |
| persistente semantische per-region Reclaim-Priorität | **wesentliche Lücke** | erst nach Messung gezielten Kernel-Hook erwägen |
| Objektbedeutung und zukünftige Kritikalität aus MM ableiten | **nein** | Katalog, App-Plugin oder native Hints |
| sicherer Destruct-/Discard-Vertrag | nicht aus externen Profilen | nur explizites autoritatives App-Signal |

`process_madvise()` unterliegt `pidfd`-/ptrace-Bedingungen und für fremde Prozesse `CAP_SYS_NICE`; BPF, perf, DAMON und Lockdown/AppArmor brauchen separate Privilegien/Runtime-Feature-Probes. Nicht anhand Kernelversionsnummer allein entscheiden. [Kernel-Manpages](https://man7.org/linux/man-pages/man2/process_madvise.2.html), [DAMON-Dokumentation](https://docs.kernel.org/admin-guide/mm/damon/usage.html).

**Ein kleiner Kernel-Patch ist nur sinnvoll, wenn eine messbare MM-Aktuatorlücke übrig bleibt**, z. B. persistente per-VMA/per-region Reclaim-Priorität oder eine sichere effizientere Tag-Schnittstelle. Er löst weder Semantik noch Page-Purity. PageFlex und ExtMem sind Forschungsreferenzen, keine bereits allgemein nutzbaren Upstream-Schnittstellen. Eigener Pager/Kernel-Fork ist vorerst ausdrücklich **nicht** der Standardweg.

## 7. Offenes Katalog-/Binding-Format

**Beispiel; konzeptionelles Schema, keine bereits lauffähige Implementierung.** Die im Memcached-Quellcode vorhandenen Funktionen `do_item_alloc_pull` und `item_free` sind Kandidaten; das konkrete Binary-Binding/ABI muss vor Aktivierung verifiziert werden.

```yaml
# semantic-profile.yaml
schema: rec-tier-semantic/v1
application:
  project: memcached
  source_series: "1.6"
classes:
  item_storage:
    recommendation: reclaimable
    confidence_base: 0.65
  active_request:
    recommendation: latency_sensitive
    confidence_base: 0.90
    ttl_ms: 1000
rules:
  - event: item_allocated
    class: item_storage
  - event: item_released
    action: unregister
```

```yaml
# binding-ubuntu-EXACT-BUILD.yaml
schema: rec-tier-binding/v1
target:
  executable: /usr/bin/memcached
  elf_build_id: REQUIRED_EXACT_BUILD_ID
  architecture: x86_64
probes:
  - event: item_allocated
    type: uprobe_pair
    symbol: do_item_alloc_pull
    entry:
      size: arg0
      slab_class: arg1
    return:
      item_pointer: retval
  - event: item_released
    type: uprobe
    symbol: item_free
    fields:
      item_pointer: arg0
safety:
  allow_discard: false
  attach_existing_heap: unknown
  on_lost_events: freeze_active_actions
  minimum_page_coverage: 0.95
  minimum_class_purity: 0.95
  active_actions_default: false
validation:
  require_exact_build_id: true
  require_verified_symbols_or_offsets: true
```

**Präzisionswarnung:** Das `ntotal`-Argument von `do_item_alloc_pull` ist nicht automatisch die tatsächliche, ohne Überlappungen für MM-Aktionen nutzbare Page-Span eines Items. Memcached-Slab-Chunks sind gemischt; zunächst reine Beobachtung/Registry, später erst Slab-/Page-Gruppen validieren. Die abgebildete Katalogsyntax ist ein Entwurf, kein getestetes Produkt.

**Community-Sicherheit:** keine beliebigen Shell-Kommandos, kein beliebiger eBPF-Bytecode durch Katalogautoren, keine unbeschränkten Nutzdatenlesezugriffe; nur erlaubte Probe- und Skalarargument-Typen, harte Budgets, Build-ID-Zwang, Signatur/Provenance und Observe-only-Probephase. Eine Signatur bestätigt Herkunft, nicht semantische Richtigkeit. Konflikte konservativ lösen (CRITICAL gewinnt gegen externe COLD-Einstufung).

**Offline-LLM-Workflow:** Source-Version + Binary Metadata → statische Allokations-/Lifetime-Analyse → LLM macht Vorschläge → Human Review → heaptrack/BCC/DAMON-Profil → Build-ID-Binding → Testtraces → Regression/Failure Injection → Katalog veröffentlichen. Keine Laufzeit-LLM-Entscheidung.

## 8. Konkrete PoC-Ziele

| Anwendung | Warum attraktiv | Wichtigste Unsicherheit |
|---|---|---|
| **Memcached 1.6.x** | interne `do_item_alloc_pull`, `item_free` und Slab-/LRU-Struktur | gemischte Slab-Pages; Binärsymbole; Hook-Coverage |
| **PostgreSQL 18** | `MemoryContext`, `AllocSetAlloc`, `AllocSetReset`, `TopTransactionContext`, `CacheMemoryContext` | Kontext/Backing-Block-Zuordnung, Build-Details |
| **RocksDB 11.13.x** | Cache-Rollen und Block-Cache-Priorität bereits vorhanden | C++-Inlining, Version-/Build-Bindings |
| **Valkey 9.x** | App-Allocator-/Cache-Semantik | gemischte kleine Objekte |
| **synthetische C Ground-Truth-App** | exakte Allocation- und Page-Purity-Wahrheit | keine repräsentative Produktionslast |

Quelle Memcached: [items.h](https://github.com/memcached/memcached/blob/master/items.h), [items.c](https://github.com/memcached/memcached/blob/master/items.c); PostgreSQL: [mcxt.c](https://github.com/postgres/postgres/blob/master/src/backend/utils/mmgr/mcxt.c), [memutils.h](https://github.com/postgres/postgres/blob/master/src/include/utils/memutils.h); RocksDB: [Cache-Header](https://github.com/facebook/rocksdb/blob/main/include/rocksdb/cache.h).

### Read-only-Probe-Schritte, vor jedem aktiven Reclaim

```bash
MEMCACHED=/usr/bin/memcached
readelf -n "$MEMCACHED" | grep -A2 'Build ID'
nm -D "$MEMCACHED" | grep -E 'do_item_alloc_pull|item_free' || true
sudo bpftrace -l "uprobe:$MEMCACHED:*item*"
```

Keine gefundene exportierte Symboladresse heißt nicht, dass die Methode scheitert: Debug-Info/Build-ID/Offsets prüfen. BCC `memleak` zeigt das Entry/Return/Free-Korrelationsmuster; zunächst gezielte `uprobe`/`uretprobe` und read-only Zähler. **Kein Script in diesem Bericht wurde auf einem konkreten Ubuntu ausgeführt oder mit einem konkreten Build getestet.**

## 9. Versuchsdesign und Entscheidungskriterien

| Arm | Maßnahme |
|---|---|
| **A0** | Stock Ubuntu ohne Zusatzsteuerung |
| **A1** | starke transparente Baseline MGLRU/PSI/cgroup/zswap und ggf. DAMON |
| **A2** | externe Instrumentierung nur beobachten: Overhead und Erfassungsgenauigkeit |
| **A3** | externer Katalog + unveränderte Binary + vorhandene Linux-Aktuatoren |
| **A4** | `LD_PRELOAD`/Allocator-Wrapper plus Arenen, ohne App-Rebuild |
| **A5** | Native API / bestehendes Plugin / Runtime Hook |
| **A6** | kleinste nachweislich benötigte Kernel-Erweiterung |
| **A7** | compiler-/runtimeintegrierte Forschungsobergrenze |

**Hauptmetrik:** Reduziert A3 bei **gleicher p99- und Throughput-SLO** den **tatsächlich belegten physischen DRAM** stärker als A1, und rechtfertigt dies Profilpflege und Probe-Overhead? Host-RAM-Freigabe in VMs separat von Gast-RSS messen.

Zusätzlich: zswap/Swap/NVMe-IO, CPU, Eventverlust, Tracking-Coverage, Hint-Precision/Recall, Page-Purity, Refaults, Fehler bei falschen/stale Hints, Pointer-Reuse, Binary-Update/Build-ID-Drift, Rollback. Negative Ergebnisse sind aussagekräftig.

**Roadmap:**
- **Phase A:** Build-ID-Validator, deklaratives Profil, libbpf-Probes, Alloc-/Free-Registry, Lost-Event-Counter, Trace-Export; Memcached + synthetische App; *observe-only*.
- **Phase B:** DAMON/PSI/perf-Korrelation, Klassifikationsgüte, Page-Purity.
- **Phase C:** konservative `MADV_COLD`-/spätere `MADV_PAGEOUT`-Tests ausschließlich isoliert und unter Budgets; gegen A1 messen.
- **Phase D:** PostgreSQL, RocksDB, Katalog-Drift nach Updates.
- **Phase E:** A4-Wrapping/Arenen **nur bei nachgewiesenem Page-Purity-Limit**.
- **Phase F:** native API als obere Referenz, falls nötig.
- **Phase G:** kleiner MM-Kernel-Patch **nur bei nachgewiesener Aktuatorlücke**.

## 10. Projektentscheidungen aus Deep Research III

1. **API-first als gemeinsame Semantik, nicht als Pflichtbibliothek pro App.** Externe Kataloge sind gleichwertige Producer, allerdings mit niedrigerer Confidence/Autorität als explizite native Hints.
2. **Ohne Source-Änderung ist für viele native Anwendungen plausibel; nicht universell.**
3. **Stock Linux ist erste Implementierungsstufe; Kernel-Änderungen werden als gezielte Forschungsoption offen gehalten.**
4. **Probe-Bindings sind exakt Build-ID-gebunden und müssen Community-Updatepfade besitzen.**
5. **Konservative Seitenentscheidung schützt CRITICAL/UNKNOWN; externe Heuristiken berechtigen nie zum destruktiven Discard.**
6. **Erst beobachten, dann vergleichen, dann steuern.** Keine erfundenen Benchmarks oder SLO-Gewinne.
7. **Offenes Standardisierungspotenzial:** Semantisches Katalogformat + Recommendation ABI können langfristig wichtiger sein als eine einzelne Tiering-Engine.

## Weiterführende Primärquellen

- Linux: [DAMON/DAMOS](https://docs.kernel.org/admin-guide/mm/damon/usage.html), [MGLRU](https://docs.kernel.org/mm/multigen_lru.html), [cgroups v2](https://docs.kernel.org/admin-guide/cgroup-v2.html), [process_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html), [Ubuntu-Kernel-Lifecycle](https://ubuntu.com/kernel/lifecycle)
- Profiling: [LLVM MemPGO](https://llvm.org/docs/MemPGO.html), [BCC memleak](https://github.com/iovisor/bcc/blob/master/man/man8/memleak.8), [heaptrack](https://github.com/kde/heaptrack), [TCMalloc Sampling](https://github.com/google/tcmalloc/blob/master/docs/sampling.md), [jemalloc](https://jemalloc.net/jemalloc.3.html)
- Externes/semantisches MM: [ExtMem](https://www.usenix.org/conference/atc24/presentation/jalalian), [Eden](https://www.usenix.org/conference/nsdi25/presentation/yelam), [PageFlex](https://www.usenix.org/conference/atc25/presentation/yelam), [OBASE](https://www.usenix.org/conference/osdi26/presentation/banakar), [Tiered Memory Beyond Hotness](https://www.usenix.org/conference/osdi25/presentation/liu)
