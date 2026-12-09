# Linux Memory Efficiency & Software Tiering Research

**Ziel:** Mehr nutzbare Serverleistung pro Euro aus vorhandener x86-Hardware erzielen – ohne CXL, Spezial-Controller oder Kernel-Fork.

## Forschungsfrage
Wie viel physischer DRAM lässt sich bei einem definierten Anwendungs-SLA durch adaptive Kombination vorhandener Linux-Mechanismen einsparen? Gemessen werden Durchsatz, p95/p99, PSI-Stalls, CPU-Overhead und SSD-Write-Amplification.

## Bestehende Bausteine
- **PSI / cgroups v2**: Speicherdruck und container-/prozessbezogene Budgets
- **MGLRU**: generationenbasierte Seitenauswahl
- **DAMON / DAMOS**: Zugriffsbeobachtung und gezieltes Reclaim
- **zswap / zram**: komprimierter RAM vor bzw. statt SSD-Swap
- **NVMe Swap**: persistentes Backing für kalte anonyme Seiten
- **Proxmox / KVM Ballooning**: später Rückgabe physischer RAM-Kapazität an den Host

## Vorgehen
1. Unveränderten Linux-Standard messen (Baseline).
2. Einzelne vorhandene Mechanismen isoliert evaluieren.
3. Adaptiven Userspace-Policy-Agenten implementieren und auf Stabilität testen.
4. Unterschiedliche Zugriffsmuster, Working Sets und wechselnde Hotspots benchmarken.
5. Erst danach Host-seitiges VM-Memory-Budgeting erforschen.

## Dokumente
- [**Entstehungsgeschichte und Forschungspfad**](history/idea-evolution.md)
- [**Vollständiger Chatverlauf als Originalexport (04.11.–09.12.2026)**](history/conversations/2026-11-04-to-2026-12-09-mram-to-memory-semantics-full-chat.md) — unbearbeitetes Markdown-Archiv, ergänzt die redaktionelle Entstehungsgeschichte; enthält persönliche Angaben aus dem Gespräch, da das Repository öffentlich ist. — von MRAM/CXL über Linux-Tiering und Application-Hints bis zu externen Katalogen; Wendepunkte, verworfene Wege und offene Annahmen
- [Forschungsarbeiten](research/papers.md)
- [Open-Source-Projekte](research/projects.md)
- [Linux-Mechanismen](research/kernel-primitives.md)
- [Policy-Architektur](architecture/policy-controller.md)
- [Proxmox-Testplan](experiments/proxmox-vm-plan.md)
- [Messgrößen](experiments/metrics.md)
- [Backlog](BACKLOG.md)

## Wichtige Abgrenzung
Innerhalb einer VM ausgelagerte Speicherseiten bedeuten **nicht automatisch**, dass Host-RAM für andere VMs verfügbar wird. Guest-seitiges Reclaim und Host-seitige Speicherzuteilung sind getrennt zu messen.

## Sicherheit
Öffentliches Forschungsrepo: keine Zugangsdaten, IP-Konfigurationen, persönlichen Daten oder internen Benchmarks einchecken. Speicherdruck-Experimente ausschließlich in isolierten VMs.

Stand: 2026-12-08. Quellen und Resultate sind von eigenen Hypothesen zu trennen.
---

## Deep Research — 08.12.2026

Die ursprüngliche Seed-Sammlung wurde durch eine breite systematische Recherche erweitert:

- **[Forschungsbericht und Synthese](research/deep-research-2026-12-08.md)**: PageFlex, MDK, OBASE, SOAR/ALTO, Chrono, Leap, MEMTIS, HeMem, TPP, NOMAD, ScaleSwap, HyperAlloc und weitere.
- **[Wissenschaftliche Quellenmatrix](sources/papers.csv)** (26 Einträge) und **[Open-Source-Projektmatrix](sources/projects.csv)** (13 Einträge); **kein** Wartungs-/Lizenzstatus wird ohne Prüfung als verifiziert behauptet.
- **[Algorithmenvergleich](research/policy-algorithms.md)** und **[Negative Resultate](research/negative-results.md)**.
- **[Feedback-Regler](architecture/feedback-loop.md)**, **[Aktuatorauswahl](architecture/actuator-selection.md)** und **[Guest/Host-Koordination](architecture/guest-host-coordination.md)**.
- **[Starke Benchmark-Baselines](experiments/baseline-matrix.md)**, **[Memory Performance Curves](experiments/memory-performance-curves.md)**, **[Hotness-Fragmentation-Test](experiments/hotness-fragmentation.md)**, **[Prefetch-Test](experiments/prefetch.md)**, **[Host-RAM-Rückgabetest](experiments/host-return.md)** sowie **[Reproduzierbarkeit](experiments/reproducibility.md)**.

