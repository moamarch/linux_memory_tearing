# Forschungs-Backlog

## P0 – Grundlagen
- [ ] Kernel/Host/Guest-Inventar erfassen
- [ ] Baseline-Workload definieren und gegen bestehendes Linux messen
- [ ] PSI, cgroup v2, MGLRU, DAMON, zswap-Versionen prüfen
- [ ] NVMe- und Host-Cache-Verfälschungen kontrollieren

## P1 – Vergleich
- [ ] Senpai/PSI-Policy verstehen und replizieren
- [ ] DAMO/DAMOS-Policies isoliert testen
- [ ] Workloads: uniforme, Zipf-verteilte und wechselnde Hotspots
- [ ] Gästeseitige Durchsatz-, p99-, Swap- und CPU-Kosten messen

## P2 – Eigene Steuerung
- [ ] SLA-gesteuerte Regelung mit Cooldowns und Rollback
- [ ] Prefetch- und Page-Cache-Optimierungen getrennt untersuchen
- [ ] Benchmarks reproduzierbar automatisieren

## P3 – Host/Virtualisierung
- [ ] Proxmox Ballooning und Host-RAM-Rückgewinnung evaluieren
- [ ] Mehr-VM-Fairness und Konkurrenzlast
- [ ] Kostenmodell: €/GB, Energie, SSD-Verschleiß
- [ ] CXL als optionale spätere Speicherstufe
---

# Erweiterter Backlog aus Deep Research (08.12.2026)

## P0 – Valide Ausgangslage und starke Baselines
- [ ] Guest-Kernel-Version / DAMON/DAMOS sysfs / Quota-Autotune-Capabilities read-only prüfen
- [ ] Originalpaper PageFlex, MDK, OBASE und Kernel-DAMOS-Quota Goals anhand der Quellenmatrix nachlesen
- [ ] Reproduzierbaren synthetischen Test mit Zipf und Sliding Hotset erstellen
- [ ] Standard-Linux/MGLRU mit normalem NVMe Swap und separat zswap benchmarken
- [ ] `memory.high`, `memory.reclaim`, DAMON_RECLAIM und PSI-Quota-Autotune vergleichen
- [ ] Senpai/TMO-artige PSI-Userspace-Policy als starke externe Baseline
- [ ] Memory Performance Curves inkl. p99-/Throughput-SLO erzeugen
- [ ] Hotness-Fragmentation (gepackt vs. verstreut) explizit als Negativtest

## P1 – Forschungsbeitrag statt Kernel-Nachbau
- [ ] Multi-Signal-Regler (Anwendungs-p99/Throughput + PSI + Refaults)
- [ ] DAMOS selektives Reclaim vs. reines Mengen-Reclaim, gleiche SLOs
- [ ] Kontrollierte Hyperbolic-/LFU-/LIRS-artige Score-Vergleiche mit Trace-Replay
- [ ] Swap-Readahead-`page-cluster`-Sweep vor Entwicklung eigenen Prefetchers
- [ ] Leap-artige Prefetch-Trends mit separatem NVMe-Read-Amplification-Budget
- [ ] zswap-Pool-/Compressor-Tradeoff CPU vs. SSD-I/O dokumentieren

## P2 – Echte Host-/Mehr-VM-Wirkung
- [ ] virtio-balloon / Free Page Reporting / virtio-mem-Fähigkeit konkret in Proxmox prüfen
- [ ] Host-QEMU PSS und nutzbare Host-RAM-Kapazität separat nachweisen
- [ ] Zwei VMs mit phasenverschobenen Hotsets und SLO-Budgets
- [ ] Doppel-Paging, Host-ZFS-ARC-Effekt und Host-Swap beobachten
- [ ] Forschungsartifacts Chrono / SOAR / OBASE / HyperAlloc und deren Lizenzen prüfen

## P3 – Optionale vertiefte Forschung
- [ ] Per-Page-eBPF-Policy nur bei nachweisbarem DAMON/cgroup-Limit
- [ ] CXL-/NUMA-Emulation als getrennte Forschungsfrage
- [ ] SSD-Wear- und Capacity-/TCO-Modell mit echten Schreibvolumina

**Startdokumente:** [Deep-Research-Bericht](research/deep-research-2026-12-08.md), [Baselines](experiments/baseline-matrix.md), [Reproduzierbarkeit](experiments/reproducibility.md), [Papers CSV](sources/papers.csv).

---

# Neuer Primär-Backlog: Offene Application Recommendation API

