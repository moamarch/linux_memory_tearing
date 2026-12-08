# Neuer Forschungsfokus: Cooperative / Application-Aware Memory Tiering

## Leitgedanke

Statt die gesamte Bedeutung von Daten aus Page-Hotness und PSI zu **erraten**, soll die Anwendung relevante Informationen freiwillig über eine **zusätzliche, parallel zum normalen Speicherzugriff laufende Recommendation API** liefern. Der Controller bleibt global verantwortlich und kombiniert App-Hints mit gemessenem Speicherdruck, Anwendungss-SLO, Zugriffshäufigkeit, Refaults und Ressourcenbudgets.

**Designziel:** Open, optional, pluggable, no-op ohne Controller, geringe SDK-/Runtime-Overheads, kompatibel mit unveränderten Anwendungen. Kein Vendor Lock-in, kein Zwang zur App-Modifikation. Ein Ökosystem soll nur dann wachsen, wenn Integration einfach ist und der Nutzen in nachvollziehbaren Benchmarks überzeugt.

## Entstehungswege der Hints

- **Native Entwicklerentscheidung:** Die Entwickler kennen Cache-, Lifetime- und Hotset-Semantik und instrumentieren wenige zentrale Stellen.
- **Add-on/Plugin:** Bei vorhandenen Application Extension Points können Endnutzer Hints selbst nachrüsten, ohne die Kern-Codebasis zu forken.
- **Konfiguration/Wrapper:** Wo Cache-/Allocator-/Runtime-Hooks eindeutig sind, können deklarative Profile oder Interception-Schichten helfen.
- **LLM-gestützter Patch:** Entwicklerwerkzeug analysiert Codebasis und erstellt Recommendations + Instrumentierung, die geprüft und getestet werden; **kein LLM zur Laufzeit**.
- **Spezialisierte Arenen:** Aufwendiger, aber wichtig für getrennte Hot/Cold-Seiten und gegen Fragmentierung.

Die groben/finen, manuellen/automatischen Wege sind Wahlmöglichkeiten und **kein Stufen-Zwang**. Der Controller und die ABI bleiben unabhängig vom Erstellungswerkzeug.

## Strategische Umpriorisierung

**Primäre Forschung:** semantischer Hint-Vertrag, Add-on-Fähigkeit, Entwicklerergonomie, Runtime-Overheads, Validierung von LLM-generierten Patches, sichere Controller-Policy sowie zusätzlicher *SLA-konformer* RAM-Gewinn.

**Sekundäre / notwendige Grundlage:** Linux-Kernel-Reclaim und Tiering-Baselines (DAMON/DAMOS, PSI, cgroup, MGLRU, zswap/NVMe), damit die Hints überhaupt wirksam umgesetzt und wissenschaftlich fair verglichen werden.

**Spätere Phase:** Guest-/Host-Koordination sowie Spezialhardware (CXL etc.).

## Nicht stillschweigend annehmen

- Das Projekt definiert **noch keinen bestehenden Branchenstandard**, sondern einen **Vorschlag für eine offene Schnittstelle**.
- Es gibt **keine universelle bestehende Linux-API, die bei jeder Speicherallokation semantische Klassen erzwingt**. Die normale Memory-Allokation ist nicht das, was die User-Application regelmäßig selbst „in RAM oder Swap“ auswählt.
- Ein generisches Add-on für beliebige Closed-Source-Binaries ist nicht gesichert. Ohne geeignete Extension Points / Hooks lassen sich Bedeutung und Memory-Mapping nur eingeschränkt erfassen.
- Eine API muss zwischen **Reclaim-Priorität**, **Residency-Präferenz** und tatsächlicher **Verwerfungsbefugnis** klar unterscheiden.
- App-Hints sind gegenüber anderen Tenants nicht autoritativ; SLAs/Fairness erfordern Kontrollmechanismen.

## Nächste intensive Deep Research

Eigenständige Recherche über **Application-Directed / Cooperative / Semantic Memory Tiering**, Integrations-/ABI-Vorbilder, Open-Source-SDKs, App-Hint-Schnittstellen, Linux-API-Limits, Plugin- und Runtime-Mechanismen, LLM-basierte Codeanalyse/Instrumentation und messbare Adoption. Suchfragen bereits in [API-Entwurf](../architecture/application-recommendation-interface.md) konkretisiert.

Die frühere [Deep Research](deep-research-2026-12-08.md) wird **nicht ersetzt**, sondern bildet Mechanik/Baseline- und negative-result-Evidenz.

## Verknüpfungen

- [Offene Schnittstelle / API-Vision](../architecture/application-recommendation-interface.md)
- [Vergleichsplan: transparente vs. kooperative Apps](../experiments/application-hints-evaluation.md)
- [Technische Grenzen des selektiven Reclaim](negative-results.md)
- [Bisheriger Tiering-Controller](../architecture/policy-controller.md)
