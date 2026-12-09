# Entstehungsgeschichte und Forschungspfad

**Stand:** 08.12.2026  
**Art:** Retrospektive Rekonstruktion aus den bisherigen Projektgesprächen und Repository-Dokumenten; **kein wortgetreues Chatprotokoll und keine nachträglich erfundenen Versuchsresultate**. Chronologie der Ideen ≠ Chronologie der Git-Commits (das Repository wurde erst am 08.12.2026 angelegt).

> **Leitfrage, die sich herauskristallisierte:** Können Anwendungen die *Bedeutung* ihrer Daten so vermitteln, dass Linux vorhandene Speichermechanismen intelligenter nutzt und unter denselben Leistungsanforderungen **real physischen DRAM** spart – ohne spezielle Hardware und möglichst ohne Eingriffe in die Anwendungen?

## Kurzfassung: Von MRAM zu semantischen Empfehlungen

```text
MRAM als mögliche direkte PCIe-/CXL-Speicherstufe
      |
      v
DRAM als knappe/teure Ressource, NAND als günstiges Backing
      |
      v
Was geht auf handelsüblicher Hardware schon per Linux?
      |
      v
Stock Linux: MGLRU / PSI / DAMON / cgroup v2 / zswap / NVMe
      |
      v
SLO-geregeltes Software-Tiering statt neuer Pager
      |
      v
Limit der Hotness: „oft benutzt“ ≠ „performancekritisch“
      |
      v
Offene, freiwillige semantische Recommendation API
      |
      v
Integrationshürde: Wer patcht/rekompiliert Upstream-Software?
      |
      v
Externe semantische Kataloge + u(ret)probes/USDT/Allocator-Hooks
      |
      v
Offener Recommendation-Standard + Linux-Referenzimplementierung
```

Die einzelnen Stufen werden **nicht rückwirkend als Irrtümer** bewertet. Sie sind aufeinander aufbauende Forschungsfragen: Die Hardwareperspektive lieferte die Motivation, die Linux-Analyse lieferte vorhandene Mechanik und Messmethodik, die API-Idee lieferte die Semantik, und der externe Katalog soll die Nutzbarkeit ohne upstream-Änderungen ermöglichen.

## 1. Anfang November 2026: MRAM, CXL und eine andere Speicherhierarchie

**Auslöser:** Die Frage, ob MRAM als nichtflüchtiger, schneller Speicher ein SSD-/RAM-Zwischenglied bilden könnte, gegebenenfalls direkt über PCIe oder in einer CXL.mem-Architektur. Gedanklicher Extremfall: vergleichsweise wenig lokaler DRAM, eine größere schnelle Zwischenschicht und sehr viel günstiger NAND-Speicher.

**Was daran attraktiv war:**

- Herkömmlicher DRAM bestimmt oft Kosten und Kapazitätsgrenzen, obwohl Workloads nicht alle Daten gleichzeitig latenzkritisch verwenden.
- NAND bietet deutlich größere und günstigere Kapazität, aber andere Latenzen, Schreibkosten und Zugriffsgranularitäten.
- Eine zusätzliche nichtflüchtige oder CXL-artige Schicht könnte das klassische „RAM oder SSD“-Entweder-oder aufbrechen.

**Offene Probleme:** Verfügbarkeit und Dichte geeigneter MRAM-Hardware, Kosten, Plattform-/Kernelunterstützung, Memory-vs-Block-Semantik, Page-Fault-Latenzen, Persistenz und reale Anwendungsvorteile. *„PCIe angebunden“ bedeutet nicht automatisch „CPU kann es wie RAM adressieren“.*

**Wendepunkt:** Wenn die knappe Ressource **schneller, physischer DRAM** ist, sollte vor neuen Hardwarestufen untersucht werden, wie viel sich mit **bereits vorhandener Commodity-Hardware** erreichen lässt.

**Status heute:** MRAM/CXL bleiben langfristige Hardware-Szenarien, **nicht** Voraussetzung für das Projekt und nicht Bestandteil des ersten PoC.

## 2. Dezember 2026: Software-Tiering auf normalen Linux-Servern

**Neue Hypothese:** Auf normalen DRAM-/NVMe-Systemen kann eine bessere Software-Policy mehr Workloads bei akzeptabler Leistung unterbringen.

Zunächst wurde ein Linux-/Proxmox-basiertes Tiering-System erörtert: schneller DRAM für das relevante Working Set, komprimierte/ausgelagerte kalte Pages als zweite Stufe, SSD/NVMe als Backing. Relevante Bordmittel:

- **MGLRU** für Page-Reclaim,
- **PSI** und **cgroups v2** für Speicherdruck/Budgets,
- **DAMON/DAMOS** für Zugriffsbeobachtung und Maßnahmen,
- **zswap/zram** und **NVMe Swap** für niedrigere DRAM-Residenz,
- **virtio-balloon / Free Page Reporting / virtio-mem** für mögliche spätere Host-/Gast-Koordination.

**Prinzipielle Entscheidung:** Kein eigener Page-Fault-Pfad, Swap-Treiber oder Kernel-Fork als Startpunkt. Erst Linux-intern vorhandene Mechanismen und starke Referenzen nachbauen/benchmarken; nur die **Policy-/Controller-Schicht** ergänzen, falls ein messbarer Mehrwert entsteht. Kerneländerungen bleiben als spätere gezielte Option möglich, werden nicht dogmatisch ausgeschlossen.

### Die eigentliche Messgröße wurde geschärft

Nicht bloß „weniger RSS“ oder „mehr Swap“, sondern:

> **Reduktion tatsächlich beanspruchten physischen DRAMs bei konstantem Workload und eingehaltenen p99-/Throughput-SLOs**, einschließlich CPU-, I/O-, Refault- und SSD-Schreibkosten.

Bei Proxmox gilt eine zusätzliche Einschränkung: **Guest-seitige Page-Auslagerung gibt nicht automatisch belegte Host-RAM-Seiten für eine andere VM frei.** Guest-Einsparung und Host-Rückgabe brauchen **separate Experimente**.

**Verknüpfungen:** [Forschungslage](../research/overview.md), [Baselines](../experiments/baseline-matrix.md), [Host-Rückgabe](../experiments/host-return.md), [Metriken](../experiments/metrics.md).

## 3. Deep Research I: Forschungslage und Grenzen der reinen Hotness-Steuerung

Die erste breite Recherche erweiterte die Perspektive um TMO, Senpai, PageFlex, OBASE, MDK, SOAR/ALTO, HeMem, MEMTIS, NOMAD und weitere Ansätze. Für die spätere Richtungsänderung besonders wichtig:

- Bereits bestehende Linux-Mechanismen haben einen hohen Reifegrad. Gegen schlecht konfiguriertes Stock Linux zu gewinnen wäre kein belastbarer Innovationsnachweis.
- Die tatsächlich entscheidende Zielgröße ist **Memory Savings unter SLO**, nicht nur hoher Reclaim-Durchsatz.
- **Hotness ist kein vollständiger Ersatz für die Bedeutung der Daten.** Selten genutzte Daten können für die nächste kritische Operation entscheidend sein.
- **Hotness Fragmentation:** Eine 4-KiB-Seite kann wichtige und unwichtige Objekte mischen; eine Policy kann dann nicht das eine Objekt separat auslagern.

**Neue Frage:** Woher bekommt ein Memory-Controller Informationen, die nicht aus Referenzhäufigkeiten allein ableitbar sind?

**Verknüpfung:** [Deep Research I – Repository-Synthese](../research/deep-research-2026-12-08.md).

## 4. Die erste große Richtungsänderung: freiwillige Application Recommendation API

**Idee:** Nicht der Kernel soll sämtliche Objekte semantisch verstehen müssen. Die Anwendung kennt selbst häufig Lebenszyklen, Caches, temporäre Workspaces, erwartete Zugriffe oder Rekonstruierbarkeit.

Daraus entstand die Idee eines **schlanken, optionalen und hardwareunabhängigen Empfehlungskanals**, parallel zu bestehenden `malloc`/`mmap`-Pfaden:

- Anwendung registriert einen Bereich und seine semantische Klasse (etwa latency-critical, normal, reclaim-preferred).
- Lebenszyklus-/Phasenwechsel aktualisieren Empfehlungen (will-need, no-longer-critical).
- Ein gemeinsamer Controller verbindet diese Hints mit DAMON, PSI, Refaults und Anwendungss-SLO.
- **Die Anwendung entscheidet nicht selbst über physische Page-Platzierung; Hints sind nicht autoritativ.**
- Ohne SDK oder laufenden Controller bleibt das normale Programm funktionsfähig.
- „Reclaimbar“ ist nicht mit der Befugnis gleichzusetzen, Daten **unwiederbringlich zu verwerfen**.