## A0 – Grundkonzept und Forschung (jetzt Priorität)
- [ ] Eigene vertiefte Deep Research zu Application-Directed / Cooperative / Semantic Memory Tiering, existierenden APIs, SDKs und App-Integration
- [ ] Bestehende `madvise`, `process_madvise`, memkind, MADON/DAMOS, App-Hint-Projekte und Runtime-Schnittstellen auf Lücken und Kompatibilität prüfen
- [ ] Minimales offenes Hint-Modell festlegen: Klasse, Region/Scope, Lebenszyklus, optionale Deadline und Confidence, kein Datenverlustversprechen
- [ ] No-op-SDK ohne Controller; Versionierung, Capability Negotiation, Sicherheits- und Fairnessregeln
- [ ] Implementierungsoptionen vergleichen: Bibliothek, Unix Socket, Shared-Memory/Event-Ring; kein synchrones Request-Hotpath-I/O

## A1 – Niederschwellige freiwillige Integration
- [ ] OSS-Testanwendung mit zentralen Cache-/Allocator- oder Plugin-Hooks auswählen
- [ ] Add-on/Plugin/Wrapper für geeignete Anwendungen erforschen; Grenzen bei Closed-Source-Binaries dokumentieren
- [ ] Entwickler-API mit wenigen Region-Register/Update/Unregister-Aufrufen prototypisieren
- [ ] Einmalige LLM-Analyse als **optionalen** Instrumentierungsassistenten testen; Review, Profiling und Tests verpflichtend
- [ ] Memory-Arenen als tieferen Integrationsweg für Hotness Fragmentation untersuchen

## A2 – Wissenschaftlicher Mehrwert und Adoption
- [ ] Fairer Vergleich unveränderte App vs. grobe Hints vs. Add-on vs. native Hints vs. LLM-Patch vs. Arenen
- [ ] SLA-konforme DRAM-Einsparung **und Integrationsaufwand/Runtime-Overhead** gemeinsam messen
- [ ] Controller bei fehlenden, fehlerhaften oder manipulierten Hints und ausgefallenem SDK robust halten
- [ ] README-Beispiele / SDK-Referenz / klare offene Lizenz und minimale Abhängigkeiten entwickeln
- [ ] Host-RAM-Freigabe erst als separate Konsolidierungsstufe nachweisen

**Architektur:** [application-recommendation-interface.md](architecture/application-recommendation-interface.md). **Versuchsplan:** [application-hints-evaluation.md](experiments/application-hints-evaluation.md).

Der bisherige P0–P3-Backlog für Linux-Tiering bleibt als **technische Grundlage und Vergleichsbasis** bestehen, nicht als alleiniger Projektfokus.


## Deep Research vom 08.12.2026 — konkrete Folgeschritte

- [x] Breite Literatur-/Linux-API-Recherche zu Application Recommendations, eBPF und Linux-Erweiterungsgrenzen; [Bericht](research/deep-research-application-recommendations-2026-12-08.md)
- [x] Repository-Synthese, [Capability-Matrix](research/stock-linux-capability-matrix.md), [API-v0-Entwurf](architecture/minimum-recommendation-abi.md), [PoC-Versuchsplan](experiments/stock-ubuntu-recommendation-poc.md)
- [ ] Stock-Ubuntu Feature-Probe auf der konkreten Test-VM durchführen; Kernel-Konfiguration und Privilegien dokumentieren
- [ ] Memcached + memtier_benchmark: reproduzierbare A0-Stock-Baseline mit p99-/Throughput-SLO erheben
- [ ] Observe-only eBPF/uprobes auf dem exakten Memcached-Build testen, CPU-Overhead messen
- [ ] Userspace-Controller mit begrenzter cgroup-/`process_madvise`-Aktuation und Rollback prototypisieren
- [ ] Externe semantische Adapter gegen freiwillige native Hint-API (identische App/Workloads) vergleichen
- [ ] Minimales ABI-Schema und Sicherheit/Region-Lifecycle vor Implementation finalisieren
- [ ] Nur bei gemessenem Bedarf: Arena-/Runtime-Integration und kleine Kernel-Priority-ABI erforschen

**Nicht erledigt:** Implementierung oder reale Performance-Verifikation. Alle Publikations-Ergebnisse als Aussagen der Autoren kennzeichnen.


---

## Deep Research III: externer Katalog + Projektstrategie (08.12.2026)

