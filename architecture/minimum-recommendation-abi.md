# Minimaler interoperabler Recommendation-API-/ABI-Entwurf (V0)

**Status:** Entwurf, keine existierende Linux-Norm, keine implementierte Bibliothek.

## Leitplanken

1. Hardware- und OS-Mechanismen **nicht** in der öffentlichen Semantik kodieren (`DRAM`, `CXL`, `PAGEOUT` sind Backend-Details).
2. Semantik nicht mit Befehlen verwechseln: **soft hints**, globale Policy bleibt entscheidungsbefugt.
3. Zwei orthogonale Dinge: **Präferenz** vs. expliziter **Discard-Vertrag**.
4. Einmalige Registrierung und wenige **Zustandswechsel**, niemals ein zentraler synchroner Aufruf pro Load/Store.
5. Ohne Agent funktionieren SDK-Aufrufe als sichere no-ops; mit Agent sind Versions-/Capability-Verhandlung, Quoten und Authentisierung nötig.
6. Kein LLM in der Runtime; ein Offline-LLM kann reviewed Patches erzeugen.

## API-Beispiel (Designskizze, nicht kompilierbare fertige Library)

```c
#include <stddef.h>
#include <stdint.h>

typedef uint64_t mt_region_t;

enum mt_priority {
    MT_BACKGROUND = -2,
    MT_COLD       = -1,
    MT_NORMAL     =  0,
    MT_HOT        =  1,
    MT_CRITICAL   =  2,
};

enum mt_flags {
    MT_WILL_NEED       = 1u << 0,
    MT_STREAMING       = 1u << 1,
    MT_RECONSTRUCTIBLE = 1u << 2, // information only: NOT permission to discard
    MT_IMMUTABLE       = 1u << 3,
};

struct mt_recommendation_v1 {
    uint32_t abi_version;
    int32_t priority;
    uint32_t flags;
    uint32_t confidence;        // 0..1000; advisory, not trust authority
    uint64_t expected_use_ns;   // define clock/relative semantics before ABI freeze
    uint64_t latency_budget_ns; // 0=unspecified
    uint64_t semantic_id;       // application-defined class
};

int mt_register_region(const void *addr, size_t len,
    const struct mt_recommendation_v1 *hint,
    mt_region_t *out);

int mt_update_region(mt_region_t region,
    const struct mt_recommendation_v1 *hint);

int mt_unregister_region(mt_region_t region);

// A separate contract API must be designed, audited, and reviewed
// before any discard/destructive advice is allowed.
```

### Transport-Layer-Optionen

- **C ABI / SDK via Unix Domain Socket:** einfache erste Referenz. Lokaler Controller identifiziert Sender über Peer Credentials und cgroup; keine Nutzdaten übertragen.
- **Shared Memory + Bounded Event Ring:** bei nachgewiesenem IPC-Overhead; Ringüberlauf darf App nicht blockieren. Korrektheit der Region-Registry sichern.
- **USDT Markers:** optionaler interoperabler Probe-Pfad, gut für eBPF-Observability und freiwillige App-Integration; Strukturgröße/Version prüfen.
- **Externe uprobes:** Adapter zu existierenden Binaries; versionsabhängige Heuristik und *nicht* die Norm.

**Relevante Designfrage:** Soll `expected_use_ns` absolute monotonic-clock Zeit oder relative Deadline sein? Im Entwurf noch offen; **keine** ABI-Stabilität behaupten.

### Ownership und Lifecycle

`mt_region_t` ist ein Handle nur innerhalb einer Prozessinstanz. Registrierung umfasst Start-Generation, `pidfd` im Controller, Page Alignment/Mapping-Prüfung, aktuelle `mmap`-Identität und TTL; bei `free/realloc/munmap/mremap` invalidieren/aktualisieren. In Moving-GC-Anwendungen besser Arena/Runtime-Scope als Objektpointer.

Shared Mappings, Copy-on-Write und THP machen eine einfache per-address Anweisung mehrdeutig. Controller validiert und verwendet safe fallback.

### Sicherheitsmodell

Keine App erhält Zugriff auf globale Policy oder `CAP_BPF`/`CAP_SYS_NICE`. Controller läuft privilegiert, nimmt nur ungefährliche Metadaten über lokale begrenzte IPC entgegen, prüft Senderidentität, Budget und Region Ownership. `CRITICAL` bedeutet keine garantiert gepinnte Region. Limits für App-spezifische Hint-Raten/Anzahl Registrierungen verhindern DoS.

### Nichtfunktionale Anforderungen

- SDK ohne laufenden Controller fast kostenlos, kein neuer Failure Mode
- Attach/Detach, Agent-Neustart und Registry-Rebuild definiert
- SLO-basierter autonomer Fallback bei falschen/stalen Hints
- Versionsunabhängige Semantik; Fallback-Backends von cgroup bis process_madvise
- Tests gegen Adress-Reuse, fork/exec, unsigned/overflow lengths, multi-thread ordering, verlorene Events

## Quellen und Anschlussdokumente

- [Deep Research](../research/deep-research-application-recommendations-2026-12-08.md)
- [Bestehende API-Vision](application-recommendation-interface.md)
- [Prozessbezogener Advice](https://man7.org/linux/man-pages/man2/process_madvise.2.html)
- [Linux cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html)