**Warum ein offener Standard interessant wurde:** Eine verbreitete, plattform-/hardwareunabhängige Semantik kann langfristig wertvoller sein als ein einzelner Optimierungsalgorithmus. Unterschiedliche Engines könnten dieselben Empfehlungen interpretieren.

**Anfängliche Integrationsideen:** wenige explizite API-Aufrufe, Plugin, Wrapper, Allocator-Arenen, LLM-gestützte einmalige Codeanalyse mit geprüftem Patch. Kein LLM im Kernel-/Runtime-Hotpath.

**Verknüpfungen:** [Application Recommendation Interface](../architecture/application-recommendation-interface.md), [minimales ABI](../architecture/minimum-recommendation-abi.md), [Deep Research II](../research/deep-research-application-recommendations-2026-12-08.md).

## 5. Die zweite große Richtungsänderung: Semantik außerhalb der Anwendung

**Einwand gegen die erste API-Vision:** Selbst wenn ein SDK optional ist, müssen für hochwertige Hints Softwareprojekte Code ändern und neu bauen. Endnutzer können nicht davon ausgehen, dass beliebige Upstream-Communities solche Patches akzeptieren. Forks und eigene Builds erhöhen die Adoption-Hürde.

**Neue Hypothese:** Semantische Empfehlungen können **extern beschrieben** und zur Laufzeit durch **Beobachtung von bestehenden Funktions- und Allokationspfaden** erzeugt werden.

Angedachte Bestandteile:

1. Ein Mensch oder ein **offline** eingesetztes LLM untersucht Sourcecode, Debug-Symbole, Profiling- und Laufzeit-Traces.
2. Daraus entsteht ein gemeinschaftlich teilbarer **semantischer Recommendation-Katalog** (Klassen, Lebensphasen, Prioritäten, Konfidenz).
3. Ein **versionsgebundenes Binary-Binding** referenziert konkrete Build-IDs, USDT-/uprobe-Positionen, Call-Stacks, Argumente und Return-Pointer.
4. eBPF/uprobes/uretprobes, vorhandene USDT-Probes, eventuell `LD_PRELOAD` oder Runtime-Hooks liefern Allocation-/Free-/Lifecycle-Ereignisse.
5. Ein externer Adapter erzeugt über **dasselbe ABI** die Soft-Hints, die eine Anwendung auch nativ bereitstellen könnte.
6. Ein vorsichtiger Controller entscheidet mit Stock-Linux-Telemetrie und -Aktuatoren über tatsächlich sinnvolle Reclaim-Schritte.

**Wesentliche Korrektur des anfänglichen Gedankenmodells:** Kernel-Pages oder „Datenpakete“ wissen **nicht automatisch dauerhaft**, welche Anwendungsfunktion sie erzeugt hat. Herkunft kann in bestimmten Pfaden **beim Ereignis** beobachtet werden und muss anschließend korrekt korreliert werden. Nicht jede Objektnutzung und nicht jede zukünftige Kritikalität ist extern erkennbar. Ein gepatchter Kernel löst dieses Wissensproblem ebenfalls nicht.

**Qualitäts- und Sicherheitsgrenzen:** Build-ID-/Versionsdrift, verlorene Events, Pointer-Wiederverwendung, bereits existierender Heap beim Attach, Inlining, alternative Allocators, GC, mixed Hot/Cold pages, eigene Privilegien/Overhead-Budgets. Unknown und Critical müssen konservativ geschützt werden; kein implizites destruktives Discard.

**Paradigmenwechsel:** Die native API ist nun eine **optionale präzisere Quelle**. Der Einstiegspunkt soll für passende unveränderte Linux-Anwendungen ein **installierbarer externer Adapter** sein. Das mögliche Standardisierungsgut umfasst sowohl die Recommendation-Semantik als auch das Community-fähige Katalog-/Binding-Format.

**Verknüpfung:** [Deep Research III – Repository-Synthese](../research/deep-research-externally-instrumented-2026-12-08.md).

## 6. Dritte Deep Research: Was ist schon Standard-Linux, was wäre Forschung?

Der Untersuchungsschwerpunkt verschob sich von einem neuen Paging-Mechanismus auf **bestehende Werkzeugketten**:

