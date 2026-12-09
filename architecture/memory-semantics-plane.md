# Memory Semantics Plane — hardwareunabhängige Recommendations und Consumer

**Stand:** 09.12.2026  
**Status:** Architekturvision und zu überprüfende Designentscheidungen; **kein bestehender Standard, keine implementierte oder vermessene Engine**.  
**Leitsatz:** **Applications express memory meaning; consumers decide placement and movement.**

## 1. Wesentlicher Perspektivenwechsel

Das Projekt begann mit mehrstufigen physischen Speicherhierarchien (DRAM, CXL/MRAM, NAND) und einer Linux-Swap-/Tiering-Optimierung. Die neu entwickelte **Recommendation-Ebene ist davon logisch unabhängig**: Sie übermittelt Informationen über die *Bedeutung und erwartete Nutzung* von Speicher, statt Entscheidungen über konkrete Speicherhardware vorzuschreiben.

Es ist derselbe semantische Datensatz, gleichgültig ob ein System
- nur DRAM und SSD-/NVMe-Swap verwendet,
- DRAM, zswap/zram und NVMe kombiniert,
- mehrere NUMA-Knoten oder CPU-adressierbaren CXL-Speicher besitzt,
- künftige persistente bzw. neuartige Memory-Tiers einsetzt,
- die Informationen zusätzlich in einem Hypervisor oder weiteren Controllern auswertet.

**Neue Kernthese:** Ein offenes, interoperables **Memory Semantics Plane** kann langfristig wertvoller und breiter anwendbar sein als ein einzelner Tiering-Algorithmus. Das bisherige Linux-Tiering-System wird zur **ersten Referenzimplementierung / einem Consumer**, nicht zur Definition des Standards.

Eine Empfehlung ist **kein Befehl und keine Garantie**: Sie ist zusätzliche, potenziell nützliche Information. Kernel-/Runtime-Telemetrie, SLO und Kapazitäts-/Latenzkosten behalten das letzte Wort. Falsche oder überholte Hints dürfen nicht blind befolgt werden.

## 2. Analogie zu Kafka — ausdrücklich *für Semantik*, nicht für Speicherbewegungen

**Mentales Modell:** Ein leichtgewichtiger lokaler Event-Bus zwischen Produzenten von semantischen Speicherinformationen und unterschiedlichen *Consumers*.

- **Producer:** optionales natives SDK, Anwendungsplugin, vorhandene Runtime-Hooks oder **externer Katalog-Adapter** mit eBPF/uprobes/USDT; auch Profiling-/Analysewerkzeuge.
- **Semantics Plane:** versionierter Ereignis-/Zustandsvertrag, Normalisierung, Ownership, Herkunft, Gültigkeit, Confidence.
- **Consumer:** Linux-Reclaim-Controller, NUMA-/CXL-Placement, zswap-/NVMe-Strategie, hypervisor- oder plattformspezifische Optimierung, beobachtende Tools.
- **Execution/Actuation:** liegt ausschließlich im jeweiligen Consumer/OS-Backend; **Speicherdaten werden nicht über den Bus übertragen**.

```text
Unveränderte Anwendung              Native Integration / Runtime
          |                                      |
   Community-Katalog                       SDK / USDT / Plugin
   + Binary Binding                              |
          |                                      |
       u(ret)probes ------------------------------+
          |                  PRODUCERS
          +----------------------+ 
                                 |
                     normalized semantic events
                                 |
                    +------------v------------+
                    | Memory Semantics Plane  |
                    | - versionierte Events   |
                    | - aktuelle State View   |
                    | - Region-/Generation-ID |
                    | - TTL / Confidence      |
                    | - Ownership / ACL       |
                    +------------+------------+
                                 |
                     optionale Consumer-Views
             +-------------------+-------------------+
             |                   |                   |
       Linux Reclaim        NUMA / CXL          Hypervisor
       DAMON, PSI,          Placement /         guest/host
       cgroup, zswap        Migration            coordination
             |                   |                   |
             v                   v                   v
        DRAM/NVMe            DRAM/CXL RAM       host memory policy
```

