# Application-Aware Memory Tiering: offene Recommendation-Schnittstelle

**Status:** Architekturvision / Forschungsentwurf (2026-12-08). Kein implementierter Standard, keine zugesagten Performancegewinne.

## 1. Neue Hauptausrichtung

Die zentrale Forschungs- und Entwicklungspriorität ist eine **offene, optionale, möglichst leichtgewichtige Recommendation-API**, über die Anwendungen dem Tiering-System Informationen über die *semantische Bedeutung, Lebensdauer und zeitliche Kritikalität* ihrer Daten mitteilen können. Die bisherige transparente Kernel-Telemetrie bleibt als Fallback und Ausführungsmechanismus erhalten; sie ist nicht mehr die alleinige Quelle der Entscheidungen.

**Kernprinzip:** Die Anwendung kennt die Bedeutung ihrer Daten, der Controller kennt den globalen Speicherdruck und konkurrierende Workloads. Empfehlungen sind **Hints, keine Befehle**. Nur der Controller entscheidet anhand globaler SLA- und Ressourcenbudgets, ob und wie er Linux-Reclaim, Prefetch und spätere Host-/Guest-RAM-Rückgabe nutzt.

Das Ziel ist **kein vorgeschriebener Integrationsstandard** und **keine erzwungene Migration**. Neue Software soll die API freiwillig nutzen können, ältere Software unverändert funktionieren. Die API muss einen realen Nutzen bei sehr geringen Integrationskosten liefern, damit sie sich organisch verbreiten kann. Ein fehlender Controller darf die Anwendung nicht beeinträchtigen.

## 2. Zwei voneinander unabhängige Schnittstellen

**Normaler Datenpfad:** malloc/mmap/Allocator → virtuelle Adressen → Linux-Page-Faults, Reclaim, Swap, zswap usw. Bleibt vollständig erhalten; die Anwendung soll den Speichermanager nicht ersetzen.

**Paralleler Recommendation-Pfad:** Anwendung/Allocator/Plugin → Memory Hint SDK → optional Controller/Daemon → Policy → vorhandene Linux-Aktuatoren. Der Pfad darf nicht synchron jeden Speicherzugriff blockieren. Normalerweise nur Registrierungen und **Zustandswechsel** statt Events pro Access.

```text
                         +------------------------------+
                         | Anwendung / Runtime / Add-on |
                         +---------------+--------------+
                                         |
                       +-----------------+-----------------+
                       |                                   |
            normal allocation/access                 optional Hints
                       |                                   |
               Linux virtual memory                Recommendation API
                       |                                   |
               Page faults / memory                Controller + SLO/PSI
               management / swap                    + DAMON telemetry
                       ^                                   |
                       +-------- Linux actuators <---------+
```

Der Controller beeinflusst die Policy, nicht direkt jeden Zugriff. Eine Anwendung kann die Hints deaktivieren, ohne ihre Speicherzugriffe umzubauen.

## 3. Semantik der Empfehlungen — V0-Vorschlag, noch kein API-Standard

| Hinweis | Bedeutet | Garantie/Grenze |
| --- | --- | --- |
| `LATENCY_CRITICAL` | Fehlerhafte oder langsame Zugriffe haben hohen SLO-Schaden | Bevorzugung, **kein** absolutes mlock- oder Resident-Versprechen |
| `NORMAL` | Standardklasse | Linux-Verhalten als Fallback |
| `RECLAIM_PREFERRED` | Diese Region kann bei Druck bevorzugt ausgelagert werden | Inhalt bleibt logisch erhalten |
| `RECOMPUTABLE` | Inhalt kann bei ausreichendem App-Vertrag neu erzeugt werden | **Kein** implizites Recht, Speicher zu verwerfen |
| `WILL_NEED` | Daten werden voraussichtlich bis Deadline wieder benötigt | optionaler Prefetch-Hinweis, Ressourcenbudget beachten |
| `NO_LONGER_CRITICAL` | Ende einer kritischen Phase | Region/Hint-Status zurücksetzen |
| `UNREGISTER` | Registrierte Region wird invalidiert/freigegeben | Erforderlich für Sicherheit bei reuse/unmap |

Empfohlene Metadaten: `region_id` (opaque, nur pro Prozess gültig), `address` + `length` **oder** Allocator-Arena/Scope, Priorität/Klasse, optionale `deadline`, `expected_lifetime`, `max_fault_latency`, `estimated_recompute_cost`, `confidence`, `ttl`. Metadaten nur mit dokumentierter Definition verwenden; keine personenbezogenen Daten übertragen.

### Ein mögliches SDK

**Konzeptioneller Pseudocode, keine funktionsfähige Implementierung:**