- Allocation-/Stack-Profiler und Instrumentierung: BCC memleak, heaptrack, LLVM MemProf, libbpf/uprobes/USDT.
- Eigene Semantik-Ebene und deklaratives Katalog-/Binding-Format.
- Page-orientierte Sicherheitsaggregation (ein kritisches Objekt kann eine ganze gemischte Page blockieren).
- Stock-Linux-Aktuatoren wie `process_madvise`, DAMOS und cgroup-Reclaim.
- `LD_PRELOAD`-/Allocator-Arenen als zusätzliche Integrationsstufe, falls normale Allokatoren ungeeignete Objektmischung erzeugen.
- Minimale Kernel-Erweiterung **erst nach messbarem Mangel** an existierenden Aktuatoren, z. B. persistente Reclaim-Priorität.

Die Deep Research bildet einen Forschungsbefund, **keinen erfolgreichen Funktionsnachweis**. Der erste PoC bleibt Observe-only, dann isolierte aktive Tests bei identischen SLOs.

## 7. Vom privaten Experiment zu einem denkbaren offenen Standard

Später wurde explizit die dreifache Motivation festgehalten:

1. Privater Nutzen: mehr Leistung pro GB im eigenen Linux-/Proxmox-Umfeld.
2. Allgemeiner Nutzen: eine offen nachnutzbare Technik für bessere Speicherressourceneffizienz.
3. Eventuell ein moderater persönlicher finanzieller Nutzen, ohne Firma/zweiten Hauptberuf als Voraussetzung.

Daraus folgt eine **noch unbeschlossene** Lizenz-/Governance-Idee: sehr einfach nutzbare offene ABI und Katalogformate; freie Referenzimplementierung; eventuell Sponsoring, geförderte Wartung, gelegentliche kommerzielle Rechte/Integrationen. Potenzielle Einnahmen sind **keine Folge der Standardisierung an sich**; eine Standardschnittstelle und die Linux-Engine sind getrennt zu betrachten.

Der Name wurde schrittweise diskutiert: RAMcommendation → RAMcomm → RAMcom; dazu MemCom, FlexMem, MemPol, RAM-Sem, TieRAM, MemProf sowie Alternativen. Es gibt **keine abschließende Projekt- oder Markenentscheidung**.

**Verknüpfungen:** [Namen/Positionierung](../strategy/project-naming.md), [Open Source/Kommerzialisierung](../strategy/open-source-and-commercialization.md).

## 8. Was bewusst *nicht* beschlossen oder bewiesen wurde

| Thema | Gegenwärtiger Status |
|---|---|
| MRAM-/CXL-Hardwarezugriff | Anstoß und optionale Zukunft, kein MVP |
| „eBPF kann beliebig Speicher verschieben“ | **Nein**; eBPF beobachtet primär, MM-Entscheidungen bleiben in bestehenden Aktuatoren |
| Beliebige Linux-Binary ohne Änderungen semantisch komplett verstehen | **Nicht bewiesen, generell nicht möglich**; abhängig von geeigneten Hooks/Profilen |
| Native API zwingend in jeder Anwendung | **Nein**, optional |
| Eigenen Pager/Kernel-Fork bauen | **Zurückgestellt**, nur bei empirisch nachgewiesener Lücke |
| Page-Purity ohne App-/Allocator-Eingriff garantieren | **Nein** |
| LLM generiert zur Laufzeit kritische Memory-Policies | **Nein**, nur offline Kandidaten-/Profilbildung mit Review |
| Automatisch positive p99-/RAM-Ergebnisse | **Nein**, bislang keine eigenen Benchmarks |
| Guest-RAM-Einsparung = Host-RAM-Freigabe | **Nein**, separate Bewertung |
| Standard, Marke und Lizenz bereits etabliert | **Nein**, Forschungsprojekt |
| Universelle API-/Katalog-Novelty, Patentfreiheit | **Nicht belegt** |

## 9. Der gegenwärtige Forschungsauftrag und mögliche Falsifikation

**Kernfrage:** Kann ein **externes semantisches Profil einer unveränderten Anwendung** unter stock Ubuntu bei einem vorgegebenen Workload mehr tatsächlichen DRAM sparen als eine **stark optimierte transparente Baseline**, ohne p99-/Durchsatz-SLO, CPU-/I/O-Budget, Stabilität oder Wartbarkeit zu verschlechtern?

**Unterhypothesen, die einzeln scheitern können:**

- Wir können bei ausreichender App-Auswahl Allocation-Site und Lifecycle mit vertretbarem Overhead reproduzierbar beobachten.
- Die erzeugten Hints enthalten **zusätzliche Information** gegenüber DAMON-/Hotness-Telemetrie.
- Hinweise sind auf ausreichend **reine Pages** abbildbar.
- Stock-Linux-Aktuatoren können den Mehrwert sicher realisieren.
- Versionsgebundene Community-Kataloge bleiben mit realistischem Aufwand wartbar.
- Das Format ist offen genug, dass mehrere Hersteller/Engines es freiwillig implementieren könnten.

