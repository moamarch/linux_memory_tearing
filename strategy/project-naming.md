# Projektname, Standardbezeichnung und Positionierung

**Stand:** 08.12.2026 · **Status:** Diskussionsstand, **kein final ausgewählter Name / keine Markenfreigabe**.

## Zielbild

Der zentrale wissenschaftlich/technische Beitrag soll nicht auf einen einzelnen Linux-Tiering-Algorithmus reduziert werden. Im Vordergrund steht eine **offene, hardwareunabhängige Semantik und Recommendation-Schnittstelle** für Speicherbereiche, einschließlich einer **externen Katalog-/Binding-Schicht für unveränderte Anwendungen**. Linux-Tiering ist die erste konkrete Implementierung und Benchmarkumgebung, nicht zwingend der gesamte künftige Scope.

Daraus folgen zwei mögliche Naming-Ebenen, die **vorerst nicht getrennt eingeführt werden müssen**:

1. **Offener Standard / Spezifikation:** API/ABI und semantisches Profilformat, neutral bezüglich DRAM, zswap, NVMe, CXL oder anderem Backing.
2. **Linux-Engine / Referenzimplementierung:** Profiler, Katalog-Binder, eBPF-Adapter, Controller, Stock-Linux-Aktuatoren.

### Diskutierte Namen

| Vorschlag | Stärke | Risiko / Kontext | Status |
|---|---|---|---|
| **RAMcommendation** | originelles Wortspiel RAM + Recommendation | lang, RAM-betont | Kandidat |
| **RAMcomm** | kürzer; RAM Recommendation / Communication | RAM-COMM existiert als Bezeichnung in anderen Software-/Kommunikationsbereichen | Kandidat mit Kollisionsprüfung |
| **RAMcom** | sehr kurz, gut für CLI/Module (`ramcom-agent`) | bereits andere Nutzungen; „com“ stärker Kommunikations- als Empfehlungsbezug | Kandidat mit Kollisionsprüfung |
| **MemCom** | kommunikatives, hardwareunabhängigeres Gedächtnis-/Memory-Motiv | bereits andere Software-/Markennutzungen | zurückgestellt |
| **FlexMem** | flexible Memory-Engine | bereits als wissenschaftliche Memory-Tiering-Bezeichnung benutzt | zurückgestellt |
| **MemPol** | klares Memory-Policy-Signal | ähnlicher Forschungsname/mehrdeutig; stärker Controller als Recommendation | zurückgestellt |
| **RAM-Sem** | betont **Semantik**, den wahrscheinlich wichtigsten Standardbeitrag | RAM-Fokus; Schreibweise „RAMSEM“ bereits anderweitig verwendet | **enger Favoritenkreis** |
| **TieRAM** | eingängig, Tiering + RAM, ideal als Engine | semantische API nicht automatisch erklärt; mögliche weitere Kollisionsprüfung | **enger Favoritenkreis** |
| **MemProf** | geeignet für Profiler | LLVM nutzt MemProf bereits als etablierten Profilernamen | zurückgestellt |
| **MemAdvise** | verständliche Advice-Semantik | nah an Linux `madvise()`; geringe Unterscheidungskraft | Alternativname |
| **MemIntent** | offenes Intent-ABI, gute technische Semantik | prüfbedürftige Namensrechte | Alternativname für Standard |
| **MemSense** | semantische Erkennung | bezeichnet eher Analyse als Recommendation | Alternativname |
| **MemGuide** | verständliches application-guided memory management | eher generisch | Alternativname |

**Bisherige Bewertung:** Für einen einzigen Projektnamen wurde zuletzt **TieRAM** bevorzugt; für eine Zweiteilung **RAM-Sem** als API-/Standardidee und **TieRAM** als Engine. Es liegt **keine endgültige Namensentscheidung** vor. Der bestehende GitHub-Repo-Name `linux_memory_tearing` bleibt bis zu einer ausdrücklichen Entscheidung unverändert.

## Namenskriterien

- Kurz, eindeutig schreibbar, als Linux-Kommando/Paket nutzbar.
- Keine unmittelbare Kollision mit etablierten Memory-Projekten, Linux-Komponenten oder OSS-Paketen.
- Möglichst nicht auf eine bestimmte Speicherhardware beschränkt.
- Neutral zu extern abgeleiteten und explizit nativen Hints.
- Vertrauenswürdig als Standard-/API-Name, nicht nur Marketingbegriff.
- Verfügbarkeit von GitHub-Organisation/Repo, Website/Domain, Paketnamen.
- EUIPO-/Österreich-Markenrecherche und gegebenenfalls professionelle Prüfung vor öffentlichem Branding.
- Keine vorschnelle Umbenennung von API/Repos in viele konkurrierende Markennamen.

## Denkbare Komponentenbenennung (nur Beispiele)

```text
<project>-api          semantic Recommendation ABI
<project>-catalog      declarative semantic profiles
<project>-bind         ELF build-id-aware probe bindings
<project>-agent        uprobe/USDT/libbpf runtime adapter
<project>-profiler     offline source/profiling/LLM-assisted tooling
<project>-controller   SLO-aware tiering policy
<project>-actuator     Linux DAMOS/process_madvise backends
```

## Kernbotschaft

**Applications express memory meaning; Linux decides memory placement.**

Die Engine sollte bei stabiler Anwendungslatenz weniger tatsächlichen DRAM verbrauchen, als bereits gute transparente Linux-Tiering-Konfigurationen. **Kein behaupteter Effizienzgewinn ohne reproduzierbaren Benchmark.**

## Nächste Entscheidung

1. Zwei bis drei Finalisten nach GitHub-/Domain-/Markenprüfung objektiv vergleichen.
2. Entscheiden: ein Markenname oder standardneutrales ABI + benannte Referenzimplementierung.
3. Erst danach README, Repo-Namen, Header und Paketnamen vereinheitlichen.

**Hinweis:** Die bislang im Gespräch erwähnten Drittverwendungen sind Hinweise aus einer vorläufigen Webrecherche, **keine erschöpfende Kennzeichen-/Markenrechtsprüfung**.