**Nicht Apache Kafka selbst:** Ein Broker mit Netzwerk-/Disk-Persistenz, verteilten Consumer Groups und schweren Delivery-Semantiken ist für häufige lokale Memory-Hints meist unnötiger Overhead. Kafka ist nur eine verständliche **Publish/Subscribe- und Event/State-Analogie**. Relevante Mechanismen müssen gegen einfache direkte IPC evaluiert werden.

## 3. Warum Events *und* eine State-Registry?

Ein Consumer benötigt vor allem den **heute gültigen Zustand**, nicht jede historische Änderung. Ein neuer oder neu gestarteter Consumer muss eine konsistente Momentaufnahme abonnieren können; Replay aller bisherigen Ereignisse ist kein zwingender Teil des Standards.

**Zwei getrennte, zusammengehörige Funktionen:**

1. **Event-Stream:** nur *Änderungen* und Invalidierungen, beispielsweise `REGISTER`, `UPDATE`, `WILL_NEED`, `UNREGISTER`; mögliche Implementierung via lokaler Shared-Memory-Ring, IPC/Unix-Domain-Socket, eBPF-Ringbuffer als Producer-Transport.
2. **State-Registry:** materialisierte Sicht gültiger Regionshinweise mit Owner, Prozessinstanz, generation, TTL, address range, source, confidence und sequencing; bei Consumer-Start ein Snapshot, danach Deltas.

**Transport und Vertrag strikt trennen:** Es kann mehrere Transport-Backends und mehrere Consumer geben. Eine lokale Implementierung kann auch mit direktem IPC beginnen; ein vollständiger zentraler Broker ist **kein MVP-Zwang**.

### Beispiel für den logischen Informationsfluss

```text
REGISTER   region=4711 gen=8 class=LATENCY_CRITICAL ttl=30s
UPDATE     region=4711 gen=8 class=RECLAIM_PREFERRED
WILL_NEED  region=4711 gen=8 lead_time=500ms confidence=0.7
UNREGISTER region=4711 gen=8
```

Dies sind **semantische Ereignisse**, keine Anweisung „schiebe Bytes auf SSD“ und keine Aussage, dass ein einzelner Datensatz mit seinem physikalischen Page-Layout übereinstimmt.

Ein `WILL_NEED`-Hinweis kann je nach Consumer z. B. eine geeignete NUMA-Erstplatzierung, proaktives Warmhalten oder ein kontrolliertes Prefetch begünstigen; im NVMe-Fall braucht das OS beim tatsächlichen Zugriff weiterhin die notwendige Page-Fault-/Swap-In-Mechanik.

## 4. Semantisches Datenmodell statt Speichertechnologie

**Nicht so:**

```c
recommend_tier(ptr, CXL_MEMORY);  // an die konkrete Hardware gebunden
```

**Sondern konzeptionell:**

```c
recommend_region(ptr, bytes, {
    .importance = LATENCY_SENSITIVE,
    .expected_reuse = SOON,
    .lifetime = TEMPORARY,
    .confidence = 0.8
});  // Pseudocode, keine implementierte C-API
```

Eine minimale interoperable V0-Semantik sollte möglichst kleine, aber nützliche Klassen unterscheiden:

| Feld | Bedeutung | Wichtige Einschränkung |
|---|---|---|
| Region / Scope | welchem Objekt/Adressbereich die Aussage gilt | virtuelle Adressen nur in definierter Prozessinstanz gültig |
| `importance` oder `latency_sensitivity` | Latenzkritikalität | nicht gleich Zugriffshäufigkeit |
| `expected_reuse` / `will_need` | erwartete zeitliche Wiederverwendung | Prognose, kein Garantietermin |
| `lifetime` / Phase | erwartete Lebensdauer/Lifecycle | darf stalen, muss invalidiert werden |
| `reclaim_preference` | relative Eignung für Reclaim | nicht automatisch Datenverlust erlauben |
| `reconstructibility` | kostengünstig neu erzeugbar | **keine Discard-Autorität** ohne expliziten sicheren Vertrag |
| `confidence` | Aussagegüte | für extern erschlossene Semantik besonders relevant |
| `source` / `generation` / `ttl` | Herkunft, Pointer-Reuse, Verfall | zwingend für korrekten aktuellen Zustand |