**Geplanter Beleg:** starke A0/A1-Baselines; A2 Observe-only-Kosten, A3 externer Katalog, A4 Allocator/Arena, A5 native Hinweise, A6 Kernel-Erweiterung **nur bei nachgewiesener Lücke**; Memcached, PostgreSQL, RocksDB und synthetischer Ground-Truth-Test.

### Prinzip für weitere Projektentwicklung

Zu jedem neuen Wendepunkt nach Möglichkeit festhalten:

1. **Problem / Beobachtung:** Welches bisherige Modell reicht nicht?
2. **Hypothese:** Welche neue Mechanik könnte helfen?
3. **Alternativen:** Was wäre auch denkbar?
4. **Entscheidung:** Was erhält Priorität, was nur später?
5. **Evidenz:** Literatur, eigener Messwert oder ungetestete Hypothese?
6. **Falsifikationskriterium:** Was müsste passieren, damit wir den Ansatz verwerfen?

Das verhindert eine rückblickende Erfolgsgeschichte, die ursprüngliche Unsicherheiten und Alternativen unkenntlich macht.

---

**Provenance:** Narrative, redaktionelle Rekonstruktion aus Diskussionen Anfang November bis 08.12.2026 und bestehenden Repository-Dateien; exakte Wendepunkt-Zeitpunkte sind, wo nicht separat belegt, **nur ungefähr**. Zukünftige Versionen können mit Original-Chat-Exporten und Volltext-Deep-Research-Berichten verifiziert/ergänzt werden. Keine bisherige Idee ist allein durch diese Dokumentation eine belegte wissenschaftliche Neuheit oder ein Patentrechtsanspruch.


## 10. 09.12.2026: Semantics Plane statt Bindung an eine Speicherhierarchie

**Rückbezug auf den Anfang:** Die ursprünglichen Ideen mit mehreren Speicher-Hardware-Layern (DRAM, CXL/MRAM, NAND) sind nicht verschwunden. Durch die neue Recommendation-Abstraktion zeigt sich vielmehr: **Dieselben semantischen Hinweise können sowohl einem einfachen DRAM-/NVMe-System als auch einer vielstufigen CPU-adressierbaren Speicherhierarchie helfen** — jeweils mit anderen Backends und Hardwaregrenzen.

**Wesentliche Korrektur:** Nicht die CPU bekommt bei jedem Speicherzugriff ein Recommendation-Label mitgeschickt. Anwendungen oder externe Kataloge registrieren und aktualisieren **regionen-/lebenszyklusbezogene Metadaten**, die geeignete Consumer bei Platzierungs-/Reclaim-Entscheidungen berücksichtigen können. Die CPU/der Kernel verschiebt Daten nicht automatisch aufgrund der Existenz eines Hints.

**Dritter begrifflicher Wendepunkt:** Der Vergleich mit „**Kafka für Speicherbewegungen**“ führte zur präziseren Vorstellung eines **Event-Bus für Memory-Semantics**:

- Änderungsevents für registrierte Regionen/Objekte (REGISTER, UPDATE, WILL_NEED, UNREGISTER);
- eine aktuelle State-Registry für Snapshot und spätes Subscriber-Attach;
- verschiedene voneinander entkoppelte Producer und Consumer;
- nur Metadaten über Bedeutung, **nicht** das Verschieben der Nutzdaten;
- als lokaler schneller Mechanismus, ohne Apache-Kafka-Abhängigkeit.

Damit wird die offene **Memory Semantics Plane** als eigenständige Ebene zum langfristigen Projektkern; der Linux-Controller ist ihre erste konkrete Consumer-/Referenzimplementierung. Bestehende Algorithmen werden nicht ersetzt, sondern erhalten zusätzliche zu validierende Information.

**Keine Universalitätsannahme:** Nicht alle Consumer können denselben Hint sinnvoll umsetzen; CPU-adressierbares NUMA/CXL-RAM unterscheidet sich fundamental von NVMe-Swap, und Hypervisoren benötigen gesonderte Guest-/Host-Zuordnung.

**Weiterführung:** [Memory Semantics Plane](../architecture/memory-semantics-plane.md). Die Entscheidung steht als Architekturvision; technisch noch nicht implementiert.