```c
void *cache = malloc(bytes);                   // normaler Datenpfad
tier_register(cache, bytes, TIER_RECLAIM_PREFERRED);  // paralleler Hint-Pfad

// Später; nur beim relevanten Zustandswechsel:
tier_update(cache, bytes, TIER_WILL_NEED);
tier_update(cache, bytes, TIER_LATENCY_CRITICAL);
tier_unregister(cache, bytes);                // vor free/unmap
free(cache);
```

Für viele Anwendungen reichen wenige Registrierungen an zentralen Allocator-/Cache-Grenzen, nicht ein Aufruf pro Datenzugriff. Alternativ `tier_register_arena()` oder `tier_scope_begin/end()` mit Mapping durch Runtime/Allocator.

## 4. Integrationsstufen – von grob bis fein

| Stufe | Wer ändert etwas? | Integration | Kosten / Chancen |
| --- | --- | --- | --- |
| 0. Transparent | niemand | DAMON, PSI, cgroup und SLO-Telemetrie | keine App-Änderung; nur heuristische Klassifikation |
| 1. Externes Add-on | User/Plugin-Autor | Plugin, Sidecar, Framework-Middleware, DB-Hooks, Agent | keine Kern-Codeänderung, aber abhängig von bereitgestellten Extension-Points |
| 2. Konfiguration + Runtime | Admin/Betreiber | deklaratives Profil an bekannte Allocator-, Cache- oder Runtime-Grenzen gebunden | geringer Aufwand; Zuordnung muss verifiziert sein |
| 3. Automatisch instrumentiert | LLM/Tool + Entwicklerreview | Analyse der Codebasis → präzise SDK-Aufrufe oder Wrapper | breiter skalierbar, aber nur mit Profiling und Tests zuverlässig |
| 4. Native freiwillige Integration | Anwendungsentwickler | bewusste semantische Region-Hints in Originalcode | präziser, oft wenig Code |
| 5. Spezialisierte Arenen | Runtime-/Allocator-Entwickler | Hot/Cold-Objekte bewusst auf getrennte Pages platzieren | höchste potenzielle Wirkung, aber stärkere Eingriffe |

**Add-on-Grenze:** Ohne vom Programm angebotene Plugin-, Cache-, Runtime- oder Allocator-Hooks kann ein externes Add-on die Semantik und die konkreten Page-Regionen nicht zuverlässig erkennen. Ein generisches Plugin für **jede beliebige Binary** ist daher keine gesicherte Möglichkeit. Interception via LD_PRELOAD kann Allokationen erkennen, aber semantische Relevanz meist nicht.

Der optimale Integrationsweg wird **anwendungsabhängig** gewählt. Manuelle Instrumentierung, LLM-Patches und Add-ons sind gleichwertige Wege zum gleichen API-Vertrag; LLM-Nutzung ist weder erforderlich noch Teil der Laufzeit.

## 5. Einmalige LLM-Analyse als optionales Entwicklerwerkzeug

LLM + statische Analyse + Profiler ermitteln Kandidaten für: Caches, temporäre Daten, Request-Working-Sets, Indizes, Batch-Phasen, erwartete nächste Zugriffe, Lebensdauer, SLA-Kritikalität.

**Output ist ein Vorschlag**, kein automatisch gültiger Speichervertrag: gemappte Allocationsites, Review der Data Lifetimes, konkrete SDK-/Plugin-Patches und Regressionstests. Der generierte Code sendet später die Hints **vollständig ohne LLM**. Manuelle Pflege und Code-Review bleiben möglich.

Ein LLM darf niemals allein entscheiden, dass eine Datenstruktur gefahrlos verworfen werden kann; Rekonstruierbarkeit, Concurrency und Data-Race-Semantik erfordern Tests/Verträge.

## 6. Wichtige technische Grenzen