### Aktualisierte Leitidee

Nicht den Linux Memory Manager ersetzen: **Kernelmechanik verwenden und nur die Policy intelligent steuern.** Die Zielfunktion ist maximale *tatsächlich nutzbare* DRAM-Einsparung **bei eingehaltenem Anwendungss-SLO**, CPU-/SSD-Write-Budget und kontrolliertem Host-RAM-Verbrauch. Zuerst muss unser Agent gegen **DAMON_RECLAIM mit nativer PSI-Autotune** und andere starke Baselines bestehen.

**Status:** Literaturrecherche und Versuchsdesign. Kein eigener Software-Agent, keine Messresultate, kein Deployment auf Produktionssystemen.

---

## Neue Hauptausrichtung: offene Application Recommendation API (08.12.2026)

**Primärer Entwicklungs- und Forschungsfokus:** Eine **freiwillige, offene und schlanke Empfehlungsschnittstelle** erlaubt Anwendungen, semantische Speicher-Hints zu registrieren und bei Zustandswechseln zu aktualisieren. Der normale Speicherpfad (malloc/mmap, Linux Paging/Reclaim) bleibt unverändert. Unser Tiering Controller interpretiert die **optionalen Empfehlungen** zusammen mit PSI, DAMON, Refaults und Anwendungss-SLO. **Ohne Controller oder ohne App-Integration muss die Anwendung normal laufen.**

**Integration nach Wahl:** kein Eingriff (transparent), Add-on/Plugin, Framework-/Allocator-Wrapper, wenige manuelle API-Aufrufe, einmalig LLM-gestützte Codeanalyse mit reviewed Instrumentierung oder spezialisierte Hot/Cold-Memory-Arenen. **Kein LLM zur Laufzeit.** Die API soll unabhängig von Integrationsart und Speicherhardware sein.

**Diese Arbeit hat ab sofort höhere Priorität als die Entwicklung immer raffinierterer rein transparent arbeitender Kernel-Heuristiken.** Die bisherige Linux-Tiering-Forschung bleibt wichtig als Execution Layer und wissenschaftlich starke Vergleichsbasis.

- [**Konzept / API / Integrationswege**](architecture/application-recommendation-interface.md)
- [**Forschungsrichtung und offene Fragen**](research/application-aware-direction.md)
- [**Experiment: echter Zusatznutzen von Hints**](experiments/application-hints-evaluation.md)

**Status:** Architekturvision, noch keine implementierte oder etablierte Standardschnittstelle. Der nächste geplante Arbeitsschritt ist eine eigene Deep Research zu genau diesem Application-Aware-/Cooperative-Memory-Tiering-Ansatz.


## Deep Research: Application-aware Recommendation Tiering (08.12.2026)

Die zweite, auf semantische Application-Hints und **Standard-Linux-/eBPF-Add-on-Machbarkeit** fokussierte Deep Research ist abgeschlossen und in folgenden Dokumenten strukturiert abgelegt:

- [Forschungsbericht: Recommendation Tiering](research/deep-research-application-recommendations-2026-12-08.md) — Kernbefunde, Neuheit, existierende APIs, eBPF-Grenzen, OSS-Anwendungen, Roadmap, Primärquellen
- [Stock-Linux-/Ubuntu-Capability-Matrix](research/stock-linux-capability-matrix.md) — Linux-/Ubuntu-Fähigkeiten, Sicherheits-/Rechtefragen, Read-only Feature-Probe
- [Minimale Recommendation API v0](architecture/minimum-recommendation-abi.md) — Hardware-unabhängige Semantik, Region-Lifecycle, no-op/USDT/IPC, Discard-Verträge
- [Ubuntu A/B-PoC](experiments/stock-ubuntu-recommendation-poc.md) — Memcached, transparente vs. externe vs. native Hints, isolierte Tests, Metriken und Rollback
- [Literatur- und OSS-Matrix](sources/application-aware-literature-matrix.csv) — Quellen-/Projekt-Links als CSV

**Forschungsfazit:** Für einen ersten PoC reichen voraussichtlich reguläre Linux-APIs: PSI, cgroup v2, DAMON, eBPF/uprobes und `process_madvise()`. Eine langfristige **persistente, advisory per-region Reclaim-/Residency-Priority** ist die wichtigste identifizierte Lücke, aber Kerneländerungen sollen erst auf Basis konkreter Benchmarks entworfen werden. **Noch kein PoC implementiert oder ausgeführt.**


