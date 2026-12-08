# Versuchsplan: Wert einer optionalen Application Recommendation API

**Fokus:** messbarer zusätzlicher Nutzen von semantischen Hinweisen vs. transparentem Tiering. Keine vorweggenommenen Ergebnisse.

## Kontrollgruppen

| ID | Variante | Integrationsaufwand |
| --- | --- | --- |
| A0 | Stock Linux, MGLRU, Swap/zswap | keine |
| A1 | bestes transparentes DAMON/PSI/SLO-Tiering | keine App-Änderung |
| A2 | A1 + nur grobe App-Hints (3–5 Region-Klassen) | minimale SDK-Aufrufe |
| A3 | A1 + App-Hints und ereignisgesteuerte Zustandswechsel | SDK + Lebenszyklus |
| A4 | A3 + via Plugin / Runtime / Allocator-Wrapper | ohne Kern-Codepatch |
| A5 | A3 + manuelle feingranulare Instrumentierung | mehr Code |
| A6 | A3 + durch LLM vorgeschlagene, reviewed Instrumentierung | LLM nur Build/Dev |
| A7 | A3 + nach Hotness getrennte Memory-Arenen | tiefere Änderung |
| A8 | A3 + bewusst falsche/stale/manipulative Hints | Robustheit/Fail-safe |

Das Basisverfahren A1 muss gegen DAMON_RECLAIM mit nativer PSI-Autotune und weitere starke Linux-Baselines bestehen; sonst wird ein Hint-Vorteil überschätzt.

## Workloads

1. Synthetische App mit genau definierten Hot/Cold-Objekten, zukünftigen Zugriffen und Request-Deadlines. Grobe vs. fine-grained Region-Hints.
2. Reale OSS-App mit Plugin-/Allocator-/Cache-Hooks (nach Eignungsprüfung), etwa ein Key-Value-Store, Datenbank oder Dokumentenservice. Keine produktiven Daten.
3. Dynamische Phasenwechsel: Hintergrundarbeit → request-kritisch → wieder idle.
4. Page-Sharing-/Hotness-Fragmentation-Test und optional separierte Allokator-Arenen.
5. Mehrprozess-/Multi-Tenant-Szenario mit manipulierten Prioritäten.

## Metriken und Kriterien

- **Hauptmetrik:** Max. **tatsächlich frei gewordener Guest-/Host-RAM** unter fixen p99-, Durchsatz-, IO-/SSD-Write- und CPU-SLOs; Guest- und Host-Effekte getrennt.
- **Integrationskosten:** Anzahl zusätzlicher/angepasster Codezeilen; verwendete Hooks; Aufwand bei Upgrades; Patchgröße; ob ein Fork erforderlich ist; LLM-/Review-Zeit nur soweit tatsächlich erhoben.
- **Runtime-Overhead:** Hint-Calls/s, CPU/Walltime pro Hint, Allocation-Hotpath-Regressions, Queue-Größe, Drop-Rate, Speicherkosten des SDK, IPC-Tail.
- **Robustheit:** Betrieb ohne Controller, bei veralteten/inkonsistenten Hints, invaliden virtuellen Adressen, GC-Bewegungen, untrusted Tenants.
- **Wirksamkeit:** Signalnützlichkeit vs. DAMON-Heat, Einsparung pro Kategorie, Prefetch-Hit/False-Positive, Refaults, PSI, p99-Spikes.

## Ablauf

1. Eine reproduzierbare OSS-Testanwendung mit zentralen Cache-/Allocator-Grenzen wählen; ihre vorhandenen APIs zuerst untersuchen.
2. Minimalschema für `register/update/unregister`, Region-ID, Class, TTL, Versionierung und opt-in/no-op definieren.
3. SDK lokal/in-process oder Unix-Socket-Prototyp (keine Synchron-I/O im Request-Hotpath), Controller darf optional sein.
4. A0–A3 unter identischem Lastprofil messen; nur wenn die Hints wirklich helfen A4–A7 umsetzen.
5. A8 mit fehlerhaften Signalen; garantierter Fallback auf transparente Baseline.
6. Kontrollvariablen und Wiederholungen nach [reproducibility.md](reproducibility.md); [memory-performance-curves.md](memory-performance-curves.md) für Darstellung.

## Entscheidend

Ein Hint ohne nachvollziehbare Beziehung zu virtuellen Pages oder Allocator-Arena ist zunächst nur eine **semantische Aussage**, kein direkt umsetzbarer Pageout-Befehl. Dies im Prototyp offen darstellen. Die Anwendung darf keine implizite „Daten können ohne Verlust verworfen werden“-Garantie aus einer bloßen Priorität ableiten.

Querverweise: [API-Konzept](../architecture/application-recommendation-interface.md), [transparente Baselines](baseline-matrix.md), [Hotness Fragmentation](hotness-fragmentation.md).