Ein Consumer kann nur die Felder nutzen, die er versteht, und muss unbekannte Erweiterungen definiert ignorieren. Anforderungen sollen **hardwareunabhängig** bleiben, während eine optional separate Capability-Abfrage die Fähigkeiten eines Consumers anzeigen könnte.

### Illustratives Envelope-Format (kein finaler ABI-Beschluss)

```json
{
  "schema": "memory-semantics/v0-draft",
  "event": "UPDATE",
  "producer": "external-catalog",
  "process_identity": "opaque-process-instance-id",
  "region_id": "4711",
  "generation": 8,
  "sequence": 2031,
  "address": "process-local-virtual-range",
  "length_bytes": 65536,
  "recommendation": {
    "latency_sensitivity": "high",
    "expected_reuse": "soon",
    "reclaim_preference": "avoid"
  },
  "confidence": 0.7,
  "ttl_ms": 30000
}
```

Das Datenschema muss einen **transportneutralen stabilen Core** und gegebenenfalls hostlokale Erweiterungen trennen. Prozess- und Adress-Handles sind nicht portabel zwischen Maschinen oder unverbundenen virtuellen Adressräumen; für Host/Guest braucht es eine **zusätzliche explizite Mapping-/Trust-Schicht**. Ein Host kennt aus einem nackten Gast-Pointer keine passende Host-Page.

## 5. Verschiedene Hardware-Backends — gleicher Hint, andere Wirkung

| Backend | Mögliche Nutzung | Technische Grenze |
|---|---|---|
| DRAM + zswap + NVMe | konservativ cold/pageout/willneed, Memory-Druck regeln | `process_madvise`, DAMOS; SSD ist **nicht** CPU-adressierbarer Hauptspeicher |
| NUMA / mehrere DRAM-Nodes | initiale Platzierung und spätere Migration | OS-Policies, Affinität, physischer Page-Kontext |
| CPU-adressierbarer CXL-RAM | Platzierung/Migration zwischen geeigneten NUMA-/Memory-Nodes | hardware-/kernel-/topologieabhängig; CXL-Geräte können unterschiedlich eingebunden sein |
| Künftige MRAM-/Persistenz-Tiers | gleiche Semantik als zusätzlicher Placement-Input | noch keine universelle Linux-Anbindung voraussetzen |
| Hypervisor / VM-Konsolidierung | Gastprioritäten aggregieren, physische Host-RAM-Budgets steuern | explizite Guest/Host-Identitäts- und Adressraum-Koordination erforderlich |

**Korrektur des CPU-Missverständnisses:** Die Recommendation wird nicht von jedem CPU-Load/Store automatisch „mitgeschickt“. Bei CPU-adressierbaren Tiers kann der OS-/Hardware-Placement-Pfad die Informationen zur **Erstplatzierung** nutzen, gegebenenfalls später migrieren. Das ist wertvoller als eine pauschale Behauptung, die CPU würde selbst aufgrund des API-Hints direkt jede Speicherbewegung durchführen.

## 6. Offene Architekturentscheidungen und Grenzen