---

## Deep Research III: Externally Instrumented Recommendation Tiering (08.12.2026)

**Aktueller Architekturstand (präzisiert die obige API-first-Formulierung):** Die Recommendation-API ist ein **gemeinsames semantisches ABI** zwischen Informationsquellen und Controller, **keine Pflicht zur Codeänderung der Zielanwendung**. Zusätzlich zu nativen Hints können externe, von der Community gepflegte **semantische Kataloge** auf unveränderte Linux-Binaries gebunden werden. `eBPF/uprobes/USDT` beobachten Allocation- und Lifecycle-Events; ein Runtime-Adapter wandelt diese in Soft-Hints um. Die Engine kombiniert sie mit DAMON, PSI, Refaults und Workload-SLOs. Das LLM unterstützt nur **offline** beim Erstellen/Prüfen eines Katalogs.

- [**Deep Research III: Extern instrumentierte Empfehlungen**](research/deep-research-externally-instrumented-2026-12-08.md) — ausführliche redaktionelle Ergebnisübernahme, Quellen, Related Work, Linux-Capability-Matrix, externer Katalog, Sicherheit, Memcached-/PostgreSQL-/RocksDB-PoC und A0–A7-Testplan
- [**Namens- und Positionierungsüberlegungen**](strategy/project-naming.md) — RAMcommendation, RAMcomm, RAMcom, MemCom, FlexMem, MemPol, RAM-Sem, TieRAM, MemProf sowie Alternativen; **noch keine finale Wahl**
- [**Open Source, Lizenzierung und Kommerzialisierung**](strategy/open-source-and-commercialization.md) — persönlicher Nutzen, offener Standard, Sponsoring, optionale Lizenzierung, Beitragendenrechte und rechtliche Prüfpunkte; **keine Lizenzentscheidung**

**Neuer Prioritätspfad:** (A2) observe-only externer Adapter → (A3) konservatives Stock-Linux-Tiering gegenüber starker transparenter Baseline → (A4) nur bei Bedarf Allocator-Wrapping/Page-Purity → (A5) native App-Hints als optionale Referenz → (A6) minimaler Kernelpatch erst bei nachgewiesener Aktuatorlücke.

**Unverändert wichtig:** Keine eigenen Benchmarks und keine produktionsreife Implementierung. Vollständige Deep-Research-Originalausgaben und Repository-Synthesen sind getrennte Dokumenttypen. Das Repository hat weiterhin keine ausgewählte Gesamt-Open-Source-Lizenz; die Diskussion in `strategy/` erteilt keine Nutzungsrechte.


---

## Langfristige Architekturvision: Hardwareunabhängige Memory Semantics Plane (09.12.2026)

**Neuer architektonischer Kern:** Die Recommendation-API liefert **semantische Metadaten** über Wichtigkeit, erwartete Wiederverwendung und Lebenszyklus von Speicherregionen. Eine offene **Producer-/Consumer-Ebene** ermöglicht mehreren unabhängigen Controllern die Nutzung, ohne dass Anwendung, Katalog oder API eine konkrete Speicherhardware auswählen müssen.

- **Producer:** Native SDKs, vorhandene App-/Runtime-Hooks und externe, versionsgebundene Community-Kataloge.
- **Semantics Plane:** Metadaten-Events für Zustandsänderungen **plus** aktuelle, konsistente State-Registry (Snapshot + Deltas).
- **Consumer:** Linux-Reclaim, NUMA-/CXL-Platzierung, zswap-/NVMe-Strategien, später ggf. Hypervisor-/weitere Hardware-Backends.
- **Prinzip:** Keine Datenbewegung durch das Protokoll; **keine per-CPU-Load/Store-Tags**. Ein Consumer entscheidet selbst und validiert Hints anhand realer Telemetrie/SLOs.

**[Architektur: Memory Semantics Plane](architecture/memory-semantics-plane.md)** — begriffliche Kafka-Analogie (nicht Kafka als Abhängigkeit), Events/Registry, V0-Envelope, Hardware-/Backend-Beispiele, Sicherheits- und Lifecycle-Grenzen, vorgeschlagene Roadmap.

**Strategische Einordnung:** Der offene semantische Standard und die Community-Kataloge sind mögliche langfristige Hauptbeiträge; die Linux-Tiering-Engine ist die erste Referenzimplementierung. Mehrere Tiers (DRAM, CXL, NVMe) können profitieren, erfordern aber jeweils eigene Platzierungs-/Migrationstechniken und bei Host/Guest zusätzliche Mapping-Information. **Noch kein Standard und kein technischer Leistungsnachweis.**