- [x] Dritte Deep Research zu extern abgeleiteten Empfehlungen, Related Work, Stock-Ubuntu-Grenzen, object-to-page mapping, Community-Katalogen und Integrationsstufen auswerten: [Bericht](research/deep-research-externally-instrumented-2026-12-08.md)
- [x] Namensdiskussion und offene Positionierungsfragen dokumentieren: [Naming](strategy/project-naming.md)
- [x] Drei Projektziele und Lizenz-/Finanzierungsoptionen dokumentieren: [Open Source und Commercialization](strategy/open-source-and-commercialization.md)
- [ ] **Erste technische Priorität:** synthetische Ground-Truth-Anwendung und Memcached exakten Build (ELF Build-ID/Probe-Offsets) festlegen.
- [ ] Read-only libbpf/u(ret)probe-Adapter: Allocation-Context, Return-Pointer, Lifecycle, Free, Generation, Eventverlust, bounded Overhead.
- [ ] Exaktes deklaratives Katalogschema in *semantisches Profil* + *versionsgebundenes Binary Binding* aufteilen.
- [ ] Sicherheitsmodell für Community-Profile: whitelist Probes/Argumente, keine Nutzdaten, Signatur-/Build-ID-Prüfung, CPU/Event-Budget, Observe-only-Probephase.
- [ ] Strikte live-attach-Regel: alter Heap ist UNKNOWN; fehlende Events/lifecycle gaps senken Confidence, aktive Aktionen aussetzen.
- [ ] Page-Aggregation: Critical/Unknown schützen; Page-Purity/Coverage/THP/Pointer-Reuse messen; keine destruktiven Discard-Hints extern ableiten.
- [ ] A0/A1/A2/A3 vergleichen: **tatsächlich freigesetzter DRAM bei gleichem p99-/Throughput-SLO**, separate Instrumentierungs-/SSD-/CPU-Kosten und VM-Host-Rückgabe.
- [ ] PostgreSQL-MemoryContexts und RocksDB-Cache-Rollen als unterschiedliche semantische zweite/dritte Anwendungen prüfen.
- [ ] A4-Wrapping/Arenen erst bei belegter Page-Purity-Lücke; A5 native API als optionale Referenz; A6 Kernel-Erweiterung nur bei klarer Aktuatorlücke.
- [ ] Repo-/Lizenzstatus, Arbeitgeber-IP-Abgrenzung und Contributor-Regeln **vor Veröffentlichung von Code** klären.
- [ ] Für RAM-Sem/TieRAM/RAMcom und weitere Namen systematisch GitHub-, Domain-, Package- und Marken-Kollisionen prüfen; **noch keine Umbenennung**.
- [ ] Die **Originalausgabe** der dritten Deep Research gegebenenfalls getrennt von dieser redaktionellen Repo-Synthese als `.md` archivieren.

**Reihenfolge:** Der frühere Backlog zu App-SDKs bleibt ein möglicher späterer Integrationspfad, **nicht** mehr der notwendige erste Schritt. Der externe, unveränderte-Binary-PoC hat jetzt Vorrang.


---

## Neue Querschnittsarchitektur: Memory Semantics Plane (09.12.2026)

**Spezifikation:** [architecture/memory-semantics-plane.md](architecture/memory-semantics-plane.md)

- [x] Hardwareunabhängige semantische Hint-Ebene von Linux-/NUMA-/CXL-/NVMe-Aktuatoren konzeptionell trennen.
- [x] Producer/Consumer-Architektur mit lokaler Event-Stream- und State-Registry-Idee dokumentieren.
- [ ] **Kernvertrag V0:** Region-/Scope-Identität, Prozessinstanz, Generation, TTL, Confidence, source, Klassen und Extension-Regeln konsolidieren.
- [ ] **Transportvergleich:** simple lokale IPC vs Shared-Memory-Ring/Registry; keine Kafka-/Broker-Vorgabe.
- [ ] **Lifecycle-Modell:** REGISTER/UPDATE/WILL_NEED/UNREGISTER, Ownership, verlorene Events, Sequenznummern, Snapshot+Delta-Ordering und Consumer-Restart.
- [ ] **State-Registry-PoC:** Snapshot und fortlaufende Änderungen ohne Race oder veraltete Pointer; bounded memory/event budget.
- [ ] **Multi-Producer-Konflikte:** native vs. externe Hints, gesicherte Region-Ownership; unbekannte/kritische Seiten konservativ schützen.
- [ ] **Single-Actuator-Ownership** für V0, read-only Mehrfach-Consumer erlauben; konkurrierende Consumer als späteres Governance-Thema.
- [ ] Minimalen semantischen Nutzen gegenüber DAMON-/PSI-Baselines **empirisch** belegen, bevor API- und Bus-Komplexität ausgebaut wird.
- [ ] NUMA-/CXL-spezifischen zweiten Consumer nur mit geeignetem Testsystem und eindeutigem Placement-Modell angehen.
- [ ] Hypervisor-/Guest-Host-Nutzung als getrenntes Forschungsproblem mit explizitem Adress-/Identitäts-Mapping dokumentieren.
- [ ] Standardschnittstelle und mögliche spätere Lizenz-/Governance-Struktur unabhängig vom Linux-Controller halten.