1. **Snapshot + Delta-Reihenfolge:** initialer konsistenter State, danach sequenzierte Updates ohne Snapshot-Race.
2. **Eventverlust:** nicht blind mit veralteten Prioritäten weitersteuern; detect/resync, TTL, auf neutralen Zustand zurückfallen.
3. **Ownership:** mehrere Producer für dieselbe Region, Konflikte über Quelle/Confidence/Policy; natives Critical/Unknown nicht durch externe Cold-Inferenz überstimmen.
4. **Lifecycle:** `fork`/`exec`, `free`/`realloc`, `munmap`, Pointer-Reuse, GC-Move, Agent-Restart; Prozessinstanz + Region-ID + Generation.
5. **Overhead:** höchstens semantische Änderungen, **nicht jedes Byte, jeder Zugriff oder jedes Datenpaket** in den Event-Bus; bounded Event-Raten und State-Größen.
6. **Security:** Producer authentifizieren, Schreibrechte nur für eigene Region/Scopes; sensible Memory-Inhalte nicht übertragen, Beobachter und Controller trennen; externer Katalog enthält keine willkürlichen privilegierten Programme.
7. **Page-Purity:** objektbasierte Hinweise gelten nicht automatisch pro physischer Seite; Aggregation konservativ (Critical/Unknown schützen).
8. **Portabilität:** standardisierbare Semantik ist von Linux-spezifischen Tracing- und Aktuator-APIs zu trennen. Linux ist die erste Testumgebung; Cross-OS-Adoption ist eine **Vision**, keine bereits vorhandene Kompatibilität.
9. **Consumer-Kopplung:** Mehrere Consumer können konkurrierende Aktionen ausführen. Für einen ersten Host **ein verantwortlicher Actuation-Arbiter** oder klare Policy-Ownership, auch wenn mehrere lesende Subscriber zulässig sind.
10. **Nicht alles mitgeben:** Regionshinweise sind periodische Zustandsänderungen, keine per-memory-access-Tags. Sonst könnten Speicherbandbreite, Latenz und Komplexität den Nutzen auffressen.
11. **Falsifikationskriterium:** Wenn Quelle und Semantik für die Engine keine zusätzliche SLO-konforme DRAM-Ersparnis gegenüber DAMON/PSI liefern, ist das Event-Protokoll allein kein Beweis eines Performancevorteils.

## 7. MVP und Evolutionspfad

**V0 / Einzelhost:**
- eine unveränderte native Testanwendung + externer Katalog (alternativ synthetische Ground-Truth-Anwendung);
- observe-only uprobe-/Lifecycle-Adapter;
- lokal einfache Registry, optional bounded Delta-Ring; Consumer kann Snapshot und aktuelle Hints abfragen;
- ein Linux-Controller als **einziger aktiver Consumer**; read-only Debug-/Trace-Subscriber möglich;
- normale Linux-Aktuatoren unter SLO-/Rollback-Budget;
- Baseline A1 vs. A2 Instrumentierung vs. A3 semantischer Consumer.

**Danach:** ABI-/Catalog-Versionierung, mehr Producer und Consumer, Resync/Backpressure, Native SDK als gleichwertige Quelle. NUMA/CXL- und Hypervisor-Consumer separat evaluieren. Network/Cluster-Bus und cross-OS-Standardspezifikation erst nach erwiesenem Mehrwert.

**Nicht Ziele des MVP:** eigener Kafka-Cluster, eigenes Paging-Subsystem, per-Load/Store-Metadatentransport, automatische CPU-Hardwareplatzierung, implizites destruktives Discard, garantierte Memory Savings.

## 8. Normative Designprinzipien für weitere Architekturarbeit

- **Semantic Recommendations are hardware-agnostic; placement and migration are consumer/backend responsibilities.**
- **Hints describe intent, not placement commands.**
- **Producer und Consumer sind lose gekoppelt.**
- **Events transportieren Änderungen; die Registry liefert den aktuellen Zustand.**
- **Metadata only; never move application payloads over the semantics plane.**
- **Advisory by default, safe fallback, measurable value.**
- **Native API, externe Kataloge und spätere Runtime-Integrationen sprechen dieselbe Semantik.**

## Bezug zu bisherigen Dokumenten

- [Entstehungsgeschichte](../history/idea-evolution.md)
- [Application Recommendation Interface](application-recommendation-interface.md)
- [Minimales API-/ABI-Modell](minimum-recommendation-abi.md)
- [Externe Kataloge und Probe-Bindings: Deep Research III](../research/deep-research-externally-instrumented-2026-12-08.md)
- [Guest/Host-Koordination](guest-host-coordination.md)
- [Projektname/Standardpositionierung](../strategy/project-naming.md)

**Provenance:** Dieses Dokument hält den Architekturfortschritt aus der Unterhaltung vom 09.12.2026 fest. Es ist eine Spezifikation in Diskussion, **keine** Aussage, dass ein Event-Bus, CXL-Backend oder allgemeines Standardsystem bereits implementiert ist.