1. **Page-Granularität:** Hot und Cold Objects teilen oft 4-KiB-Seiten; ein Hint auf ein Objekt ist nicht automatisch ein separat reclaimbarer physischer Bereich. Memory-Arenen sind dafür die fortgeschrittene Option.
2. **Virtuelle Adressen ≠ physische Seiten:** Mapping verändert sich mit `munmap`, `mremap`, `realloc`, `fork` oder GC-Kompaktion. Region-IDs, Ownership, Generation/TTL und Deregistrierung sind Pflicht.
3. **Nicht alle Runtimes geben stabile Adressen:** Java/.NET/Go brauchen oft Runtime- oder Pool-Hooks; simples Pointer-Tagging genügt nicht.
4. **Normale Heap-Allocations teilen Seiten:** `madvise` und `process_madvise` wirken auf Pages/VMAs, haben alignment-, mapping- und rechteabhängige Grenzen. Ein Hint ist keine sichere `MADV_DONTNEED`-Erlaubnis.
5. **Konkurrierende Anwendungen:** Ein Client könnte alles als kritisch melden. Hints sind nicht vertrauenswürdig; Controller benötigt Quoten, Fairness, Mandantenisolation und Budgets.
6. **Fail-open / geringe Overheads:** kein Controller → no-op; zeitkritischer Pfad möglichst nicht-blockierend und ohne verpflichtende Netzwerk-I/O, Hotpath-Instrumentierung vermeiden.
7. **Sicherheit/Datenschutz:** kein Code-Inhalt oder reale Nutzdaten in Hints, PID-/cgroup-Isolation, authentisierte lokale API, kein beliebiger Cross-Process-Memory-Zugriff durch unprivilegierte Clients.
8. **Versionierung:** kleines API-/ABI-Schema und Capability Negotiation, plattformunabhängige Semantik, spätere Backend-Optionen (DRAM / zswap / NVMe / CXL) ohne Änderung des Anwendungscodes.
9. **Echte Host-Ersparnis:** Recommendations allein sparen keinen Host-RAM; Ballooning/FPR/virtio-mem bleiben separate, nachzuweisende Mechanismen.

## 7. Forschungshypothese / Priorität

**Hauptfrage:** Wie viel mehr DRAM lässt sich bei **gleicher Anwendungs-p99-/Throughput-SLO** mit semantischen Hints einsparen als mit starkem transparentem Linux/DAMON/PSI-Tiering, und wie viel Integrationsaufwand/Runtime-Overhead kostet dies?

Weitere Hypothesen:
- Grobe Regionen/Scopes an Allokationsgrenzen erzeugen den Großteil des Nutzens bereits bei wenigen Codezeilen.
- Add-on-/Runtime-Integration erreicht einen relevanten Teil des Effekts nativer Integration für geeignete Frameworks.
- Semantik + erwartete nächste Nutzung verbessern dynamisches Prefetching, insbesondere bei Phase Changes.
- Hot/Cold-getrennte Arenen steigern den Effekt bei Hotness-Fragmentation deutlich.
- Schlechte/fehlende/manipulative Hints dürfen ein transparentes Baseline-System nicht unterbieten.

Der eigentliche **Forschungsfokus** verschiebt sich auf API-Vertrag, Adoption/Integrationsaufwand, Hint-Verlässlichkeit, Controller-Fairness und messbaren Mehrwert. Linux-Reclaim bleibt als notwendige Execution Engine / Vergleichsbasis, nicht als primäre Neuerfindung.

## 8. Geplante Deep Research – gezielte Fragen

- Welche Standards, APIs und Open-Source-Libraries existieren bereits für Application-Directed Memory Advice? `madvise`, `process_madvise`, `memkind`, PMDK, NUMA policy, managed-runtime GC hints, Redis/DB Cache Hooks.
- Eden, AIFM, OBASE, HeMem, LegoOS oder andere app-aware/object-level Far-Memory-Arbeiten: welche Konzepte übertragen sich wirklich auf normalen DRAM+zswap+NVMe?
- Existierende Extensibility-/Instrumentation-Wege ohne Fork: C/C++ Allocator Wrappers, LD_PRELOAD, JVM/JVMTI, Go-/Rust-Allocator, PostgreSQL Extension Points, Plugin-APIs.
- Welche **kleinste interoperable Hint-Semantik** reicht aus? Soft Hints statt irreführender „must pin“/„can drop“-Versprechen.
- Lokale API-Protokolle (in-process Shared Memory/Event Ring vs Unix Socket vs eBPF maps), Lebenszyklen, Overhead, Multi-Tenant Security, Versionierung, No-op Fall.
- Wie kann eine LLM-gestützte Analyse **beweisbar korrekte** Instrumentierung mit wenig Code erzeugen? Trace-based Validation, Concurrency, GC, Memory Layout.
- Open Standard Adoption / Governance: permissive Reference SDK, stabile Schnittstelle, optionale Extensions, Beispiele, kein Vendor Lock-in.

## Quellen zum Weiterverfolgen

- Linux [madvise(2)](https://man7.org/linux/man-pages/man2/madvise.2.html) und [process_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html).
- [OBASE (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/banakar): Hotness Fragmentation und Memory Layout.
- [Eden / App-Integrated Far Memory](https://github.com/eden-farmem/eden): strukturelle Inspiration, aber kein standardisierter Linux-Hint-Vertrag.
- [DAMON](https://docs.kernel.org/mm/damon/index.html) und [cgroups v2](https://docs.kernel.org/admin-guide/cgroup-v2.html): Ausführungspfade für den Controller.

*Dieses Dokument hält die gemeinsame Architekturidee fest. Quellenliste und Integrationsannahmen werden in der angekündigten vertieften Recherche systematisch verifiziert.*
