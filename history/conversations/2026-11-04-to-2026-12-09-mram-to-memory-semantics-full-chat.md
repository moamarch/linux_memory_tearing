# MRAM als SSD!

**User:** Anonymous  
**Created:** 11/4/2026 20:39:08  
**Updated:** 12/9/2026 6:54:39  
**Exported:** 12/9/2026 8:26:54  
**Link:** [https://chatgpt.com/g/g-p-698f698675408191bb0dcfe8d1b9835d-homeserver/c/6aeb89dc-0614-83eb-8892-bf4eade50619](https://chatgpt.com/g/g-p-698f698675408191bb0dcfe8d1b9835d-homeserver/c/6aeb89dc-0614-83eb-8892-bf4eade50619)  

## Prompt:
4.11.2026, 20:40:17

MRAM (Magnetoresistive Random Access Memory)
Wenn die nicht flüchtig sind und und ram-speed erreichen, warum macht man nicht die nächste Generation der ssds daraus?

## Response:
4.11.2026, 20:40:20 · gpt-6-thinking

Der entscheidende Unterschied dürfte zwischen der Geschwindigkeit einer einzelnen MRAM-Zelle und der Speicherdichte eines kompletten Laufwerks liegen. Ich prüfe die aktuellen MRAM-Technologien und ob sie sich wirtschaftlich auf SSD-Kapazitäten skalieren lassen.

> **Bewerten der Speicherskalierung**
>
> Ich vergleiche jetzt präzise: 1 TB benötigt etwa 8192 1‑Gb‑Chips oder wenige hochkapazitive NAND‑Dies. Schwerpunkte sind Packungsdichte, Latenz, Energie, Haltbarkeit und Schnittstellen—nicht nur reine Zellgeschwindigkeit.
>
> **Bewertete die Speicherskalierung**
>
> 
>
> **20 Websites durchsucht**
>
> 
>
> 25s nachgedacht

Die Idee ist technologisch absolut sinnvoll. **MRAM vereint tatsächlich drei Eigenschaften, die man sich für den idealen Speicher wünschen würde\:**

- **Nichtflüchtig\:** Daten bleiben ohne Strom erhalten.
- **Extrem schnell\:** Lese- und Schreibzugriffe im Nanosekundenbereich, teilweise vergleichbar mit DRAM.
- **Enorm langlebig\:** Je nach Technologie sind Milliarden bis Billionen Schreibzyklen und darüber hinaus möglich.

Man könnte damit theoretisch eine SSD bauen, die nahezu so schnell wie RAM arbeitet, praktisch keinen klassischen Flash-Verschleiß kennt und keine Kondensatoren für den Datenerhalt benötigt.

**Das Problem ist nicht die Geschwindigkeit, sondern die Speicherdichte und damit der Preis pro Gigabyte.**

## 1\. Der enorme Unterschied bei der Speicherdichte

Hier wird es interessant. Stand 2026\:

STT-MRAM, kommerzieller Chip

# 1 Gb

128 MB

Everspin, hochintegrierter MRAM

3D-QLC-NAND, einzelner Die

# 2 Tb

256 GB

SK hynix, 321 Schichten

Kapazität pro Speicherbaustein bzw. Die Logarithmische Skala

Das bedeutet rechnerisch: Für eine SSD mit 1 TB Speicherkapazität bräuchtest du ungefähr **8.000 MRAM-Chips mit jeweils 1 Gb**, aber nur vier NAND-Dies mit jeweils 2 Tb.

Das ist kein fairer Vergleich der Chipfläche, weil sich Bauformen und Herstellungsverfahren unterscheiden. Er zeigt aber, wie weit MRAM bei kommerziell verfügbaren Speicherkapazitäten noch zurückliegt. \[[Everspin Technologies, Inc.\_December 31, 2024](https://www.sec.gov/Archives/edgar/data/1438423/000155837025001827/mram-20241231x10k.htm?utm_source=chatgpt.com); [SK hynix Begins Mass Production of 321-Layer QLC NAND Flash](https://news.skhynix.com/en/sk-hynix-begins-mass-production-of-321-layer-qlc-nand-flash/?utm_source=chatgpt.com); [G9 QLC NAND](https://www.micron.com/products/storage/nand-flash/qlc-nand/g9-qlc-nand?utm_source=chatgpt.com)\]

## 2\. Warum ist NAND so viel dichter?

NAND hat zwei entscheidende Vorteile\:

**A. Dreidimensionale Fertigung**

NAND-Speicherzellen werden in Hunderten Schichten übereinandergestapelt. SK hynix produziert bereits 321-Layer-NAND und liefert entsprechende SSDs aus. \[[SK hynix Begins Mass Production of 321-Layer QLC NAND Flash](https://news.skhynix.com/en/sk-hynix-begins-mass-production-of-321-layer-qlc-nand-flash/?utm_source=chatgpt.com); [SK hynix Begins Supply of 321-layer QLC NAND cSSD, Reinforcing AI PC Storage Leadership](https://news.skhynix.com/en/begin-supply-321-layer-qlc-nand-cssd/?utm_source=chatgpt.com)\]

**B. Mehrere Bits pro Speicherzelle**

Bei QLC werden vier Bits in einer einzigen Zelle gespeichert, indem 16 unterschiedliche Ladungszustände unterschieden werden.

MRAM arbeitet dagegen mit magnetischen Zuständen, die sehr zuverlässig unterscheidbar sein müssen. Eine ähnlich hohe Mehrbit-Speicherung und vor allem eine vergleichbar kostengünstige dreidimensionale Stapelung sind bislang nicht industriell etabliert.

Dadurch ist MRAM zwar hervorragend für kleine und mittlere Speichermengen, aber derzeit unattraktiv für Terabyte-Laufwerke.

## 3\. Geschwindigkeit: MRAM hätte einen riesigen Vorteil

| Eigenschaft | MRAM (STT) | NAND-Flash |
|--------|--------|--------|
| Lesen, Zelle | ca. 5-20 ns | typ. zig µs |
| Schreiben, Zelle | ca. 5-50 ns | typ. Hunderte µs bis ms |
| Schreibfestigkeit | Sehr hoch | Begrenzt |
| Stromloser Datenerhalt | Ja | Ja |
| Kosten/GB | Sehr hoch | Niedrig |
| Terabyte-Skalierung | Unwirtschaftlich | Serienstandard |

Typische Größenordnungen auf Speicherzellen-/Arrayebene, keine gemessenen SSD-Zugriffslatenzen. \[[MRAM: A Versatile Non-Volatile Memory for Next-Generation Computing](https://www.mdpi.com/2079-4991/16/13/816?utm_source=chatgpt.com); [Resistive Random Access Memory (RRAM): an Overview of Materials, Switching Mechanism, Performance, Multilevel Cell (mlc) Storage, Modeling, and Applications](https://pmc.ncbi.nlm.nih.gov/articles/PMC7176808/?utm_source=chatgpt.com)\]

Allerdings müsste eine MRAM-SSD auch die langsame klassische SSD-Schnittstellen- und Softwarearchitektur überwinden, um die niedrige Zelllatenz wirklich auszunutzen.

## 4\. MRAM wird tatsächlich bereits in SSDs eingesetzt

Und das ist vermutlich der spannendste Punkt.

Everspin und Phison haben bereits 2019 MRAM für Enterprise-SSD-Controller integriert.

Das Konzept\:

**Host / PCIe / NVMe**

**MRAM-Schreibpuffer**

Schnell, nichtflüchtig, extrem schreibfest

**3D-NAND-Massenspeicher**

Hohe Kapazität, niedrige Kosten

Der Vorteil: Schreibvorgänge können schon im MRAM dauerhaft gesichert sein, bevor sie später in NAND geschrieben werden. Das kann die Power-Loss-Protection vereinfachen und die Schreiblatenz verbessern. \[[Everspin and Phison Partner to Bring Spin-transfer Torque MRAM to Next Generation Enterprise SSD Controllers](https://investor.everspin.com/news-releases/news-release-details/everspin-and-phison-partner-bring-spin-torque-transfer-mram-next?utm_source=chatgpt.com); [Storage Solutions](https://www.everspin.com/storage-solutions?utm_source=chatgpt.com)\]

Gerade für Datenbanken, Storage-Controller und transaktionsintensive Anwendungen ist das interessant.

## 5\. Wo liegt die Zukunft?

Ich halte drei Entwicklungsrichtungen für besonders relevant\:

1. **MRAM ersetzt SRAM oder Teile des DRAM\:** Besonders bei Prozessor-Caches, Embedded-Systemen und Spezialanwendungen. Die Geschwindigkeit ist bereits attraktiv, auch wenn Schreibenergie und andere Eigenschaften noch optimiert werden müssen.
2. **Hybride SSDs\:** Kleine MRAM-Bereiche sichern kritische Schreibvorgänge, während NAND den preiswerten Massenspeicher liefert.
3. **Neue dreidimensionale Speicherarchitekturen\:** Sollte es gelingen, MRAM wesentlich dichter und günstiger herzustellen, könnte die Trennung zwischen RAM und SSD langfristig teilweise verschwinden.

Die Forschung arbeitet dabei insbesondere an SOT-MRAM und weiteren magnetischen Schaltverfahren. \[[Spin-transfer torque magnetoresistive random access memory technology status and future directions](https://www.nature.com/articles/s44287-024-00111-z?utm_source=chatgpt.com); [Q&amp;A: New Memories for Inference and General-Purpose Compute \| SNIA](https://www.snia.org/blog/2026/qa-new-memories-inference-and-general-purpose-compute?utm_source=chatgpt.com)\]

**Mein Fazit\:** MRAM ist heute technologisch näher am idealen permanenten Arbeitsspeicher als am wirtschaftlichen SSD-Ersatz.

Und für deinen Proxmox-/ZFS-Einsatz wäre eigentlich schon eine kleine, extrem schnelle und vollständig persistente MRAM-Einheit als Write-Log oder Storage-Puffer interessant. Da könnten die Vorteile von MRAM viel früher wirtschaftlich relevant werden als bei einer vollständigen 1-TB-MRAM-SSD.

## Prompt:
4.11.2026, 20:56:11

Allerdings müsste eine MRAM-SSD auch die langsame klassische SSD-Schnittstellen- und Softwarearchitektur überwinden, um die niedrige Zelllatenz wirklich auszunutzen.
Das ist logisch. Aber die betreibt man einfach direkt an pcie oder?

## Response:
4.11.2026, 20:56:23 · gpt-6-thinking

> **10 Websites durchsucht**
>
> 
>
> 18s nachgedacht

Ja, genau. **PCIe wäre die naheliegende Schnittstelle für eine MRAM-SSD.** Allerdings gibt es dabei einen entscheidenden Unterschied zwischen *PCIe als Verbindung* und *NVMe als Speicherprotokoll*\.

Heutige NVMe-SSDs hängen bereits direkt am PCIe-Bus. Das Problem ist also nicht die physische Schnittstelle, sondern der Weg, den ein Speicherzugriff durch das System nehmen muss.

Für MRAM gäbe es drei interessante Möglichkeiten\:

| Anbindung | Zugriff | Bewertung |
|--------|--------|--------|
| PCIe + NVMe | Blockorientiert, über NVMe-Kommandos | Einfach, aber unnötiger Protokoll-Overhead |
| PCIe + Memory Mapping | CPU greift auf einen PCIe-Adressbereich zu | Deutlich direkter, aber höhere Latenz als lokaler RAM |
| CXL.mem | Speicherzugriff über einen speicherorientierten PCIe-basierten Interconnect | Besonders interessant für persistenten Arbeitsspeicher |

Der zweite und dritte Ansatz sind bei MRAM wesentlich spannender als eine klassische NVMe-SSD.

## Und genau das wurde jetzt mit MRAM demonstriert

Am **29\. September 2026** hat Everspin Technologies einen funktionsfähigen MRAM-Speicher über **CXL** vorgestellt.

Die Demonstration verwendete\:

- AMD EPYC 9355 als Prozessor
- 1 GB persistentes MRAM
- CXL-Controller auf einer FPGA-Plattform
- Direkte Speicherzugriffe statt klassischer SSD-Blockzugriffe

Everspin spricht von Schreibvorgängen, die bis zu 100-mal schneller als bei NAND-Speichern sind. Das ist eine Herstellerangabe, keine allgemein gültige Leistungssteigerung. \[[Everspin Demonstrates World’s First CXL-Connected MRAM at SNIA Developer Conference 2026](https://everspin.gcs-web.com/news-releases/news-release-details/everspin-demonstrates-worlds-first-cxl-connected-mram-snia?utm_source=chatgpt.com)\]

Noch interessanter: Microsoft hat bei realen CXL-Speichersystemen Zugriffslatenzen von etwa **140-410 Nanosekunden** untersucht. Das ist zwar langsamer als lokales DRAM, aber eine völlig andere Größenordnung als herkömmliche SSD-Zugriffe. \[[Systematic CXL Memory Characterization and Performance Analysis at Scale](https://www.microsoft.com/en-us/research/publication/systematic-cxl-memory-characterization-and-performance-analysis-at-scale/?utm_source=chatgpt.com)\]

## Was ich daraus ableiten würde

Für eine MRAM-SSD mit herkömmlichem Dateisystem genügt PCIe + NVMe vollkommen, und die Leistung wäre bei geeigneter Hardware bereits hervorragend.

Wenn man aber das volle Potenzial ausschöpfen will, würde ich **CXL.mem bevorzugen**\. Damit könnte das Betriebssystem persistenten Speicher direkt adressieren, ohne jeden Zugriff durch einen klassischen Storage-Stack zu schicken.

Das wäre letztlich der interessante Paradigmenwechsel: Nicht mehr Daten von der SSD in den RAM laden, sondern direkt mit persistenten Daten arbeiten.

**Die Technik für diese Architektur existiert also bereits. Das eigentliche Hindernis bleibt die wirtschaftliche Skalierung von MRAM auf Hunderte Gigabyte oder Terabytes.**

## Prompt:
4.11.2026, 20:59:24

Was wäre wenn man aktuelle ssd technologie über CXL.mem betreiben würde. Wo liegen da die limits der hardware Technologie?

## Response:
4.11.2026, 20:59:32 · gpt-6-thinking

Ich vergleiche dafür die Zugriffsgranularität und Latenzen von NAND mit den Anforderungen von CXL.mem. Entscheidend ist, ob der Speicher auch bei zufälligen kleinen Zugriffen wie RAM reagieren kann – nicht nur, ob er genügend GB/s liefert.

> **Planificando la respuesta tecnológica**
>
> Ich werde die bestehende Antwort nicht wiederholen, sondern die offenen Punkte ergänzen: CXL benötigt einen speziellen Controller, das genannte System unterstützt es nicht direkt, und reale Beispiele sowie Simulatoren helfen bei der Einordnung.
> 
> **Präzisierende Schwerpunkte**
> 
> Ich unterscheide Stromausfallschutz, CPU-Caches, Bandbreite und Latenz. Außerdem erkläre ich, warum SSD- und CXL-Speicherzugriffe trotz hohen Durchsatzes nicht gleichbedeutend mit DDR5-Leistung sind.
>
> **Planificó la respuesta tecnológica**
>
> 
>
> **26 Websites durchsucht**
>
> 
>
> 1m 13s nachgedacht

**Eine SSD auf Basis heutiger NAND-Technologie über CXL.mem wäre technisch möglich - und genau daran wird bereits geforscht.** Das Ergebnis wäre aber kein RAM mit SSD-Kapazität, sondern ein neuer Speichertyp zwischen DRAM und klassischem Massenspeicher.

Das Interessante daran: Die Bandbreite heutiger NAND-SSDs ist bereits erstaunlich hoch. Das eigentliche Problem ist die **Latenz einzelner Speicherzugriffe und die Art, wie NAND Daten verändert**\.

## 1\. Die Hardwaregrenzen von NAND

Zunächst die Größenordnungen\:

| Eigenschaft | DDR5-DRAM | NAND-TLC | NAND-QLC |
|--------|--------|--------|--------|
| Lesezugriff | \~60-120 ns | \~50-150 µs | \~100-200 µs |
| Schreibzugriff | \~60-120 ns | \~0,5-2 ms | \~2-3 ms |
| Kleinste typische Zugriffseinheit | 64 Byte Cacheline | 4-16 KiB Page | 4-16 KiB Page |
| Löschen vor Wiederbeschreibung | Nein | Ja, blockweise | Ja, blockweise |

Grobe Hardware-Größenordnungen, keine garantierten Produktwerte. Bei NAND beziehen sich die Zeiten auf Page-Operationen. DRAM-Werte auf CPU-seitige Speicherzugriffe. \[[NAND media and timing model](https://femu-ose.github.io/manual/design/nand-timing/?utm_source=chatgpt.com); [What does the Flash Translation Layer do? Exploring Modern NVMe SSD Performance Characteristics](https://os.itec.kit.edu/downloads/2025_BA_Bohner_SSD_FTL_Performance.pdf?utm_source=chatgpt.com); [Achieving Latency and Reliability Targets with](https://borecraft.com/files/Achieving_Latency_and_Reliability_Targets_with_QLC_in_Enterprise_Controllers.pdf?utm_source=chatgpt.com)\]

Das sind drei sehr unterschiedliche Einschränkungen.

### A. Lesen: NAND ist rund 1.000-mal langsamer

Nehmen wir einen zufälligen Speicherzugriff\:

- DRAM liefert die Daten in etwa 100 ns.
- Ein NAND-Chip benötigt beispielsweise 80.000 ns.
- Die zusätzliche CXL-Latenz von einigen Hundert Nanosekunden fällt beim NAND kaum noch ins Gewicht.

**CXL beseitigt zwar den NVMe-Protokollaufwand, aber nicht die physikalische Wartezeit auf NAND.**

### B. Schreiben: NAND ist nicht frei überschreibbar

DRAM kann eine kleine Speicherstelle praktisch unmittelbar verändern.

Bei NAND ist das anders. Bereits programmierte Speicherzellen lassen sich nicht beliebig umschreiben. Typischerweise muss der Controller\:

1. Eine neue Flash-Page beschreiben.
2. Die Zuordnung der logischen Adresse aktualisieren.
3. Die alte Page als ungültig markieren.
4. Später ganze Flash-Blöcke löschen und bereinigen.

Diese Flash Translation Layer (FTL) bleibt auch bei CXL.mem notwendig.

### C. Unterschiedliche Zugriffsgrößen

Beispiel: Die CPU verändert 64 Byte

## 64 B

CPU-Cacheline

## 16 KiB

NAND-Page

Der veränderte Bereich ist nur 1/256 einer 16-KiB-Page.

Im ungünstigen Fall erfordert ein 64-Byte-Update also das Lesen einer 16-KiB-Page und das Schreiben einer neuen 16-KiB-Page.

Das wären rechnerisch 256-mal so viele geschriebene Bytes wie tatsächlich verändert wurden. Ein Cache kann das durch Zusammenfassen der Schreibvorgänge erheblich reduzieren.

Dieses Problem wird auch in der Forschung zu CXL-Flash-Speicherarchitekturen explizit beschrieben. \[[Overcoming the Memory Wall with CXL-Enabled SSDs](https://www.usenix.org/system/files/atc23-yang-shao-peng.pdf?utm_source=chatgpt.com)\]

## 2\. Die Lösung: NAND mit einem DRAM-Cache kombinieren

Genau diese Architektur wird bereits entwickelt\:

**CPU mit CXL-Unterstützung**

CXL.mem - direkter Speicherzugriff

CXL-SSD-Controller

**DRAM-Cache - z. B. 32 GB**

Cache-Treffer: \~0,8 µs

**NAND-Flash - z. B. 4 TB**

Cache-Fehlschlag: \~40 µs oder mehr

Diese Größenordnungen sind nicht hypothetisch. Die Forschungsarbeit *Cylon* \(FAST 2026), die gegen einen realen CXL-SSD-Prototyp validiert wurde, beschreibt genau diese Architektur. \[[Cylon: Fast and Accurate Full-System Emulation of CXL-SSDs](https://www.usenix.org/conference/fast26/presentation/yoon?utm_source=chatgpt.com); [USENIX](https://www.usenix.org/system/files/fast26_slides_yoon.pdf?utm_source=chatgpt.com)\]

Entscheidend wäre dann die Cache-Trefferrate.

Unter vereinfachten Annahmen von 0,8 µs bei einem Treffer und 40 µs bei einem Fehlschlag ergibt sich\:

| Cache-Trefferrate | Mittlere Zugriffslatenz |
|--------|--------|
| 90 % | 4,72 µs |
| 95 % | 2,76 µs |
| 99 % | 1,19 µs |
| 99,9 % | 0,84 µs |

Das sind rechnerische Mittelwerte, keine Benchmarks. Einzelne Cache-Fehlschläge bleiben viel langsamer.

## 3\. Noch ein grundlegendes Problem: Die CPU wartet

Hier sehe ich eine besonders wichtige Einschränkung.

Eine NVMe-SSD arbeitet asynchron. Die CPU kann Tausende I/O-Anforderungen ausgeben und während der Bearbeitung andere Aufgaben erledigen.

Bei CXL.mem handelt es sich hingegen um normale CPU-Lese- und Schreibzugriffe. Ein Lesezugriff, der im NAND landet, kann einen CPU-Ausführungspfad für beispielsweise 40 µs blockieren.

Das ist bei einem modernen Prozessor eine Ewigkeit.

Hardware-Prefetching, mehrere gleichzeitig ausstehende Speicherzugriffe und entsprechende Softwarearchitekturen können das abmildern. Aber eine normale Anwendung, die zufällige Pointer verfolgt, kann massiv ausgebremst werden.

**Eine CXL-NAND-SSD kann deshalb trotz geringerem Software-Overhead langsamer als eine gut ausgelastete NVMe-SSD sein**, wenn sie einfach als gewöhnlicher Arbeitsspeicher verwendet wird.

## 4\. Und wie sieht es mit der Bandbreite aus?

Hier ist NAND grundsätzlich gut aufgestellt.

Moderne SSDs erreichen mit mehreren NAND-Kanälen und parallelen Dies bereits mehrere GB/s. Über PCIe 5.0 x16 wären theoretisch knapp 64 GB/s pro Richtung auf der physikalischen Übertragungsebene möglich; CXL-Protokolloverhead reduziert die nutzbare Bandbreite.

Die Herausforderung ist also nicht zwingend die maximale Übertragungsrate, sondern genügend parallele Zugriffe bereitzustellen, um sie tatsächlich auszunutzen.

Dazu kommen zwei weitere Hardwareprobleme\:

- **Flash-Verschleiß\:** Häufige kleine Speicheränderungen führen ohne effizientes Write-Combining zu erheblicher Write Amplification.
- **Persistenz\:** Ein DRAM-Cache ist flüchtig. Damit bestätigte Schreibvorgänge wirklich dauerhaft sind, braucht es etwa eine Stromausfallsicherung oder ein geeignetes persistentes Zwischenspeichermedium. Auch schmutzige CPU-Cachelines müssen bei Persistenzanforderungen berücksichtigt werden. \[[Persistent Memory FAQ](https://www.intel.com/content/www/us/en/developer/articles/troubleshooting/persistent-memory-faq.html?utm_source=chatgpt.com)\]

## 5\. Tatsächlich gibt es solche Systeme schon

Samsung hat mit seiner CMM-H-Architektur einen hybriden CXL-Speicherprototyp entwickelt. Die Forschungsarbeit *Cylon* von Februar 2026 nutzt einen solchen realen Prototyp als Validierungsgrundlage.

Es geht also nicht mehr um die grundsätzliche technische Machbarkeit, sondern darum, welche Anwendungen und Cache-Strategien daraus wirtschaftlich Nutzen ziehen können. \[[Cylon: Fast and Accurate Full-System Emulation of CXL-SSDs \| SNIA](https://www.snia.org/sniadeveloper/session/19757?utm_source=chatgpt.com); [From Block to Byte: Transforming PCIe Solid-State Devices With Compute Express Link Memory Protocol and Instruction Annotation \| IEEE Journals &amp; Magazine](https://ieeexplore.ieee.org/abstract/document/11072206?utm_source=chatgpt.com); [Cylon: Fast and Accurate Full-System Emulation of CXL-SSDs](https://www.usenix.org/conference/fast26/presentation/yoon?utm_source=chatgpt.com)\]

Für einen eigenen Versuch wäre zudem **[FEMU CXL-SSD](https://femu-ose.github.io/manual/modes/cxl-ssd/?utm_source=chatgpt.com)** interessant: ein Open-Source-Emulator, der NAND hinter einer CXL.mem-Schnittstelle simuliert.

## Meine Einschätzung

Ich sehe hier tatsächlich Potenzial, vor allem für große Datenstrukturen, analytische Datenbanken und read-intensive Anwendungen.

Allerdings würde ich zwei Anwendungsfälle deutlich unterscheiden\:

**CXL.mem als direkter Ersatz für NVMe\:** Eher fragwürdig. NVMe ist bereits ausgesprochen effizient und bietet für asynchrone Massenspeicherzugriffe viele Vorteile.

**CXL.mem als zusätzliche Speicherebene zwischen DRAM und SSD\:** Sehr interessant. Ein System könnte beispielsweise 64 GB lokalen DRAM, 256 GB CXL-DRAM und mehrere TB NAND-basierten, direkt adressierbaren Speicher kombinieren.

Dafür müsste das Betriebssystem oder eine intelligente Hardware-Steuerung häufig genutzte Daten im schnellen Speicher halten. Solche Tiering-Konzepte werden bereits weiterentwickelt, etwa mit Intels Flat Memory Mode. \[[What Is Intel® Flat Memory Mode on Intel® Xeon® 6 and Xeon® 6\+...](https://www.intel.com/content/www/us/en/support/articles/000102525/processors/intel-xeon-processors.html?utm_source=chatgpt.com)\]

Für deinen bestehenden i7-10700-Proxmox-Server wäre CXL allerdings noch keine unmittelbare Option, weil die Plattform CXL nicht unterstützt.

**Die spannende langfristige Frage ist für mich deshalb weniger, ob NAND über CXL.mem funktioniert, sondern ob sich daraus eine transparente, mehrstufige Speicherhierarchie aufbauen lässt, in der Anwendungen die Unterscheidung zwischen Arbeitsspeicher und Massenspeicher zunehmend nicht mehr selbst treffen müssen.**

## Prompt:
4.11.2026, 21:13:19

CXL.mem als zusätzliche Speicherebene zwischen DRAM und SSD: Sehr interessant. Ein System könnte beispielsweise 64 GB lokalen DRAM, 256 GB CXL-DRAM und mehrere TB NAND-basierten, direkt adressierbaren Speicher kombinieren.

Genau das habe ich mir auch gedacht.

## Response:
4.11.2026, 21:13:31 · gpt-6-thinking

Und ich glaube, dass genau darin langfristig ein erheblich größeres Potenzial steckt als im Versuch, NAND einfach durch MRAM zu ersetzen.

Im Grunde könnte man die heutige strikte Trennung zwischen RAM und SSD durch eine **intelligente, mehrstufige Speicherhierarchie** ersetzen.

| Ebene | Technologie | Kapazität (Beispiel) | Typische Latenz |
|--------|--------|--------|--------|
| L1 | Lokales DDR5 | 64 GB | \~80 ns |
| L2 | CXL-DRAM | 256 GB | \~200–400 ns |
| L3 | CXL-NAND mit Cache | 4 TB | \~10–100 µs bei Flash-Zugriff |
| L4 | Klassische SSD | 16 TB | \~50–200 µs |

Die Zahlen sind Größenordnungen, keine konkreten Produktspezifikationen.

**Entscheidend wäre, dass das Betriebssystem die Daten automatisch zwischen diesen Ebenen verschiebt.**

Ein Beispiel: Eine Datenbank enthält 500 GB Daten. Davon werden regelmäßig nur 40 GB intensiv genutzt.

- Die heißen 40 GB liegen im lokalen DRAM.
- Weniger häufig genutzte Daten liegen im CXL-DRAM.
- Selten benötigte Daten bleiben im NAND.
- Ändert sich das Zugriffsverhalten, werden Daten automatisch hoch- oder heruntergestuft.

Linux besitzt mit NUMA Memory Tiering bereits grundlegende Mechanismen für solche Speicherhierarchien. Allerdings ist die Integration von NAND als direkt adressierbarer Speicher deutlich schwieriger als die von CXL-DRAM.

Was ich besonders interessant finde: **Anwendungen müssten ihre Daten nicht mehr explizit zwischen RAM und Storage verschieben.** Die Speicherverwaltung könnte diese Entscheidung zunehmend übernehmen.

Es gibt aber einen wichtigen architektonischen Unterschied: Ein transparenter NAND-Speicherbereich wäre nicht automatisch ein dauerhaft konsistentes Dateisystem. Speicherverwaltung und Persistenz müssten getrennt gelöst werden.

Und hier sehe ich eine spannende Verbindung zu Datenbanken: Statt den Arbeitsspeicher einfach immer weiter auszubauen, könnte ein System seinen Datenbestand wesentlich dynamischer und kostengünstiger verwalten.

**Eine Frage bleibt dabei für mich zentral\:** Ist die automatische Datenmigration intelligent genug, um die gelegentlichen extrem langsamen NAND-Zugriffe zu vermeiden? Denn letztlich entscheidet nicht die durchschnittliche Geschwindigkeit, sondern häufig die Latenz beim Zugriff auf gerade benötigte Daten.

## Prompt:
13.11.2026, 13:59:40

https://futurezone.at/amp/science/forscher-machen-ssds-3x-schneller-rechenzentren/403204957

## Response:
13.11.2026, 13:59:44 · gpt-6-thinking

Ich schaue mir den Artikel und die zugrunde liegende Forschung an und ordne ein, wie gut das zu unserer Idee einer mehrstufigen Speicherhierarchie mit CXL.mem passt.

> **24 Websites durchsucht**
>
> 
>
> 42s nachgedacht

Der Artikel vom 12. November 2026 passt sehr gut zu unserer Diskussion über CXL.mem und NAND-Flash. Er zeigt allerdings einen etwas anderen Ansatz: **Die Forscher machen nicht die NAND-Hardware schneller, sondern beseitigen einen Software-Flaschenhals, der ihre Leistung begrenzt.**

Das ist besonders interessant, weil die Forscher am koreanischen KAIST dabei Leistungssteigerungen von bis zu Faktor 3 erreichen - ohne die SSD-Hardware zu verändern.

## Was die Forscher tatsächlich erreicht haben

Das Projekt heißt **GAZE** und wurde am 30. September 2026 auf der Betriebssystemkonferenz SOSP vorgestellt.

GAZE optimiert die Garbage Collection bei ZNS-SSDs (Zoned Namespaces). Dabei übernimmt das Dateisystem Aufgaben, die bei gewöhnlichen SSDs weitgehend der SSD-Controller erledigt.

Die wichtigsten Ergebnisse\:

- **Bis zu 3-mal höherer Datendurchsatz** in bestimmten Benchmarks.
- **Garbage Collection etwa 3-mal schneller** als beim bisherigen F2FS-Ansatz.
- **Keine Änderungen an der NAND-Hardware erforderlich.**
- Ein erheblicher Anteil der bisherigen Verzögerungen entstand durch CPU-seitige Verwaltungsarbeit statt durch die Flash-Zugriffe selbst. \[[KAIST rewrites file system to unclog next-generation flash storage](https://www.ajupress.com/view/20261111095455412?utm_source=chatgpt.com); [“GAZE: Rearchitecting Log-Structured Filesystem for Garbage Collection on Zoned Namespace Flash Storage” accepted in SOSP ‘26](https://oslab.kaist.ac.kr/gaze-rearchitecting-log-structured-filesystem-for-garbage-collection-on-zoned-namespace-flash-storage-accepted-in-sosp-26/?utm_source=chatgpt.com); [GAZE: Rearchitecting Log-Structured Filesystem for Garbage Collection on Zoned Namespace Flash Storage](https://luneresearch.com/papers/f6a8bbeb-21c6-4cc2-b95a-abeb6bb1b7fc?utm_source=chatgpt.com)\]

Das bedeutet ausdrücklich nicht, dass beliebige SSDs plötzlich dreimal so schnell werden oder die physikalische NAND-Zugriffslatenz sinkt.

## 1\. Wie GAZE die Leistung verbessert

Bisher: Sequentielle Garbage Collection

Die Arbeitsschritte warten aufeinander.

---

GAZE: Überlappende Verarbeitung

Vereinfachtes Pipeline-Schema: Verschiedene Datenpakete werden gleichzeitig in unterschiedlichen Stufen bearbeitet.

Zusätzlich verwendet GAZE einen vorbereiteten Speicherpool und lässt geeignete gepufferte Schreibzugriffe auch während der Garbage Collection weiterlaufen. \[[KAIST NEWS CENTER](https://kaist.ac.kr/newsen/html/news/?GotoPage=1&mng_no=69330&mode=V&skey=keyword&sval=storage&utm_source=chatgpt.com)\]

## 2\. Was bedeutet das für unsere CXL-Idee?

Hier ist die Unterscheidung wichtig\:

|  | GAZE / ZNS | Unsere CXL.mem-Idee |
|--------|--------|--------|
| Ziel | SSD-Verwaltung effizienter machen | NAND als zusätzliche Speicherebene |
| Zugriff | Block-I/O | Direkter CPU-Speicherzugriff |
| Flash-Verwaltung | Host-Dateisystem | CXL-Controller und/oder Systemsoftware |
| Hauptproblem | Garbage-Collection-Overhead | Latenz, Cache-Fehlschläge und Flash-Granularität |
| Gemeinsamkeit | NAND effizient verwalten und Zugriffe parallelisieren |  |

GAZE löst somit nicht unmittelbar das Hauptproblem unserer Architektur: dass NAND bei einem zufälligen Speicherzugriff weiterhin erheblich langsamer ist als DRAM.

**Aber die Prinzipien könnten auch auf eine CXL-NAND-Speicherebene übertragen werden\:** asynchrone Speicherbereinigung, wiederverwendbare Puffer und parallele Datenbewegung zwischen Speicherstufen.

## 3\. Noch interessanter: Zwei andere Forschungsarbeiten

Bei der Recherche bin ich auf zwei Arbeiten gestoßen, die unserer ursprünglichen Idee sogar noch näherkommen.

**Borges - SOSP, September 2026**

Ein System für persistente, verteilte Logs auf einem hybriden CXL-DRAM/SSD-Gerät von Samsung. Gegenüber einem Vergleichssystem erreichte es unter anderem eine 2,87-fach niedrigere p99-Latenz für Append-Operationen. \[[Borges: A Low-Latency Distributed Shared Log on a CXL Memory/SSD Hybrid](https://luneresearch.com/papers/c9d20fc1-29f8-4dae-af60-785d172055dd?utm_source=chatgpt.com)\]

**CMM-Hybrid - Oktober 2026**

Eine in IEEE veröffentlichte Forschungsarbeit beschreibt einen CXL-Speicherprototypen mit SSDs, DRAM-Cache und Prefetching. Getestet wurde er für große Vektorsuch-Datenbestände. Das kommt unserer Vorstellung von direkt adressierbarem, NAND-gestütztem Erweiterungsspeicher besonders nahe. \[[Design and Evaluation of a CXL Hybrid Memory Using Large-Scale Vector Search Workloads \| IEEE Journals &amp; Magazine](https://ieeexplore.ieee.org/abstract/document/11749572/?utm_source=chatgpt.com)\]

Die zwei interessanten Veröffentlichungen dazu\:

- [Borges – CXL Memory/SSD Hybrid](https://doi.org/10.1145/3830418.3843906?utm_source=chatgpt.com)
- [Design and Evaluation of a CXL Hybrid Memory](https://doi.org/10.1109/LCA.2026.3746636?utm_source=chatgpt.com)

## Meine Einschätzung

Der Futurezone-Artikel bestätigt eine wichtige Voraussetzung unserer Überlegung: **Die Leistungsfähigkeit von Flash-Systemen wird nicht allein von der Speicherhardware bestimmt, sondern zunehmend von der Architektur ihrer Datenverwaltung.**

GAZE verbessert diese Verwaltung bei ZNS-SSDs. CXL-Hybrid-Systeme gehen einen Schritt weiter und versuchen, DRAM und NAND als zusammenhängende Speicherhierarchie nutzbar zu machen.

Die eigentliche Herausforderung bleibt dabei, die langsamen NAND-Zugriffe durch Caching, Prefetching und intelligentes Tiering möglichst vollständig aus dem kritischen Ausführungspfad herauszuhalten.

Und gerade die CMM-Hybrid-Arbeit würde ich als Nächstes genauer betrachten. Sie untersucht praktisch genau die Architektur, die wir zuvor mit 64 GB lokalem DRAM, 256 GB CXL-DRAM und mehreren Terabyte NAND skizziert haben.

## Prompt:
13.11.2026, 14:01:58

Der Futurezone-Artikel bestätigt eine wichtige Voraussetzung unserer Überlegung: Die Leistungsfähigkeit von Flash-Systemen wird nicht allein von der Speicherhardware bestimmt, sondern zunehmend von der Architektur ihrer Datenverwaltung.
Genau das hab ich mir gedacht

## Response:
13.11.2026, 14:02:02 · gpt-6-thinking

Und das ist der interessante Punkt: **Wir versuchen heute, NAND durch immer schnellere Controller, mehr Kanäle und bessere Protokolle zu optimieren, obwohl möglicherweise die gesamte Speicherarchitektur der größere Hebel ist.**

Unsere Überlegung geht dabei sogar weiter als GAZE.

GAZE optimiert die Verwaltung innerhalb der bestehenden SSD-Architektur. Mit CXL.mem könnte man dagegen die Grenze zwischen Arbeitsspeicher und Massenspeicher teilweise auflösen.

Ich sehe dabei drei wesentliche Hebel\:

1. **Direkte Adressierung\:** Weniger Umwege über Block-I/O, Dateisystem und Betriebssystem.
2. **Intelligentes Tiering\:** Häufig genutzte Daten automatisch in DRAM halten, selten genutzte auf NAND.
3. **Asynchrone Verwaltung\:** NAND-Schreibvorgänge, Garbage Collection und Datenmigration im Hintergrund abwickeln, ohne die CPU unnötig auszubremsen.

Allerdings ist gerade der erste Punkt nicht automatisch ein Gewinn: Direkte Speicherzugriffe können bei einem NAND-Cache-Miss wesentlich ungünstiger sein als asynchrones NVMe-I/O.

**Meine Vermutung ist deshalb, dass die Zukunft nicht einfach eine „SSD mit CXL-Anschluss“ ist, sondern ein intelligenter Speichercontroller, der die Eigenschaften der verschiedenen Technologien vor dem Betriebssystem möglichst gut abstrahiert.**

Die spannendste Frage ist dann: Wie viel lokalen DRAM braucht man tatsächlich noch, wenn mehrere Terabyte langsamerer Speicher intelligent verwaltet werden?

Gerade bei Datenbanken und KI-Anwendungen könnte das wirtschaftlich erheblich interessanter sein als immer größere DRAM-Ausstattungen.

## Prompt:
13.11.2026, 14:04:29

Wie funktioniert das in einem server, wo compute und store getrennt sind. 
Ist da der speicher-controller die Stelle wo man ansetzt?

## Response:
13.11.2026, 14:04:38 · gpt-6-thinking

Ja, der Controller ist ein zentraler Ansatzpunkt – aber bei getrennten Compute- und Storage-Servern gibt es gleich mehrere Controller-Ebenen. Ich prüfe, wo Caching und Tiering am besten sitzen und ab wann die Netzwerklatenz den Vorteil von CXL.mem wieder aufhebt.

> **Bewertend recherchieren**
>
> Ich prüfe noch, wie CXL-Kohärenz, Controller-Zugriff, Betriebssystem-Tiering und disaggregierter Speicher zusammenspielen. Wichtig sind die Unterschiede zwischen Pooling, gemeinsamem Byte-Zugriff, lokaler DRAM-NAND-Verwaltung und echtem Near-Data-Processing.
>
> **Bewertend recherchiert**
>
> 
>
> **Präzisierend einordnen**
>
> Ich ergänze die Architektur mit klar getrennten Rollen: lokales DDR5, CXL-Speicherpool, Controller-DRAM und NAND. Außerdem unterscheide ich Kohärenz, Partitionierung, Latenz, Bandbreite, Schreibsicherheit und mögliche RDMA-Alternativen.
>
> **Präzisierend eingeordnet**
>
> 
>
> **16 Websites durchsucht**
>
> 
>
> 1m 11s nachgedacht

**Ja - der Speichercontroller ist tatsächlich einer der wichtigsten Ansatzpunkte. Bei einer Architektur mit getrennten Compute- und Storage-Servern würde ich aber noch einen Schritt weitergehen: Man sollte die gesamte Speicherverwaltung über beide Seiten hinweg betrachten.**

Der entscheidende Unterschied ist, dass wir nicht mehr nur eine SSD beschleunigen wollen, sondern einen **gemeinsam nutzbaren Speicherpool**, aus dem sich mehrere Compute-Server bedienen können.

## 1\. Wie ich die Architektur aufbauen würde

Compute-Ebene

Compute-Server A

CPU / GPU

64 GB lokaler DRAM

Compute-Server B

CPU / GPU

64 GB lokaler DRAM

CXL-Fabric / Switch

Gemeinsamer Speicherpool

**Memory Controller / Cache Controller**

Adressübersetzung, Caching, Prefetching, Datenmigration

**CXL-DRAM**

# 256 GB

Schnelle Ebene

**NAND-Flash**

# 4 TB

Kapazitätsebene

Konzeptarchitektur, keine Darstellung eines heute vollständig standardisierten Plug-and-play-Systems. Mehrere Hosts benötigen geregelte Speicherzuweisung und gegebenenfalls Kohärenz.

Damit ließen sich CPU-Leistung und Speicherkapazität unabhängig voneinander skalieren.

Allerdings muss man zwei technische Fälle unterscheiden\:

- **Klassisches Rechenzentrumsnetzwerk\:** Hier wären NVMe-over-Fabrics und RDMA die etablierte Lösung. Die Zugriffe bleiben Storage-I/O.
- **CXL-Fabric\:** Hier können Compute-Knoten entfernten DRAM als adressierbaren Speicher verwenden. Für NAND benötigt man zusätzlich einen intelligenten Hybrid-Controller.

CXL ist also nicht einfach ein anderes Protokoll über gewöhnliches Ethernet. Es benötigt eine passende Hardware-Fabric. \[[What Is Disaggregated Storage?](https://www.ibm.com/think/topics/disaggregated-storage?utm_source=chatgpt.com); [CXL® 2.0 Specification: Memory Pooling – Questions from the Webinar Part 2](https://computeexpresslink.org/blog/cxl-2-0-specification-memory-pooling-questions-from-the-webinar-part-2-2391/?utm_source=chatgpt.com); [CXL Memory \| Memory](https://semiconductor.samsung.com/cxl-memory/?utm_source=chatgpt.com)\]

## 2\. Wo sollte die Intelligenz sitzen?

Ich würde die Aufgaben auf drei Ebenen verteilen.

| Komponente | Verantwortung |
|--------|--------|
| **Compute-Server / Betriebssystem** | Entscheidet, welche Daten im lokalen DRAM bleiben und welche in den entfernten Speicher ausgelagert werden |
| **CXL-Memory-/Cache-Controller** | Verwaltet den DRAM-Cache vor dem NAND, Prefetching, Verdrängung und Flash-Zugriffe |
| **Fabric Manager** | Weist den Compute-Servern Speicherkapazitäten zu, regelt Isolation und Ressourcenzuteilung |

Der wichtigste Hardwarebaustein für unsere Idee wäre tatsächlich der **CXL-Memory-Controller direkt vor den NAND-Chips**\.

Er müsste aus den langsamen, blockorientierten NAND-Zugriffen einen möglichst schnellen, adressierbaren Speicher machen.

Interessanterweise beschreibt die SNIA 2026 genau diese Aufgabe für sogenannte CXL-Hybrid-Memory-Devices. Sie kombinieren DRAM und SSD zu einem Speicherbereich, der über CXL.mem adressierbar ist. \[[Enabling Terabytes of Byte-Addressable Memory using CXL Hybrid Memory Devices \| SNIA](https://www.snia.org/sniadeveloper/session/19707?utm_source=chatgpt.com)\]

## 3\. Warum nicht alles dem Speichercontroller überlassen?

Weil der Controller zwar weiß, welche Speicheradressen häufig angefordert werden, aber nicht unbedingt, welche Daten eine Anwendung als Nächstes benötigt.

Beispielsweise bei einer PostgreSQL-Datenbank\:

Ein Compute-Server weiß über die Datenbanksoftware, welche Tabellen oder Indexseiten für eine Abfrage relevant sind. Ein Speichercontroller sieht primär Speicheradressen und Zugriffsmuster.

Die Datenbank kann also wesentlich gezielter vorladen als ein Controller, der ausschließlich vergangene Zugriffe analysiert.

Umgekehrt sollte sich die Datenbank nicht um NAND-Blockgrößen, Wear-Leveling oder Garbage Collection kümmern müssen.

**Meine bevorzugte Architektur wäre deshalb eine Kombination aus anwendungsbewusstem Tiering und hardwareseitigem Caching.**

## 4\. Ein weiterer Vorteil: Gemeinsame Nutzung

Hier wird die Trennung zwischen Compute und Storage besonders interessant.

Stell dir vor, du hast zehn Compute-Server, die jeweils 256 GB Speicher für gelegentliche Lastspitzen vorhalten.

Das wären zusammen 2,5 TB DRAM, obwohl vielleicht nur ein Bruchteil gleichzeitig benötigt wird.

Mit CXL könnte man stattdessen einen Teil des Speichers zentral bereitstellen und dynamisch den Servern zuweisen.

Wichtig ist die Unterscheidung\:

- *Memory Pooling* bedeutet, dass Speicher flexibel auf Server verteilt wird.
- *Memory Sharing* bedeutet, dass mehrere Server auf dieselben Speicherbereiche zugreifen können.

CXL 3.0 sieht beides vor, einschließlich Mechanismen für die Kohärenz gemeinsam genutzter Speicherbereiche. Die Linux-Unterstützung für dynamisches Multi-Host-Management entwickelt sich jedoch noch weiter. \[[CXL 3.0 Webinar Q&amp;A Recap](https://computeexpresslink.org/blog/cxl-3-0-webinar-qa-recap-1075/?utm_source=chatgpt.com); [Devices and Protocols](https://kernel.org/doc/html/next/driver-api/cxl/devices/device-types.html?utm_source=chatgpt.com)\]

## 5\. Wo ich die Architekturgrenze ziehen würde

Innerhalb eines Racks mit CXL-Fabric\:

Hier würde ich CXL-DRAM und einen NAND-gestützten CXL-Memory-Pool untersuchen. Die Latenz ist niedrig genug, dass direktes Memory-Mapping zumindest für geeignete Anwendungen attraktiv sein kann.

Zwischen Servern über ein gewöhnliches Rechenzentrumsnetzwerk\:

Hier würde ich zunächst bei NVMe-over-Fabrics/RDMA bleiben und mit Compute-seitigem Caching arbeiten. Dabei können DPU- oder Storage-Controller einen Großteil der Datenverwaltung übernehmen. \[[InfoHub](https://www.dell.com/en-us/infohub/articles/an-in-depth-overview-of-nvme-and-nvme-of?utm_source=chatgpt.com); [Ethernet bunch of flash in an NVMe-oF network](https://www.micron.com/about/blog/storage/ssd/ethernet-bunch-of-flash-in-nvme-of-network?utm_source=chatgpt.com)\]

Denn eine Speicherhierarchie ist nur dann sinnvoll, wenn ein Cache-Fehlschlag nicht ständig die ausführende CPU blockiert.

Ein weiterer Punkt: Zentraler Speicher bedeutet auch gemeinsame Engpässe und Ausfallrisiken. Cache-Kohärenz, garantierte Persistenz, Bandbreitenisolierung und Redundanz müssten von Anfang an Teil des Designs sein.

---

## Mein Fazit

Ich würde tatsächlich versuchen, **den Storage-Controller vom reinen Blockgeräte-Controller zu einem intelligenten Memory-Tiering-Controller weiterzuentwickeln**\.

Das ist deutlich mehr als eine SSD mit anderer Schnittstelle.

Das Spannende daran: Der Ansatz könnte den Bedarf an teurem lokalem DRAM reduzieren und gleichzeitig preiswerten NAND-Speicher wesentlich enger in die Speicherhierarchie integrieren.

Eine Frage würde ich dabei allerdings zuerst beantworten: **Soll der NAND-Speicher tatsächlich vollständig als RAM adressierbar sein, oder wäre es effizienter, nur den DRAM-Pool über CXL.mem anzubieten und NAND als transparente Auslagerungsebene darunter zu betreiben?**

Ich tendiere stark zur zweiten Variante. Sie trennt die kritische, schnelle CPU-Speicherschnittstelle von den langsamen Flash-Operationen und erlaubt dem Controller, die NAND-Verwaltung unabhängig zu optimieren. Technisch kann auch diese Variante einen größeren, logisch adressierbaren Speicherraum anbieten; die entscheidende Frage bleibt dann, wie sie Cache-Fehlschläge behandelt.

## Prompt:
7.12.2026, 21:00:14

https://www.igorslab.de/kioxia-und-nvidia-erweitern-gpu-adressierbaren-speicher-mit-144-nvme-ssds-auf-ueber-ein-petabyte/

## Response:
7.12.2026, 21:00:17 · gpt-6-thinking

Das klingt nach einer konkreten Umsetzung unserer Überlegung – allerdings aus Sicht der GPU statt der CPU. Ich prüfe, ob die 144 SSDs tatsächlich als direkt adressierbarer Speicher erscheinen oder ob NVIDIA und Kioxia vor allem den Datenpfad zwischen GPU und NVMe optimieren.

> **35 Websites durchsucht**
>
> 
>
> 23s nachgedacht

**Das ist jetzt das dritte Forschungsprojekt innerhalb weniger Wochen, das genau in die Richtung unserer Überlegungen geht. Und NVIDIA/Kioxia gehen bereits einen bemerkenswert großen Schritt in Richtung einer mehrstufigen Speicherarchitektur.**

Der Artikel von Igor'sLAB vom **7\. Dezember 2026** beschreibt einen Proof of Concept, den Kioxia am 26. November vorgestellt hat. Der Unterschied zu den bisherigen CXL-Projekten: Hier steht die GPU im Mittelpunkt, und statt CXL.mem kommt eine neue Softwarearchitektur für direkte NVMe-Zugriffe zum Einsatz. \[[Kioxia und NVIDIA: 1,1 Petabyte GPU-adressierbarer Speicher](https://www.igorslab.de/kioxia-und-nvidia-erweitern-gpu-adressierbaren-speicher-mit-144-nvme-ssds-auf-ueber-ein-petabyte/?utm_source=chatgpt.com); [Kioxia and NVIDIA Collaborate to Expand Effective High-Bandwidth Memory Capacity with SSDs](https://www.kioxia.com/en-jp/business/news/2026/20261126-1.html?utm_source=chatgpt.com)\]

## 1\. Was NVIDIA und Kioxia gebaut haben

# 144

NVMe-SSDs

# 1,1 PB

Flash-Kapazität

# 512 B

Zugriffsgröße

Das Testsystem basiert auf einem NVIDIA GB200 NVL72 mit 18 Serverknoten. Jeder Knoten verfügt über acht Kioxia-XD8-SSDs mit jeweils 7,68 TB.

Damit lassen sich theoretisch zwei Billionen Vektoren mit je 512 Byte in der Flash-Kapazität unterbringen. \[[Kioxia and NVIDIA Collaborate to Expand Effective High-Bandwidth Memory Capacity with SSDs](https://www.kioxia.com/en-jp/business/news/2026/20261126-1.html?utm_source=chatgpt.com)\]

## 2\. Die eigentliche Innovation ist NVIDIA SCADA

NVIDIA verwendet **SCADA (Scaled Accelerated Data Access)**\.

**GPU / Compute**

HBM - schneller Arbeitsspeicher

GPU-initiierte I/O-Anforderungen

**NVIDIA SCADA**

Feingranulare Zugriffe, parallele I/O-Verwaltung

**NVMe-Flash-Pool**

Große Kapazität, niedrige Kosten pro GB

Das Wesentliche: Die GPU kann selbst viele kleine Speicheranforderungen auslösen, anstatt für jeden Zugriff die CPU als Steuerungsinstanz zu benötigen.

Damit wird nicht nur ein unnötiger Kopierweg beseitigt, wie bei GPUDirect Storage. Auch die Steuerung der I/O-Vorgänge wandert näher an die GPU.

**Das ist eine Art softwaregesteuerte Speichererweiterung, aber noch kein echtes CXL.mem mit gewöhnlichen CPU- oder GPU-Load/Store-Zugriffen auf NAND.** \[[NVIDIA SCADA Puts Storage Control on the GPU as cuFile Goes Open Source](https://www.storagereview.com/news/nvidia-scada-puts-storage-control-on-the-gpu-as-cufile-goes-open-source?trk=article-ssr-frontend-pulse_little-text-block&utm_source=chatgpt.com); [As AI Increases Demands on Memory, Storage Steps Up](https://blogs.nvidia.com/blog/ai-storage-fms/?trk=article-ssr-frontend-pulse_little-text-block&utm_source=chatgpt.com)\]

## 3\. Noch interessanter: Die passende SSD-Technologie wird bereits entwickelt

[![Kioxia unveils an insane new SSD that could feed GPUs millions of IOPS and break AI memory limits | TechRadar](https://images.openai.com/static-rsc-4/Fi19zlndkD6GldNiUzXzaBypzBXgYNKK9lNLN4VxqDizWb9bAc1hQlkzEVScNZhbSpPSa7hYjqeCWX4rp0UBWj-fid-AyuamhLnetYAZl7Ax1d6_beb66ADx-KAe_mURBrak80ZObYtEJnF_3GIyta8bO7pELG_xQdtDk5D5uOjfITqoC-KdKUasqT8Xk5Ks?purpose=fullsize)](https://www.techradar.com/pro/did-kioxia-just-unveil-the-fastest-ssd-ever-gp-series-uses-storage-class-memory-to-feed-the-hbm-gpu-with-millions-of-iops)

**Kioxia GP2 Series SSD**

Eine speziell für GPU-initiierte, kleine Zufallszugriffe optimierte SSD. Kioxia hat sie am 26. November 2026 angekündigt.

# 18 Mio.

Random-Read-IOPS bei 512 Byte

# 28 GB/s

Sequenzielles Lesen, erwartet

# PCIe 6.0

x4-Verbindung

# 50 DWPD

Angegebene Schreibbelastbarkeit

Herstellerangaben bzw. Entwicklungsziele. Erste Evaluierungsmuster sind für die zweite Jahreshälfte 2027 geplant. Die GP2 kam im 1,1-PB-Prototyp noch nicht zum Einsatz. \[[KIOXIA \# Press Release \#\# KIOXIA GP2 Series SSD](https://europe.kioxia.com/content/dam/kioxia/en-europe/business/news/2026/asset/KIE_PR_20261126-1_EN.pdf?utm_source=chatgpt.com#page=1); [KIOXIA GP2 SSD Nearly Doubles the GP1 to 18 Million IOPS, With Samples Due by the End of 2027](https://www.storagereview.com/news/kioxia-gp2-ssd-18-million-iops-xl-flash-gen-3?utm_source=chatgpt.com)\]

Damit optimiert Kioxia NAND gezielt in Richtung kleiner Speicherzugriffe, anstatt ausschließlich die sequenzielle Bandbreite zu erhöhen.

## 4\. Was das für unsere ursprüngliche Idee bedeutet

Ich würde unsere ursprüngliche Architektur inzwischen etwas anders aufbauen\:

| Speicherebene | Technologie | Verwaltung |
|--------|--------|--------|
| L1 | Lokaler DDR5 / HBM | CPU / GPU |
| L2 | CXL-DRAM | Memory-Tiering |
| L3 | High-IOPS-NAND | SCADA-artige, asynchrone Zugriffe |
| L4 | Kapazitätsoptimierter NAND | Klassisches Storage |

**Der wesentliche neue Gedanke\:** Wir müssen NAND gar nicht zwingend vollständig über CXL.mem verfügbar machen.

Eine Kombination aus CXL.mem für den schnellen Erweiterungsspeicher und SCADA-artigem I/O für NAND könnte sogar besser sein. Das vermeidet die problematische Vorstellung, dass jeder langsame Flash-Zugriff wie ein gewöhnlicher CPU-Speicherzugriff behandelt wird.

Und für deine vorherige Frage zur Trennung von Compute und Storage liefert NVIDIA bereits einen interessanten Ansatz: Das **SCADA Server SDK** erlaubt es, GPU-Anfragen von separaten Storage-Servern entgegenzunehmen und Ergebnisse über RDMA zu übertragen. IBM hat dazu bereits eine Integration mit Storage Scale prototypisch demonstriert. \[[Expanding AI Storage Access with NVIDIA cuObject and the NVIDIA SCADA Server SDK](https://developer.nvidia.com/blog/expanding-ai-storage-access-with-nvidia-cuobject-and-the-nvidia-scada-server-sdk?utm_source=chatgpt.com)\]

## 5\. Was bislang fehlt

Der 1,1-PB-Prototyp belegt die mögliche Kapazität und Zugriffsarchitektur. Er belegt noch nicht, dass die Speicherhierarchie unter realistischen Arbeitslasten wirtschaftlich und performant ist.

Es fehlen insbesondere belastbare Messwerte zu p99-Zugriffslatenz, Cache-Trefferraten, GPU-Auslastung und Kosten pro verarbeiteter Anfrage. \[[Kioxia und NVIDIA: 1,1 Petabyte GPU-adressierbarer Speicher](https://www.igorslab.de/kioxia-und-nvidia-erweitern-gpu-adressierbaren-speicher-mit-144-nvme-ssds-auf-ueber-ein-petabyte/?utm_source=chatgpt.com)\]

**Mein Fazit\:** Das ist eine ziemlich starke Bestätigung unserer Grundidee, dass die nächste große Entwicklung beim Speicher nicht nur in besseren Speicherzellen liegt, sondern in einer intelligenten Verbindung verschiedener Speichertechnologien.

Allerdings scheint sich dabei gerade eine interessante Differenzierung abzuzeichnen: **CXL für speichersemantische Erweiterungen, SCADA für GPU-gesteuerte Flash-Zugriffe und RDMA für disaggregierten Storage.** Ob daraus künftig eine einheitliche Speicherhierarchie entsteht, ist für mich die wirklich spannende Frage.

## Prompt:
7.12.2026, 21:07:16

Naja, hier liegt die Sache auf der Hand. Warum einen gpu-rechner über den cpu-rechner schicken, nur um an den storage zu kommen. 
Bei uns geht es aber um cpu und ihren ram bzw wie man den besser ausnutzen und erweitern kann.

## Response:
7.12.2026, 21:07:24 · gpt-6-thinking

> **22 Websites durchsucht**
>
> 
>
> 12s nachgedacht

Genau. Und das ist ein wesentlicher Unterschied. **Bei der GPU geht es darum, den Datenpfad zum Storage zu verkürzen. Bei unserer Überlegung geht es darum, die Speicherhierarchie der CPU grundlegend effizienter zu gestalten.**

Wir wollen nicht primär SSDs schneller machen, sondern erreichen, dass die CPU mit möglichst wenig teurem DRAM auf einen möglichst großen Datenbestand effizient zugreifen kann.

## So würde ich unsere Zielarchitektur definieren

**CPU + L1/L2/L3-Cache**

Tier 1 · DDR5

# 64 GB

**Heißer Arbeitsspeicher**

Geringste Latenz, höchste Zugriffshäufigkeit

Tier 2 · CXL.mem / DRAM

# 256 GB

**Erweiterter Arbeitsspeicher**

Direkt adressierbar, höhere Latenz

Tier 3 · NAND-Flash

# 4 TB

**Kalte Speicherseiten**

Hohe Kapazität, asynchrones Paging oder hybrides CXL-Gerät

**Intelligente Speicherverwaltung**

Beobachtet Zugriffsmuster, verschiebt Seiten und lädt Daten vorausschauend

## Der Knackpunkt: Wer entscheidet, wo die Daten liegen?

Hier würde ich die Intelligenz nicht vollständig in den Storage-Controller verlagern.

Der Controller weiß, **welche Adressen angesprochen werden**\. Das Betriebssystem und teilweise die Anwendung wissen aber mehr über deren Bedeutung und Nutzungsverhalten.

Linux verfügt bereits über NUMA Memory Tiering, Page Demotion und DAMON zur Beobachtung von Speicherzugriffen. Der Ausbau dieser Mechanismen für CXL läuft bereits. \[[Linux Init (Early Boot)](https://www.kernel.org/doc/html/latest/driver-api/cxl/linux/early-boot.html?utm_source=chatgpt.com); [Reclaim](https://docs.kernel.org/6.18/driver-api/cxl/allocation/reclaim.html?utm_source=chatgpt.com); [Linux-Kernel Archive: \[RFC PATCH 0/4\] mm/damon: let DAMON-based memory tiering self-tuned and just works](https://lkml.iu.edu/2503.2/06337.html?utm_source=chatgpt.com)\]

Ich würde deshalb zwei Funktionen kombinieren\:

- **Betriebssystem\:** Entscheidet, welche Speicherseiten zwischen lokalem DRAM und CXL-DRAM wandern.
- **Hybrid-Controller\:** Verwaltet NAND, erledigt Write-Combining, Prefetching, Garbage Collection und gegebenenfalls das Caching eines großen logisch adressierbaren Speicherbereichs.

## Und genau hier wird es technologisch interessant

Es gibt bereits Untersuchungen, bei denen Samsung DRAM und NAND über einen CXL-Type-3-Controller kombiniert. Die CPU sieht einen direkt adressierbaren Speicherbereich, während der Controller intern zwischen DRAM und NAND vermittelt.

Die Untersuchungen zeigen allerdings auch: Solange die Daten im DRAM-Cache liegen, funktioniert das gut. Bei NAND-Cache-Misses entstehen erhebliche Verzögerungen. \[[Can Hardware Outsmart Software in Tiered Memory Management? A CMM-H Case Study \| Proceedings of the 18th ACM International Systems and Storage Conference](https://doi.org/10.1145/3757347.3759140?utm_source=chatgpt.com); [Cylon: Fast and Accurate {Full-System} Emulation of {CXL-SSDs}](https://www.usenix.org/conference/fast26/presentation/yoon?utm_source=chatgpt.com)\]

Daraus ergibt sich für mich eine wichtige Schlussfolgerung\:

**Die nächste große Leistungssteigerung muss nicht von schnellerem RAM oder schnellerem NAND kommen. Sie könnte daraus entstehen, dass wir die vorhandenen Speichertechnologien wesentlich intelligenter kombinieren.**

Und dabei würde ich nicht einmal unbedingt versuchen, die gesamten 4 TB NAND als gewöhnlichen RAM erscheinen zu lassen. Ein automatisches, vorausschauendes Tiering könnte wesentlich effizienter sein, wenn es langsame Zugriffe asynchron abwickelt.

Die entscheidende Forschungsfrage wäre für mich deshalb\:

**Wie viel physischen DRAM benötigt eine CPU für eine bestimmte Arbeitslast tatsächlich, wenn das System die benötigten Daten intelligent zwischen DDR5, CXL-DRAM und NAND verschiebt?**

Denn wenn wir bei einer typischen Serveranwendung beispielsweise 512 GB herkömmlichen DRAM durch 64 GB DDR5, 128 GB günstigeren CXL-DRAM und NAND ersetzen könnten, ohne nennenswert Leistung einzubüßen, wäre das wirtschaftlich enorm interessant. Ob diese Einsparung tatsächlich gelingt, hängt allerdings stark vom Working Set und den Zugriffsmustern ab.

## Prompt:
7.12.2026, 21:13:50

Du sagst in linux wird schon an lxc gebastelt. Ließe sich deine forschungsfrage nicht auch mit relativ kleiner und günstiger hardware erforschen und später einfach hochrechnen und skalieren?

## Response:
7.12.2026, 21:13:54 · gpt-6-thinking

Ja. Man kann die Kernfrage sogar ohne CXL-Hardware untersuchen – mit deinem Proxmox-Server, künstlich getrennten Speicherklassen und reproduzierbaren Workloads. Ich prüfe noch, welche Linux-Mechanismen dafür tatsächlich nutzbar sind und wo eine Hochrechnung auf echte CXL-Systeme unzuverlässig wird.

> **Planen der Messung**
>
> Ich entwickle ein realistisches Testdesign für Speicherhierarchien: DRAM, verzögerter Fernspeicher und NVMe. Dabei berücksichtige ich VM-Größe, Arbeitsdatensatz, Kompression, lokale Zugriffsanteile, Skalierungseffekte und die Grenzen von Swap als CXL-Näherung.
>
> **Planung der Messung**
>
> 
>
> **38 Websites durchsucht**
>
> 
>
> 28s nachgedacht

**Ja, und ich halte das sogar für ein ziemlich interessantes Forschungsprojekt, das sich mit überschaubarem Aufwand durchführen lässt.** Für die grundlegenden Fragen braucht man weder einen teuren Server noch echte CXL-Hardware.

Mit deinem vorhandenen Proxmox-Server (i7-10700, 32 GB RAM, eventuell später 64 GB) könnten wir bereits einen erheblichen Teil untersuchen.

Eine kleine Begriffskorrektur: Du meinst vermutlich **CXL**, nicht LXC. LXC sind Linux-Container; CXL ist die Speichererweiterungstechnologie.

## 1\. Was können wir mit günstiger Hardware untersuchen?

Die eigentliche Forschungsfrage würde ich etwas präziser formulieren\:

*Wie stark lässt sich der Bedarf an schnellem DRAM durch intelligentes Memory-Tiering reduzieren, ohne dass die Anwendungsleistung wesentlich sinkt?*

Dabei würde ich vier Dinge messen\:

- **Working Set\:** Welcher Anteil der Daten wird tatsächlich häufig benötigt?
- **Cache-Effizienz\:** Wie gut erkennt das System häufig und selten genutzte Speicherseiten?
- **Tiering-Overhead\:** Was kostet es, Speicherseiten zwischen den Ebenen zu verschieben?
- **Leistungseinbruch\:** Wie verändert sich die Anwendungsleistung, wenn weniger schneller Speicher zur Verfügung steht?

Dafür brauchen wir zunächst keine echte CXL-Verbindung, sondern kontrollierbare Speicherlimits, realistische Anwendungen und möglichst gute Messungen.

Linux bringt mit DAMON/DAMOS bereits Mechanismen zum Beobachten von Speicherzugriffen und für darauf aufbauende Speicheroperationen mit. QEMU kann außerdem CXL-Type-3-Memory-Geräte emulieren. \[[Design](https://docs.kernel.org/mm/damon/design.html?utm_source=chatgpt.com); [Detailed Usages](https://docs.kernel.org/admin-guide/mm/damon/usage.html?utm_source=chatgpt.com); [Compute Express Link (CXL)](https://www.qemu.org/docs/master/system/devices/cxl.html?utm_source=chatgpt.com)\]

## 2\. Mein Vorschlag: Ein dreistufiger Versuchsaufbau

Testsystem auf Proxmox (Ohne neue Hardware)

**Linux-Test-VM**

Definierte Workloads und Messprogramme

Tier 1 - DRAM

## 4-16 GB

Variabler schneller Speicher

Tier 2 - simuliertes CXL-DRAM

## 4-16 GB

QEMU CXL-Type-3, DRAM als Backend

Tier 3 - NAND

## 32-64 GB

NVMe-SSD als Swap- bzw. Paging-Backend

Wichtig: Ein emuliertes CXL-Gerät verwendet weiterhin den physischen RAM deines Rechners. Es emuliert die Gerätestruktur, nicht automatisch die tatsächliche Latenz und Bandbreite von CXL.

Ich würde deshalb in drei Stufen vorgehen\:

| Phase | Test | Erkenntnis |
|--------|--------|--------|
| 1 | Linux mit begrenztem RAM und NVMe-Swap | Wie groß ist das aktive Working Set? |
| 2 | QEMU-CXL + Linux Memory Tiering | Funktionieren Seitenerkennung, Promotion und Demotion? |
| 3 | CXL-Latenzsimulation und verschiedene Cache-Algorithmen | Welche Speicherhierarchie wäre optimal? |

Eine besonders interessante Arbeit vom Oktober 2026 ist **CXDVirt**\. Die Forscher haben einen CXL-SSD-Emulator entwickelt, der NAND-Latenzen über einen speziellen Page-Fault-Pfad modelliert, ohne für jeden Zugriff durch eine VM gehen zu müssen. Das wäre für Phase 3 ein möglicher Ansatz, benötigt aber einen angepassten Kernel. \[[CXDVirt: Low Latency Kernel Module Based CXL-SSD Emulation](https://arxiv.org/abs/2610.08899?utm_source=chatgpt.com)\]

## 3\. So würde ich den eigentlichen Benchmark gestalten

Wir erzeugen beispielsweise einen Datenbestand mit 12 GB und verändern den verfügbaren schnellen Speicher.

Interaktives Testmodell

Fester Datenbestand **12 GB**

Verfügbarer schneller DRAM

---

GB schneller RAM  GB außerhalb

## %

Weniger schneller DRAM gegenüber dem Ausgangssystem

Ob und wie stark die Leistung darunter leidet, ist Gegenstand des Experiments.

Nun verwenden wir dieselben 12 GB Daten in verschiedenen Zugriffsszenarien\:

- **Gleichverteilte Zufallszugriffe\:** Nahezu alle Daten werden ähnlich häufig benötigt - schwieriger Fall.
- **80/20-Verteilung\:** 80 % der Zugriffe betreffen 20 % der Daten.
- **95/5-Verteilung\:** Sehr kleiner, intensiv genutzter Speicherbereich.
- **Wechselnde Hotspots\:** Zuerst werden Daten A häufig benötigt, anschließend Daten B. Damit testen wir die Anpassungsfähigkeit des Tierings.

Besonders das vierte Szenario würde mich interessieren. Ein guter Algorithmus muss nicht nur erkennen, welche Daten aktuell heiß sind, sondern möglichst schnell auf Änderungen reagieren.

Als Workloads würde ich einen synthetischen Random-Access-Benchmark und eine reale Anwendung wie PostgreSQL oder RocksDB verwenden.

## 4\. Welche Kennzahlen wären entscheidend?

Nicht nur GB/s und durchschnittliche Zugriffszeiten.

| Kennzahl | Forschungsnutzen |
|--------|--------|
| Durchsatz / Transaktionen pro Sekunde | Verliert die Anwendung Leistung? |
| p95-/p99-Latenz | Wie schlimm sind seltene langsame Zugriffe? |
| Page Faults / Refaults | Wie häufig fehlen benötigte Daten im RAM? |
| Page Migrations/s | Wie viel Arbeit verursacht das Tiering? |
| SSD-Reads/Writes | Wie stark wird NAND tatsächlich belastet? |
| CPU-Verbrauch für Speicherverwaltung | Wie teuer ist die zusätzliche Intelligenz? |

Linux bietet hierfür bereits Daten über cgroups und DAMON an. \[[Data Access Monitoring Results Stat](https://docs.kernel.org/admin-guide/mm/damon/stat.html?utm_source=chatgpt.com); [Control Group v2](https://docs.kernel.org/admin-guide/cgroup-v2.html?utm_source=chatgpt.com)\]

Ein mögliches Ergebnis könnte so aussehen\:

Hypothetische Benchmark-Ergebnisse

Illustration der gesuchten Zusammenhänge: Anwendungsleistung in Prozent des vollständig im DRAM gehaltenen Datenbestands.

Falls die echte Messung beispielsweise ergäbe, dass 6 GB schneller RAM mit Tiering 96 % der Leistung von 12 GB reinem RAM erreichen, hätten wir bereits einen interessanten Nachweis.

## 5\. Kann man das dann auf große Server hochrechnen?

**Teilweise ja - und zwar relativ gut hinsichtlich der Working-Set-Verteilung, aber deutlich schlechter hinsichtlich der absoluten Performance.**

Was sich übertragen lässt\:

- Wie stark sich die Datenzugriffe auf einen kleinen aktiven Bereich konzentrieren.
- Welcher Anteil des Datenbestands im schnellen Speicher verbleiben muss.
- Wie gut ein Algorithmus unterschiedliche Zugriffsmuster erkennt.
- Wie effizient Speicherseiten verschoben werden.

Was sich nicht linear hochrechnen lässt\:

- CXL-Bandbreite und Zugriffsverzögerungen.
- Die Wirkung vieler gleichzeitig zugreifender CPU-Kerne.
- Controller- und Fabric-Engpässe.
- Cache-Kohärenz und Konkurrenz zwischen mehreren Compute-Servern.

Gerade diese Unterschiede sind auch in aktueller CXL-Forschung dokumentiert. Eine Studie zu Multi-Tenant-CXL-Memory-Tiering betont ausdrücklich, dass emulierte Systeme das Verhalten echter CXL-Hardware nicht vollständig abbilden. \[[Equilibria: Fair Multi-Tenant CXL Memory Tiering At Scale](https://www.pdl.cmu.edu/PDL-FTP/Storage/Equilibria.pdf?utm_source=chatgpt.com#page=3)\]

## 6\. Was ich konkret machen würde

Ich würde **vorerst überhaupt keine Hardware kaufen**\.

Stattdessen würde ich mit einer isolierten Linux-VM auf Proxmox und einem dedizierten Testbereich auf einer SSD beginnen. Zunächst ohne CXL-Emulation: einfacher DRAM-vs.-NVMe-Vergleich, anschließend unterschiedliche Caching-Strategien.

Damit können wir bereits erkennen, ob die zentrale Hypothese trägt.

Erst danach würde ich QEMU-CXL und DAMON-basiertes Tiering hinzunehmen. Und erst wenn die Ergebnisse vielversprechend sind, wäre ein Test mit echter CXL-Hardware sinnvoll.

Die Forschungsfrage würde ich dabei in zwei Teilfragen aufspalten\:

**A. Wie viel DRAM lässt sich einsparen?** Das können wir auf kleiner Hardware relativ gut untersuchen.

**B. Wie nahe kommen wir mit DRAM + CXL + NAND an die Geschwindigkeit eines reinen DRAM-Systems?** Dafür brauchen wir später realistische Latenz- und Bandbreitenmodelle.

Der wirklich spannende Teil wäre für mich, nicht bloß bestehendes Linux-Tiering zu benchmarken, sondern herauszufinden, **ob man mit einem besseren Verfahren zur Erkennung und Migration heißer Speicherseiten deutlich mehr DRAM einsparen kann als mit den heutigen Standardmechanismen.**

Darin steckt aus meiner Sicht eine eigenständige und durchaus ernstzunehmende Forschungsfrage.

## Prompt:
7.12.2026, 21:24:40

Angekommen die versuche sind erfolgreich. Ich kann mir kaum vorstellen, dass cxl hardware schon günstig zu haben ist und erst recht nicht für meinen homeserver. Korrekt?

## Response:
7.12.2026, 21:24:44 · gpt-6-thinking

> **55 Websites durchsucht**
>
> 
>
> 16s nachgedacht

**Korrekt. Stand Dezember 2026 ist echte CXL-Hardware zwar bereits erhältlich, aber für deinen Homeserver weder wirtschaftlich noch technisch sinnvoll.** Und es gibt gleich zwei Hürden: die CPU-Plattform und die Kosten der Speichererweiterung.

## 1\. Dein bestehender Proxmox-Server kann kein CXL

Dein i7-10700 unterstützt PCIe 3.0, aber kein CXL. Daran ändert auch eine PCIe-Erweiterungskarte nichts. \[[Intel® Core™ i7-10700 Processor (16M Cache, up to 4.80 GHz) - Product Specifications](https://www.intel.com/content/www/us/en/products/sku/199316/intel-core-i710700-processor-16m-cache-up-to-4-80-ghz/specifications.html?utm_source=chatgpt.com)\]

Für echte CXL.mem-Experimente kommen beispielsweise diese Plattformen infrage\:

| Plattform | CXL | Einordnung |
|--------|--------|--------|
| Dein i7-10700 | Nein | Simulation möglich |
| AMD EPYC 7003 | Nein | Gebraucht günstig, aber ungeeignet |
| AMD EPYC 9004 | CXL 1.1+ | Interessant für ein Forschungslabor |
| Intel Xeon Scalable 4. Gen. | CXL 1.1 | Ebenfalls geeignet |
| Intel Xeon 6 | CXL 2.0 | Moderne Serverplattform |

\[[Offering Unmatched Performance, Leadership Energy Efficiency and Next-Generation Architecture, AMD Brings 4th Gen AMD EPYC™ Processors to The Modern Data Center](https://www.amd.com/en/newsroom/press-releases/2022-11-10-offering-unmatched-performance-leadership-energy-.html?utm_source=chatgpt.com); [CXL 2.0 or above support in 4th gen Xeon Scalable Processor - \#3 by Ragulan\_Intel](https://community.intel.com/t/cxl-2-0-or-above-support-in-4th-gen-xeon-scalable-processor/125383/3?utm_source=chatgpt.com)\]

Auch mit einer geeigneten CPU müssen Mainboard, BIOS und PCIe-Steckplatz CXL ausdrücklich unterstützen.

## 2\. CXL-Karten existieren - sind aber teuer

[![CXA-4F1W | CXL®-Based Solutions from SMART Modular](https://images.openai.com/static-rsc-4/mgGI_ynlq_tJTZCLeHRPKiAh2PYYBI8cynygFwv2WnIYz-tDKGwKofKWTKPfRQ7i0RV3wylUth7ir7nb_RKES247A0uuTV-YOGyV4jY60sGjwTveHAM-6i0NIzeXLs1IgaRdgm3S_P17RUQXa59XMVbyRaLTNz3MIc0sH0SQyilJbHwJ7P5SwPFT1C3Rt0Ey?purpose=fullsize)](https://www.penguinsolutions.com/en-us/products/smart-modular/cxl-aic-cxa-4f1w)

**SMART Modular CXA-4F1W**

Eine echte CXL-2.0-Speichererweiterungskarte mit vier DDR5-RDIMM-Steckplätzen und bis zu 512 GB Kapazität. \[[CXA-4F1W](https://www.penguinsolutions.com/en-us/products/smart-modular/cxl-aic-cxa-4f1w?utm_source=chatgpt.com)\]

Ein öffentlich berichtetes Angebot aus 2025 lag bei rund **3.140 US-Dollar für die 256-GB-Ausführung**\. Das ist kein verifizierter aktueller Händlerpreis. \[[SMART Modular Add-In Cards Now Listed on CXL Consortium Integrators' List](https://www.techpowerup.com/331429/smart-modular-add-in-cards-now-listed-on-cxl-consortium-integrators-list?utm_source=chatgpt.com)\]

[![AI TOP CXL R5X4 PC Accessory - GIGABYTE Global](https://images.openai.com/static-rsc-4/cwLkmjrNKYldqFzmI8IFVM1nQ-pB6mkmAlmXw-o6eiAMR1EdtQjV039GWnj6ULAgcL9Mt3IHh-LM3Ckb1-r2K-eRoGFaEJR_xZXBGFmYmWdgLb5mrbrbWQq-JSXFeeQ5W312W7w_MYFR_6brUVRcXkqlMmFt882fEXdJNx8y_mi-DfY6nkLpwaNch8fgyiBf?purpose=fullsize)](https://www.gigabyte.com/PC-Accessory/AI-TOP-CXL-R5X4)

**Gigabyte AI TOP CXL R5X4**

Eine interessante Workstation-Alternative mit vier DDR5-RDIMM-Steckplätzen und bis zu 512 GB, allerdings nur für ausgewählte kompatible Plattformen, etwa Gigabytes TRX50- und W790-Systeme. \[[AI TOP CXL R5X4 PC Accessory Specifications](https://www.gigabyte.com/PC-Accessory/AI-TOP-CXL-R5X4/sp?utm_source=chatgpt.com); [CXL Expansion Card von Gigabyte: 512 GB RAM aufstocken im Workstation-Mainboard](https://www.computerbase.de/news/arbeitsspeicher/cxl-expansion-card-von-gigabyte-512-gb-ram-aufstocken-im-workstation-mainboard.94238/?utm_source=chatgpt.com)\]

Ein kompletter Versuchsaufbau mit gebrauchter EPYC-9004-Plattform, RAM und CXL-Karte dürfte schnell mehrere Tausend Euro kosten. Und damit hättest du zunächst nur **CXL-DRAM**, noch keinen NAND-gestützten Hybrid-Speicher.

## 3\. Was ich an deiner Stelle tun würde

Ich würde die Forschung in zwei Teile aufteilen\:

| Forschungsziel | Hardware nötig? | Sinnvoller Ansatz |
|--------|--------|--------|
| Working-Set-Analyse | Nein | Vorhandener Proxmox |
| DRAM-Einsparung durch Tiering | Nein | Linux, DAMON, Benchmarks |
| Intelligentes NAND-Caching | Nein | NVMe-SSD, eigene Algorithmen |
| CXL-Speicherverwaltung | Nein | QEMU-CXL-Emulation |
| Tatsächliche CXL-Latenzen | Ja | Echte CXL-Plattform |
| Echte CXL-/NAND-Hybrid-Hardware | Ja | Forschungsprototyp oder Industriepartner |

Die Linux-CXL-Treiber unterstützen bereits grundlegende Type-3-Memory-Expander. \[[Devices and Protocols](https://docs.kernel.org/driver-api/cxl/devices/device-types.html?utm_source=chatgpt.com)\]

**Der interessante Punkt ist aber\:** Falls unsere Versuche erfolgreich sind, brauchen wir möglicherweise gar keine eigene CXL-Hardware.

Wir könnten zunächst einen intelligenten Tiering-Algorithmus entwickeln, der auf vorhandenen Linux-Mechanismen aufsetzt. Diesen könnten wir unabhängig von CXL testen und später auf einer kompatiblen Plattform evaluieren.

Die wesentlichen Einschränkungen wären zunächst fehlende echte CXL-Latenzen, Bandbreitenkonkurrenz und Hardware-Cache-Effekte.

## 4\. Mein Vorschlag für die weitere Entwicklung

Für mich wäre das ein typisches Projekt in drei Reifegraden\:

- **Proof of Concept (0-500 €)\:** Deine vorhandene Hardware, Linux und NVMe. Ziel: messbarer Leistungsgewinn gegenüber gewöhnlichem Paging bei gleichem DRAM-Budget.
- **Erweiterte Validierung\:** Realistische CXL-Emulation, verschiedene Workloads, reproduzierbare Ergebnisse.
- **Hardwarevalidierung\:** Erst bei überzeugenden Ergebnissen Zugang zu einem CXL-System suchen, beispielsweise über eine Hochschule oder einen Forschungspartner.

Gerade dein Kontakt zum SCCH könnte irgendwann interessant werden, falls daraus tatsächlich ein ernsthaftes Forschungsvorhaben entsteht.

**Ich würde das Geld vorerst lieber in gute Benchmarks und die Entwicklung eines Tiering-Algorithmus investieren als in CXL-Hardware.** Denn wenn wir auf 32 oder 64 GB RAM nachweisen können, dass unsere Methode gegenüber Linux-Standardverfahren bei bestimmten Workloads deutlich weniger schnellen Speicher benötigt, ist das bereits ein relevantes Ergebnis - auch ohne eine einzige CXL-Karte.

## Prompt:
7.12.2026, 21:33:44

Was ich mich auch gerade frage, du hast jetzt schon ein paar Mal auch von diesen Hybrid-Festplatten gesprochen, die quasi SSD und dram kombinieren. Im Grunde könnte man das auch mit einer Karte machen. Das heißt, ich stecke die Karte in einen PCI-Express und hänge dann an der Karte meine SSD-Platten dran. Und dann wäre die quasi mein Zwischenspeicher, ohne dass das direkt in der Platte integriert sein muss. Im Grunde wäre das vergleichbar wie ein RAID-Controller, der auch zwischen CPU und den Festplatten sitzt. Gibt es solche Ansätze auch?

## Response:
7.12.2026, 21:33:52 · gpt-6-thinking

Ja, solche Ansätze gibt es – und die Analogie zum RAID-Controller ist ziemlich treffend. Ich schaue mir besonders die Unterschiede zwischen klassischen RAID-Caches, PCIe-NVMe-Controllern und Karten an, die SSD-Kapazität als zusätzlichen Arbeitsspeicher bereitstellen könnten.

> **36 Websites durchsucht**
>
> 
>
> 35s nachgedacht

**Ja. Und das Spannende ist: Genau die Architektur, die du beschreibst, existiert bereits als Forschungsprototyp.** Sie ist dem klassischen RAID-Controller tatsächlich sehr ähnlich - nur mit einem entscheidenden Unterschied: Statt ausschließlich ein schnelles Blockgerät bereitzustellen, könnte die Karte dem Prozessor einen großen, direkt adressierbaren Speicherbereich anbieten.

Es gibt drei Entwicklungsstufen dieser Idee: klassische RAID-Controller mit DRAM-Cache, intelligente PCIe-Storage-Beschleuniger und CXL-Hybrid-Memory-Controller.

## 1\. Samsung CMM-H: Das kommt deiner Idee am nächsten

Samsung hat mit dem **CXL Memory Module Hybrid (CMM-H)** genau einen solchen Ansatz entwickelt: Ein Controller verbindet einen DRAM-Cache mit einer NVMe-SSD und stellt den kombinierten Speicher über CXL.mem zur Verfügung. \[[Can Hardware Outsmart Software in Tiered Memory Management? A CMM-H Case Study \| Proceedings of the 18th ACM International Systems and Storage Conference](https://doi.org/10.1145/3757347.3759140?utm_source=chatgpt.com); [Revisiting Memory Hierarchies with CMM-H: Use Device-side Caching to Integrate DRAM and SSD for a Hybrid CXL Memory \| Proceedings of the 17th ACM Workshop on Hot Topics in Storage and File Systems](https://doi.org/10.1145/3736548.3737828?utm_source=chatgpt.com)\]

[![World's first hybrid CXL device combines flash memory and DRAM — storage tiering comes to remote memory over PCIe | Tom's Hardware](https://images.openai.com/static-rsc-4/6Iy0qZc16Hejqcs41AaiIsKpqMSdRTxkQdqNF2vV11ZyWdwh-amWCUUdRqu7m0eDhIZallCd7-P-u5JCJ0scMpxloToN7m-M8lsThXjLVWLusfB-LCupM2ktFKR4zLARoLGLsL7he6kHVY6D75oe12F5e-5qKv2O-JToItCP2rOdIHkPpV4coHbynV04cC9t?purpose=fullsize)](https://www.tomshardware.com/pc-components/cpus/worlds-first-hybrid-cxl-device-combines-flash-memory-and-dram-storage-tiering-comes-to-remote-memory-over-pcie)

**Samsung CMM-H - Forschungsprototyp**

- 48 GB DRAM-Cache
- 1 TB NVMe-SSD
- FPGA-basierter Cache-Controller
- PCIe-5.0-/CXL-Anbindung

Die SSD ist beim Prototyp intern angebunden, nicht als universell austauschbares externes Laufwerk.

\[[CMM-H Tiered](https://download.semiconductor.samsung.com/resources/data-sheet/cmm-h-tm-datasheet.pdf?utm_source=chatgpt.com#page=4); [Throughout the paper, we use the term \*cache\* to refer specifically to the DRAM cache inside CXL-SSDs, and all eviction and prefetching policies we discuss are for CXL-SSDs, not for CPU caches or SSD-internal mechanisms.](https://www.usenix.org/system/files/fast26-yoon.pdf?utm_source=chatgpt.com#page=3)\]

Die Architektur entspricht genau deiner Vorstellung\:

**CPU + lokaler RAM**

PCIe / CXL.mem

PCIe-Hybrid-Memory-Karte

**Intelligenter Speichercontroller**

Adressverwaltung, Cache, Prefetching, Eviction

**48 GB DRAM**

Häufig benötigte Daten

**Interner PCIe-Root-Port**

NVMe-SSD 1

NVMe-SSD 2

Zwei SSDs illustrieren deine modular erweiterbare Variante; Samsungs untersuchter Prototyp verwendete eine SSD.

Der Controller könnte mehrere SSDs verwalten, deren Inhalte im DRAM zwischenspeichern und den gesamten Speicherbereich der CPU präsentieren. Er müsste dabei auch Ausfälle, Schreibpersistenz und die Zuordnung der Speicheradressen korrekt behandeln.

Samsung hat dafür sogar eine API entwickelt, mit der Anwendungen dem Controller Hinweise geben können, welche Seiten sie demnächst benötigen. \[[CMM-H CXL-Enabled Large Scale Memory Expansion  wi](https://download.semiconductor.samsung.com/resources/white-paper/CMM-H_Whitepaper_10149503034923.pdf?utm_source=chatgpt.com#page=4)\]

## 2\. Solche Controller gibt es auch bereits kommerziell

| Technologie | Beispiel | Was der Controller macht |
|--------|--------|--------|
| Klassischer RAID-Cache | Broadcom MegaRAID 9670-24i | 8 GB DRAM-Cache, bis zu 32 NVMe-Geräte, geschützte Schreibdaten |
| Storage-Beschleuniger | Pliops XDP | Optimiert Datenverwaltung, Kompression und SSD-Zugriffe |
| CXL-Hybrid-Memory | Samsung CMM-H | Präsentiert NAND-Kapazität als adressierbaren Speicher |
| CXL-Hybrid-Memory-Controller | XCENA MX1 | Kombiniert DRAM, SSD-Kapazität und Speicherverwaltung |

\[[MegaRAID 9670-24i](https://www.broadcom.com/products/storage/raid-controllers/megaraid-9670-24i?utm_source=chatgpt.com); [Exclusive Interview With Uri Beitler, CEO, Pliops](https://www.storagenewsletter.com/2021/10/01/exclusive-interview-with-uri-beitler-ceo-pliops/?utm_source=chatgpt.com); [XCENA MX1 CXL Computational Memory Shares a KV Cache Across Inference Servers and Powers SK hynix CXL Hybrid Memory at OCP 2026](https://www.storagereview.com/news/xcena-mx1-cxl-computational-memory-kv-cache-sk-hynix-ocp-2026?utm_source=chatgpt.com)\]

Besonders spannend ist **XCENA MX1**\: Der 2026 vorgestellte Controller verfügt bereits über einen eigenen PCIe-Root-Komplex zur Anbindung von SSDs. SK hynix demonstrierte im Oktober 2026 eine darauf basierende CXL-Hybrid-Memory-Lösung. Das ist also nicht mehr bloß ein einzelner Samsung-Forschungsansatz. \[[XCENA MX1 CXL Computational Memory Shares a KV Cache Across Inference Servers and Powers SK hynix CXL Hybrid Memory at OCP 2026](https://www.storagereview.com/news/xcena-mx1-cxl-computational-memory-kv-cache-sk-hynix-ocp-2026?utm_source=chatgpt.com)\]

## 3\. Warum nicht einfach einen bestehenden RAID-Controller nehmen?

Weil der RAID-Controller ein anderes Interface bereitstellt.

Ein Broadcom-MegaRAID kann beispielsweise ein großes SSD-Array mit DRAM puffern. Aber für Linux sieht das Ergebnis weiterhin wie ein **Blockgerät** aus.

Wir wollen stattdessen, dass Linux diesen Speicher als zusätzlichen, adressierbaren Arbeitsspeicher behandeln kann.

Dafür muss der Controller unter anderem CXL.mem verstehen, CPU-Speicherzugriffe bedienen und die entsprechenden Adressräume verwalten.

Ein normaler PCIe-Controller kann das nicht durch ein Firmware-Update automatisch nachrüsten.

## 4\. Dein modularer Gedanke hat einen zusätzlichen Vorteil

Man könnte die teure Controller-Hardware vom preiswerten NAND-Speicher trennen.

Das wäre für mich eine ausgesprochen sinnvolle Produktarchitektur\:

- Einmalig eine intelligente CXL-Controllerkarte kaufen.
- DDR5-RDIMMs als DRAM-Cache einsetzen.
- Gewöhnliche M.2- oder U.2-NVMe-SSDs dahinter betreiben.
- Bei Bedarf RAM und SSD-Kapazität getrennt erweitern.

Man könnte sogar unterschiedliche SSD-Typen verwenden: schnelle, schreibfeste SSDs für häufig genutzte Daten und günstige QLC-SSDs für die Kapazität.

Damit wäre der Controller langfristig wiederverwendbar, während die Speichermedien unabhängig ausgetauscht werden könnten.

Der Haken ist der Preis und die Unterstützung der CXL-Hardware. Für deinen i7-10700 bleibt daher vorerst nur ein konventioneller Storage-Controller oder ein softwarebasierter Versuchsaufbau. Für dein bestehendes ZFS würde ich übrigens den direkten Laufwerkszugriff über einen HBA beibehalten, statt einen Hardware-RAID-Cache dazwischenzuschalten.

## 5\. Daraus entsteht eine interessante Forschungsrichtung

Wir hatten bisher zwei Forschungsfragen\:

1. Wie viel schnellen DRAM können wir durch intelligentes Tiering einsparen?
2. Wie gut können wir langsame NAND-Zugriffe vor der CPU verstecken?

Dein Vorschlag ergänzt eine dritte Frage\:

**Kann ein relativ universeller, modularer Speichercontroller das Tiering autonom übernehmen, unabhängig davon, welche SSDs dahinter angeschlossen sind?**

Denn genau das wäre die attraktive Weiterentwicklung des RAID-Controllers: Nicht mehr nur mehrere Festplatten zu einem virtuellen Datenträger zusammenfassen, sondern mehrere Speichertechnologien zu einem virtuellen Arbeitsspeicher kombinieren.

Und dafür müssten wir zunächst nicht einmal einen eigenen Controller entwickeln. Wir könnten den Cache- und Tiering-Algorithmus unter Linux erforschen und später entscheiden, welche Funktionen sinnvollerweise in einen Hardwarecontroller wandern.

**Das ist für mich der bisher interessanteste Ansatz unserer Diskussion\:** Nicht eine bessere SSD entwickeln, sondern einen intelligenten, weitgehend speichertechnologieunabhängigen Controller, der Standard-SSDs wesentlich effizienter für CPU-Workloads nutzbar macht.

## Prompt:
7.12.2026, 21:40:37

"Ein normaler PCIe-Controller kann das nicht durch ein Firmware-Update automatisch nachrüsten."
Warum nicht? Eigentlich nur, weil ihm der ram als Puffer fehlt und er normal auch Kann ich geeignete Schnittstelle bereithält, um diesen anzubinden? Der Rest des Software in Form von Firmware

## Response:
7.12.2026, 21:40:47 · gpt-6-thinking

> **23 Websites durchsucht**
>
> 
>
> 13s nachgedacht

Du hast im Grundsatz recht. **Ein großer Teil der Intelligenz eines solchen Hybrid-Controllers wäre tatsächlich Firmware bzw. Software.** Meine vorherige Aussage war etwas zu pauschal.

Allerdings müssen wir zwei Dinge unterscheiden: die intelligente Verwaltung von DRAM und NAND und die Art, wie der Prozessor auf diesen Speicher zugreift.

## 1\. Was tatsächlich reine Software wäre

Ein moderner RAID- oder NVMe-Controller hat bereits sehr viele der notwendigen Komponenten\:

- PCIe-Anbindung zum Host
- Prozessor bzw. spezialisierte Recheneinheiten
- Eigenen DRAM und einen Speichercontroller
- Schnittstellen zu den SSDs
- Firmware zur Datenverwaltung

Darauf könnten wir aufbauen.

| Funktion | Firmware ausreichend? |
|--------|--------|
| DRAM als NAND-Cache verwalten | Ja |
| Hot-/Cold-Data-Erkennung | Ja |
| Prefetching | Ja |
| Automatisches Tiering | Ja |
| Wear-Leveling und Garbage Collection | Ja |
| Virtuellen Speicheradressraum verwalten | Ja, intern |
| Speicher als natives CXL.mem anbieten | Nein, benötigt geeignete Hardware |

Ein solcher Controller könnte also durchaus durch Firmware wesentlich intelligenter werden.

## 2\. Warum CXL.mem trotzdem spezielle Hardware benötigt

PCIe und CXL teilen sich die physikalische Übertragungstechnik. Aber CXL.mem ist ein zusätzliches Hardwareprotokoll mit eigener Transaktionsverarbeitung.

Ein gewöhnlicher PCIe-Controller kann nicht automatisch CXL.mem-Kommandos empfangen und beantworten. Dafür benötigt er entsprechende Protokoll- und Link-Layer-Hardware.

Auch der Prozessor muss CXL unterstützen. \[[Compute Express Link Specification -- r3.2, v1.0 -- clean, 10/2/24 PUBLIC](https://computeexpresslink.org/wp-content/uploads/2024/11/CXL-Specification_rev3p2_ver1p0_2024October2_evalcopy.pdf?utm_source=chatgpt.com#page=62); [Understanding the Compute Express Link Standard](https://www.synopsys.com/articles/compute-express-link-standard.html?utm_source=chatgpt.com)\]

**Es gibt allerdings eine interessante Zwischenlösung: PCIe Memory-Mapped I/O (MMIO).**

Über sogenannte BARs kann ein PCIe-Gerät bereits heute einen Speicherbereich in den physischen Adressraum des Prozessors einblenden.

Zwei Wege zum selben Hybrid-Controller

**Normales PCIe**

Memory-Mapped I/O

BAR-Speicherbereich

**CXL.mem**

CPU-Speicherzugriff

Cache-kohärenter System-RAM

**Intelligenter Hybrid-Controller**

DRAM-Cache + NVMe-SSDs + Tiering-Firmware

Das Entscheidende: Ein PCIe-BAR ist zwar direkt adressierbar, wird aber normalerweise als Gerätespeicher und nicht als gewöhnlicher, CPU-cachebarer Arbeitsspeicher behandelt.

Das verursacht Nachteile bei CPU-Caching, Speicherzugriffen und der Integration in den Linux-Memory-Manager. CXL.mem wurde gerade für die speichersemantische Integration entwickelt. \[[Bus-Independent Device Accesses](https://docs.kernel.org/6.2/driver-api/device-io.html?highlight=kernel&utm_source=chatgpt.com); [Compute Express Link Memory Devices](https://dri.freedesktop.org/docs/drm/driver-api/cxl/memory-devices.html?utm_source=chatgpt.com)\]

## 3\. Aber vielleicht brauchen wir CXL für unsere Idee gar nicht zwingend

Das ist für mich der interessantere Gedanke hinter deiner Frage.

Statt den gesamten Speichercontroller als CXL-Gerät zu präsentieren, könnten wir die Speicherverwaltung aufteilen\:

**Hardwarecontroller\:**
Verwaltet DRAM, NAND, Schreibpuffer und die internen Datenbewegungen.

**Linux\:**
Stellt den Anwendungen einen großen virtuellen Adressraum zur Verfügung und kümmert sich darum, welche Seiten im lokalen DRAM verbleiben.

Bei einem Speicherzugriff, dessen Seite nicht im lokalen RAM liegt, könnte Linux die entsprechende Seite über den PCIe-Controller nachladen.

Damit hätten wir kein CXL.mem und auch keine direkten Hardware-Loads auf den Flash-Speicher. Aber aus Anwendungssicht wäre der Speicher weiterhin über gewöhnliche virtuelle Adressen nutzbar.

Die wesentliche Einschränkung: Das ist ein Paging-System, dessen Cache-Fehlschläge Page Faults auslösen. Es hat deshalb andere Performance-Eigenschaften als echtes CXL-DRAM.

## 4\. Daraus ergibt sich für mich eine neue Forschungsfrage

Vielleicht ist unser ursprünglicher Ansatz, *unbedingt CXL.mem einsetzen zu wollen*, bereits eine unnötige Einschränkung.

Wir könnten zwei Architekturen vergleichen\:

- **Hardware-Tiering mit CXL.mem\:** Der Controller präsentiert einen großen Speicherbereich und verwaltet intern DRAM und NAND.
- **Software-Tiering über PCIe/NVMe\:** Linux verwaltet DRAM und ausgelagerte Speicherseiten, während ein Controller die NAND-Zugriffe optimiert.

Gerade die zweite Variante wäre mit günstiger Standardhardware erforschbar, einschließlich deines vorhandenen Proxmox-Systems.

Und wenn sie bei realistischen Workloads annähernd dieselbe Anwendungsleistung erreicht, wäre das ein erhebliches Argument gegen den Bedarf an spezialisierter CXL-Hybrid-Hardware.

**Der entscheidende Punkt ist für mich deshalb nicht mehr nur, wie intelligent der Controller ist, sondern wo die Grenze zwischen Hardware- und Software-Speicherverwaltung optimalerweise liegt.**

Denn du hast recht: Fast die gesamte Logik, über die wir bisher gesprochen haben, lässt sich prinzipiell in Software implementieren. Nur die speichersemantische Hardwareanbindung lässt sich nicht auf jedem bestehenden PCIe-Controller durch Firmware nachrüsten.

## Prompt:
7.12.2026, 21:46:22

Software-Tiering ist genau der richtige Ansatz. Stell dir das Potenzial vor, wenn man jetzt einfach bestehende Hardware durch mehr oder minder Software- Updates hochgradig optimieren kann. Schon klar, dass man natürlich nie an die Potenziale von spezialisierter Hardware herankommt, aber darum geht's gar nicht. Es geht um Kosteneffizienz mit bestehender Hardware

## Response:
7.12.2026, 21:46:28 · gpt-6-thinking

> **22 Websites durchsucht**
>
> 
>
> 14s nachgedacht

Genau. Und ich finde, damit haben wir den eigentlichen Kern unserer Überlegung erreicht: **Nicht neue Speicherhardware entwickeln, sondern die vorhandene Hardware durch intelligentere Speicherverwaltung wirtschaftlich besser ausnutzen.**

Das Potenzial ist besonders in Rechenzentren interessant, weil DRAM teuer ist, viel Energie benötigt und oft für Lastspitzen dimensioniert wird, obwohl ein erheblicher Teil davon nicht ständig aktiv genutzt wird.

## 1\. Was wir eigentlich optimieren wollen

Nicht die maximale Geschwindigkeit, sondern das Verhältnis zwischen **Hardwarekosten und nutzbarer Rechenleistung**\.

Nehmen wir einen Server, der heute 256 GB RAM benötigt.

| Konfiguration | DRAM | SSD | Leistung |
|--------|--------|--------|--------|
| Klassisch | 256 GB | 2 TB | 100 % |
| Optimiert A | 128 GB | 2 TB | 98 % |
| Optimiert B | 64 GB | 2 TB | 94 % |
| Optimiert C | 32 GB | 2 TB | 65 % |

Reines Rechenbeispiel, keine gemessenen Ergebnisse.

Wenn Konfiguration B bei einer konkreten Anwendung tatsächlich 94 % der Leistung erreicht, hätten wir den DRAM-Bedarf um 75 % reduziert. Bei identischen CPU- und SSD-Kosten wäre das eine erhebliche Einsparung.

Interessant ist dabei nicht nur, wie viel RAM man einsparen kann, sondern auch, ob man mit demselben RAM **mehr Anwendungen oder VMs gleichzeitig betreiben** könnte.

## 2\. Linux bringt überraschend viele Bausteine bereits mit

| Technologie | Funktion |
|--------|--------|
| Multi-Gen LRU | Erkennt, welche Speicherseiten eher verdrängt werden können |
| DAMON / DAMOS | Beobachtet Zugriffsmuster und ermöglicht darauf basierende Aktionen |
| zswap | Hält ausgelagerte Speicherseiten komprimiert im DRAM |
| NVMe-Swap | Bietet eine langsamere Auslagerungsebene |
| cgroups v2 | Ermöglicht differenzierte Speicherbudgets pro Anwendung |

Das ist alles bereits in Linux vorhanden. \[[Multi-Gen LRU](https://docs.kernel.org/admin-guide/mm/multigen_lru.html?utm_source=chatgpt.com); [Detailed Usages](https://docs.kernel.org/admin-guide/mm/damon/usage.html?utm_source=chatgpt.com); [zswap](https://docs.kernel.org/admin-guide/mm/zswap.html?utm_source=chatgpt.com); [Control Group v2](https://docs.kernel.org/admin-guide/cgroup-v2.html?utm_source=chatgpt.com)\]

Auch die Forschung beschäftigt sich damit. Eine Arbeit vom September 2026, *PHASE*, untersucht ausdrücklich softwarebasierte Tiering-Algorithmen und deren Verhalten in emulierten Speicherhierarchien. \[[PHASE: A Platform for Hardware and Software Evaluation of Memory Tiering \| Proceedings of the 4th Workshop on Disruptive Memory Systems](https://doi.org/10.1145/3831664.3837789?utm_source=chatgpt.com)\]

## 3\. Wo ich das eigentliche Optimierungspotenzial sehe

Linux macht bereits seit Jahrzehnten eine Form von Memory-Tiering: RAM, Page Cache und Swap. Die interessante Frage ist deshalb nicht, ob wir das grundsätzlich können, sondern **ob wir besser als die aktuellen Linux-Standardverfahren werden können**\.

Ich sehe drei besonders interessante Ansatzpunkte\:

**Proaktives statt reaktives Tiering\:** Nicht warten, bis der RAM unter Druck gerät, sondern selten genutzte Seiten frühzeitig in die SSD-Ebene verschieben. Dabei muss man unnötige SSD-Schreibvorgänge vermeiden.

**Dynamische Speicherbudgets\:** Eine VM bekommt beispielsweise 32 GB zugesichert, verwendet aber über längere Zeit nur 8 GB intensiv. Das System könnte ungenutzte Kapazität anderen VMs zur Verfügung stellen und die Zuteilung bei Bedarf verändern.

**Workload-bewusste Steuerung\:** PostgreSQL, ein Java-Application-Server und eine Desktop-VM haben völlig unterschiedliche Zugriffsmuster. Der Algorithmus könnte seine Strategie entsprechend anpassen.

Gerade der letzte Punkt ist wichtig: Ein generischer Algorithmus muss mit sehr unterschiedlichen Anwendungen zurechtkommen, könnte aber durch optionale anwendungsspezifische Informationen ergänzt werden.

## 4\. Ich würde das als eigenständiges Open-Source-Projekt denken

Und zwar möglichst ohne spezielle Hardwareanforderungen.

**Linux Memory Optimization Agent**

Analyse, Steuerung, adaptive Policies

**Linux-Kernel**

DAMON, MGLRU, cgroups, Swap

**Policy Engine**

Adaptive Steuerung, SLA, Telemetrie

**DRAM**

Aktive Seiten

**NVMe**

Kalte Seiten

Der Agent würde zunächst vorhandene Kernel-Schnittstellen nutzen und deren Parameter dynamisch optimieren. Erst wenn wir dort an Grenzen stoßen, wären eigene Kernel-Erweiterungen notwendig.

Das wäre auch aus Sicherheits- und Wartungssicht wesentlich attraktiver als ein komplett neuer Speichermanager.

## 5\. Ein wichtiger wirtschaftlicher Aspekt

Wir müssten unbedingt unterscheiden zwischen zwei Erfolgskennzahlen\:

- **DRAM-Einsparung\:** Wie viel RAM können wir freigeben, ohne die Leistungsanforderungen zu verletzen?
- **Hardware-Gesamteffizienz\:** Ist die Einsparung auch nach Berücksichtigung von CPU-Overhead, SSD-Verschleiß, zusätzlichen IOPS und Energieverbrauch wirtschaftlich?

Eine Halbierung des RAM-Bedarfs wäre wenig wert, wenn anschließend die CPU 30 % ihrer Leistung mit Speicherverwaltung verbringt oder die p99-Latenzen unakzeptabel werden.

Deshalb würde ich die Optimierung auf ein Ziel ausrichten: **Minimale Hardwarekosten bei definiertem Leistungsniveau**, nicht maximale Auslagerung.

---

Was ich an diesem Ansatz besonders interessant finde: **Er wäre nicht von der Verfügbarkeit von CXL abhängig.** Sollte CXL später kostengünstig werden, könnte es einfach eine weitere Speicherebene darstellen. Bis dahin läuft das System auf vorhandener x86-Hardware mit gewöhnlichen NVMe-SSDs.

Und wir könnten mit deinem Proxmox-System beginnen und das Konzept später auf größere Server übertragen.

Die erste echte Hürde wäre dann allerdings nicht die Implementierung eines eigenen Algorithmus, sondern die Frage, **wie viel Verbesserung gegenüber einem gut konfigurierten aktuellen Linux mit MGLRU, DAMON und zswap überhaupt noch möglich ist.**

Das würde ich zuerst experimentell beantworten. Denn genau dort entscheidet sich, ob wir nur vorhandene Funktionen neu kombinieren oder tatsächlich eine relevante Optimierung entwickeln.

## Prompt:
7.12.2026, 21:52:42

Kann ich das mit einer vm auf proxmox vernünftig erforschen oder muss ich da schon beim proxmox-System ansetzen?

## Response:
7.12.2026, 21:52:57 · gpt-6-thinking

> **Bewertend der Speicherverwaltung**
>
> Ich vergleiche Host- und Gastverwaltung: ZFS-ARC und Rohdatenträger können Messungen verfälschen. Für reproduzierbare Ergebnisse brauche ich feste VM-Speichergrößen, ausreichend Host-RAM, keinen Host-Swap sowie Ballooning oder virtio-mem für flexible Freigabe.
>
> **Bewertete die Speicherverwaltung**
>
> 
>
> **Weiter differenzierend**
>
> Ich trenne die Testphasen: Zuerst bleibt der VM-Speicher stabil, während der Gast Speicherdruck und Swap misst. Danach teste ich Ballooning oder cgroups, ohne den bereits belasteten Host durch zusätzliche Auslagerung zu gefährden.
>
> **Weiter differenziert**
>
> 
>
> **Absicherndes Testdesign**
>
> Ich prüfe die Dokumentation und messe anschließend kontrolliert: feste VM-Größe, definierter Datensatz, beobachtete Swap-Latenz und getrennte Tests für Cache-Verhalten, Speicherdruck sowie spätere dynamische Speicherfreigabe.
>
> **Vergleichendes Benchmarkdesign**
>
> Ich vergleiche feste VM-Größen, kontrollierten Speicherdruck und getrennte Swap-Varianten. Dabei messe ich Latenzen, CPU-Aufwand, SSD-Schreibvolumen und tatsächlich freigegebenen Host-Speicher, statt bloß höhere Swap-Nutzung als Einsparung zu interpretieren.
>
> **3 Websites durchsucht**
>
> 
>
> 1m nachgedacht

**Ja, du kannst unsere Forschungsfrage sehr gut in einer VM auf deinem bestehenden Proxmox-Server untersuchen.** Ich würde sogar ausdrücklich damit beginnen und nicht direkt am Proxmox-Host experimentieren.

Allerdings gibt es eine wichtige Unterscheidung\:

- **Speicheroptimierung innerhalb eines Linux-Systems\:** Dafür reicht eine VM völlig aus. Wir können dort RAM-Limits, NVMe-Swap, Caching, DAMON, MGLRU und eigene Tiering-Algorithmen untersuchen.
- **Speicheroptimierung des gesamten Virtualisierungsservers\:** Dafür müssen wir später auch auf der Proxmox-Ebene ansetzen, weil wir dann RAM dynamisch zwischen mehreren VMs verteilen wollen.

Das sind zwei unterschiedliche Forschungsphasen. Die erste liefert uns bereits verwertbare Ergebnisse, ohne deine produktiven VMs und Container zu gefährden.

## 1\. Wo laufen die verschiedenen Optimierungen?

Proxmox-Host

**Forschungs-VM**

Ubuntu / Debian

---

Benchmark-Anwendung

Memory-Tiering-Agent

Linux Memory Manager

(DRAM) (Swap)

**Produktive VMs**

Nextcloud, Loxberry usw.

---

Unveränderte Speicherverwaltung

Keine Experimente

**Physischer DDR4-RAM + SSD**

Gemeinsame Hardware, vom Hypervisor verwaltet

Innerhalb der Forschungs-VM läuft ein echter Linux-Kernel mit eigener Speicherverwaltung. Dort funktionieren Mechanismen wie MGLRU, DAMON, zswap und NVMe-basiertes Paging grundsätzlich genauso wie auf einem physischen Linux-System. \[[Multi-Gen LRU](https://docs.kernel.org/admin-guide/mm/multigen_lru.html?utm_source=chatgpt.com); [Design](https://docs.kernel.org/mm/damon/design.html?utm_source=chatgpt.com); [zswap](https://docs.kernel.org/admin-guide/mm/zswap.html?utm_source=chatgpt.com)\]

Der Hypervisor verursacht zusätzlichen Overhead, aber für vergleichende Tests können wir das kontrollieren.

## 2\. Die wesentliche Einschränkung einer VM

Nehmen wir an, unsere Test-VM hat 8 GB RAM zugewiesen und nutzt dank intelligentem Tiering nur 4 GB für ihre aktive Anwendung.

Das heißt **nicht automatisch, dass Proxmox die restlichen 4 GB einer anderen VM zur Verfügung stellen kann**\.

Wir müssen zwei Ebenen unterscheiden\:

|  | Innerhalb der VM | Proxmox-Host |
|--------|--------|--------|
| RAM-Bedarf reduzieren | Ja | Nicht automatisch |
| Seiten auf SSD auslagern | Ja | Sieht primär virtuelle I/O |
| RAM anderen VMs überlassen | Nicht allein | Benötigt Host-/Guest-Koordination |
| Dynamische RAM-Verteilung | Über Guest-Mechanismen | Ballooning bzw. andere Hypervisor-Mechanismen |

Proxmox unterstützt bereits Memory Ballooning, mit dem Arbeitsspeicher dynamisch zwischen Host und VMs zurückgegeben bzw. zugeteilt werden kann. \[[PROXMOXPROXMOX VE ADMINISTRATION GUIDERELEASE 6.4May 28, 2021](https://pve.proxmox.com/pve-docs-6/pve-admin-guide.pdf?utm_source=chatgpt.com#page=195)\]

Damit ergeben sich zwei Forschungsschritte\:

**Schritt A\:** Wir beweisen in einer VM, dass eine Anwendung mit weniger RAM annähernd gleich schnell läuft.

**Schritt B\:** Wir kombinieren unsere Erkenntnisse mit Ballooning bzw. einer intelligenten Speicherzuteilung, damit die frei werdende Kapazität auf dem Host tatsächlich anderweitig nutzbar wird.

Erst in Schritt B testen wir die vollständige Wirtschaftlichkeitsidee für Virtualisierungsserver.

## 3\. So würde ich den Versuch auf deinem Proxmox aufbauen

Mit deinen derzeit 32 GB RAM würde ich klein beginnen und zunächst prüfen, wie viel Speicher deine anderen Dienste tatsächlich beanspruchen.

| Komponente | Konfiguration |
|--------|--------|
| Test-VM | Ubuntu Server oder Debian, aktueller Linux-Kernel |
| vCPU | 4 |
| RAM | 8 GB, für Benchmarks fest zugewiesen |
| Swap | 32 GB auf einer NVMe-gestützten virtuellen Disk |
| Testdaten | 12-16 GB |
| Speichersteuerung | MGLRU, DAMON, zswap, cgroups v2 |
| Messung | Durchsatz, p99-Latenz, Page Faults, Swap-I/O, CPU-Last |

**Wichtig\:** Für die ersten Benchmarks würde ich Memory Ballooning deaktivieren und darauf achten, dass der Proxmox-Host selbst nicht unter Speicherdruck gerät.

Sonst vermischen wir die Auswirkungen unseres Algorithmus mit der Speicherverwaltung des Hypervisors.

Auch den ZFS-ARC müssen wir berücksichtigen: Wenn Proxmox ausgelagerte Speicherseiten aus seinem eigenen RAM-Cache beantwortet, messen wir nicht mehr die tatsächliche SSD-Latenz.

### Die Experimente

1. **Referenz\:** Den Workload mit ausreichend RAM ausführen, möglichst ohne Swap-I/O.
2. **Linux-Standard\:** RAM begrenzen, MGLRU und normales NVMe-Swapping verwenden.
3. **Bestehende Optimierungen\:** zswap und DAMON-basierte Strategien getrennt und kombiniert untersuchen.
4. **Eigener Algorithmus\:** Die Messdaten zur dynamischen Anpassung von Reclaim, Swap- und Speicherbudgets verwenden.

DAMON kann Zugriffshäufigkeiten beobachten; cgroups v2 unterstützt unter anderem Speicherlimits und proaktives Reclaim. Damit haben wir bereits die Grundlage für einen ersten Policy-Agenten. \[[Design](https://docs.kernel.org/mm/damon/design.html?utm_source=chatgpt.com); [Control Group v2](https://docs.kernel.org/admin-guide/cgroup-v2.html?utm_source=chatgpt.com)\]

## 4\. Wann müssen wir tatsächlich auf den Proxmox-Host?

Sobald wir nicht mehr nur eine einzelne Anwendung optimieren, sondern **RAM zwischen mehreren VMs dynamisch verteilen** möchten.

Dann würde ich zwei Test-VMs starten, deren Arbeitsspeicherbedarf sich zeitlich abwechselt.

Beispielsweise benötigt VM A zunächst viel RAM und VM B wenig. Später kehrt sich das Verhältnis um.

Unser Agent müsste dann erkennen, wann RAM abgegeben werden kann, und über Proxmox bzw. Ballooning die Speicherzuteilung anpassen - ohne dass die Anwendungen dadurch unzulässig langsam werden.

Das wäre der Nachweis, dass wir nicht nur innerhalb einer VM Speicher effizienter nutzen, sondern tatsächlich die **Gesamtauslastung eines Servers verbessern**\.

Dafür brauchen wir Zugriff auf den Hypervisor. Aber auch dieser Teil lässt sich zunächst mit bestehenden Proxmox-Schnittstellen umsetzen, ohne den Proxmox-Kernel zu verändern.

## Meine Empfehlung

Ich würde die Entwicklung vollständig innerhalb einer VM beginnen. Dort kannst du auch experimentelle Kernel-Versionen, eigene Module und aggressive Memory-Policies testen, ohne dein produktives Proxmox-System zu verändern.

Erst wenn wir in der VM einen messbaren Vorteil gegenüber einem gut konfigurierten Standard-Linux nachweisen, würde ich die Optimierung auf den Hypervisor ausweiten.

**Eine Sache würde ich von Anfang an sauber trennen\:** Den Nachweis, dass eine Anwendung mit weniger RAM auskommt, und den Nachweis, dass dieser RAM anderen Anwendungen wirklich zur Verfügung steht.

Genau diese zweite Eigenschaft macht aus einem interessanten Linux-Memory-Tuning-Projekt eine potenziell wirtschaftlich relevante Lösung für Rechenzentren.

## Prompt:
8.12.2026, 07:36:29

Ich bilde mir ein, es gibt da jetzt schon einen umgekehrten Weg, nämlich Programme, die darauf optimiert sind, Dinge in den Ram reinzuschieben, damit sie besonders schnell und effizient laufen. Könnte man die nicht als Basis hernehmen und auch ein Stück weit auch wieder für den umgekehrten Weg adaptieren, nämlich aus dem ram wieder auf den puffer auszulagern.

## Response:
8.12.2026, 07:36:36 · gpt-6-thinking

Ja, solche Programme gibt es – etwa für Cache-Warming und RAM-Caching. Ich schaue mir an, welche davon sich tatsächlich als Grundlage eignen. Der entscheidende Unterschied ist, ob sie Dateien im RAM zwischenspeichern oder den Arbeitsspeicher laufender Prozesse verwalten.

> **38 Websites durchsucht**
>
> 
>
> 21s nachgedacht

**Ja, und ich glaube, du denkst da in die richtige Richtung: Wir könnten bestehende RAM-Caching- und Preloading-Verfahren als Ausgangspunkt nehmen und die Datenbewegung in beide Richtungen optimieren.**

Es gibt sogar bereits eine Entwicklung, die unserer Idee erstaunlich nahekommt: **Metas Transparent Memory Offloading (TMO)**\. Damit reduziert Meta den physischen Speicherbedarf seiner Server, indem selten benötigte Daten proaktiv in komprimierten Speicher oder auf SSDs ausgelagert werden.

Das ist ein wichtiger Unterschied zu gewöhnlichem Swapping: Das System wartet nicht einfach darauf, dass der RAM voll wird, sondern versucht laufend, das wirtschaftlich optimale Verhältnis zwischen RAM-Belegung und Anwendungsleistung zu finden. \[[Transparent memory offloading: more memory at a fraction of the cost and power](https://engineering.fb.com/2022/06/20/data-infrastructure/transparent-memory-offloading-more-memory-at-a-fraction-of-the-cost-and-power/?utm_source=chatgpt.com); [TMO: transparent memory offloading in datacenters \| Proceedings of the 27th ACM International Conference on Architectural Support for Programming Languages and Operating Systems](https://doi.org/10.1145/3503222.3507731?utm_source=chatgpt.com)\]

## 1\. Die Programme, an die du denkst

Es gibt zwei Gruppen, die für unsere Überlegungen interessant sind\:

| Ansatz | Beispiele | Aufgabe |
|--------|--------|--------|
| Cache-Warming | `preload`, `vmtouch` | Dateien frühzeitig in den RAM laden |
| Intelligentes Memory-Management | DAMON, MGLRU, Meta TMO | Speicherzugriffe beobachten und kalte Seiten verdrängen |

Der Unterschied ist entscheidend: `preload` und `vmtouch` arbeiten primär mit dem **Dateicache**\. Unser Ziel betrifft zusätzlich den **Arbeitsspeicher laufender Prozesse**, also beispielsweise den Heap einer Datenbank oder eines Java-Servers.

Diese sogenannten anonymen Speicherseiten können wir nicht einfach aus dem RAM löschen. Wir müssen ihren Inhalt erhalten, etwa über zswap oder SSD-Swap.

Dateiseiten, deren Inhalt unverändert auf dem Datenträger liegt, lassen sich dagegen ohne zusätzlichen Schreibvorgang aus dem RAM verdrängen. \[[Preload](https://wiki.archlinux.org/title/Preload?utm_source=chatgpt.com); [madvise(2)](https://man.archlinux.org/man/madvise.2.en?utm_source=chatgpt.com)\]

## 2\. Besonders interessant: `vmtouch` kann bereits beide Richtungen

Das Tool [vmtouch](https://github.com/hoytech/vmtouch?utm_source=chatgpt.com) bietet genau das von dir beschriebene Prinzip.

```bash
# Datei in den RAM-Cache laden
vmtouch -t datenbank.db

# Datei aus dem RAM-Cache verdrängen
vmtouch -e datenbank.db
```

Es kann sogar feststellen, welche Teile einer Datei bereits im RAM liegen. Die Verdrängung ist dabei eine Anforderung an den Kernel, keine absolute Garantie. \[[vmtouch/vmtouch.pod at master · hoytech/vmtouch](https://github.com/hoytech/vmtouch/blob/master/vmtouch.pod?utm_source=chatgpt.com)\]

Damit ließe sich bereits eine einfache automatische Steuerung aufbauen, die häufig genutzte Dateibereiche vorlädt und selten genutzte verdrängt.

Für den Arbeitsspeicher laufender Prozesse wäre aber **DAMON/DAMOS** die geeignetere Grundlage. DAMOS kennt bereits Aktionen wie `lru_prio`, `lru_deprio`, `pageout` sowie Speichermigration. \[[Design](https://cdn.kernel.org/doc/html/latest/mm/damon/design.html?utm_source=chatgpt.com)\]

## 3\. Meta hat das wirtschaftliche Potenzial bereits nachgewiesen

Meta Transparent Memory Offloading · veröffentlichte Ergebnisse 2022

# 20-32 %

**weniger physischer Speicherbedarf**

Meta berichtete diese Einsparungen über Millionen Server hinweg. Das System war bereits seit 2021 produktiv im Einsatz. \[[Transparent memory offloading: more memory at a fraction of the cost and power](https://engineering.fb.com/2022/06/20/data-infrastructure/transparent-memory-offloading-more-memory-at-a-fraction-of-the-cost-and-power/?utm_source=chatgpt.com)\]

Das ist bemerkenswert, weil das System keine Kenntnis der jeweiligen Anwendung benötigt.

Der besondere Ansatz ist **Pressure Stall Information (PSI)**\. Statt nur die RAM-Auslastung zu messen, überwacht Meta, wie viel Rechenzeit durch Speicher- und I/O-Engpässe verloren geht.

Anschließend passt ein Controller die Auslagerung dynamisch an.

Damit wird nicht einfach möglichst viel RAM freigemacht. Es wird nur so viel ausgelagert, wie sich ohne übermäßige Leistungsverschlechterung verantworten lässt.

Die Forschungsarbeit dazu: [TMO: Transparent Memory Offloading in Datacenters](https://doi.org/10.1145/3503222.3507731?utm_source=chatgpt.com)\.

## 4\. Was ich daraus für unser Projekt ableiten würde

Ich würde **nicht mit der Entwicklung eines neuen Memory-Managers beginnen**\. Wir könnten bereits vorhandene Verfahren kombinieren\:

**Adaptive Memory Policy Engine**

Entscheidet anhand von Leistung und Speicherbedarf

**RAM befüllen**

Prefetching, Cache-Warming, Hot-Page-Priorisierung

**RAM entlasten**

Cold-Page-Reclaim, Komprimierung, NVMe-Swap

**Feedback: PSI, Page Faults, p99-Latenz**

Kontinuierliche Anpassung statt fixer Schwellwerte

Wir hätten damit eine übergeordnete Steuerung, die vorhandene Kernel-Funktionen nutzt, statt sie neu zu implementieren.

## 5\. Wo könnte unser eigener Forschungsbeitrag liegen?

Meta hat bereits bewiesen, dass transparente Speicherauslagerung wirtschaftlich sinnvoll sein kann. DAMON entwickelt sich inzwischen ebenfalls in Richtung selbstoptimierender Speicherplatzierung. Beim Linux Storage, Filesystem, Memory Management and BPF Summit 2026 wurde unter anderem über TPP-DAMON diskutiert, das solche Schwellenwerte automatisch anpassen soll. \[[A 2026 DAMON update \[LWN.net\]](https://lwn.net/Articles/1071256/?utm_source=chatgpt.com)\]

Deshalb wäre unser eigentlicher Mehrwert wohl nicht die bidirektionale Speicherverwaltung an sich.

Ich sehe ihn vielmehr in der **adaptiven Kombination aus Vorladen, Verdrängen und Leistungskontrolle für typische, unveränderte Linux-Server**\.

Beispielsweise könnte ein Agent erkennen, dass ein Java-Server gerade eine speicherintensive Aufgabe abgeschlossen hat, seinen Speicher schrittweise freigeben und später bei wiederkehrender Last die benötigten Dateibereiche frühzeitig vorladen.

Ob das gegenüber aktuellen Linux-Mechanismen tatsächlich besser funktioniert, müssten wir messen.

**Mein Vorschlag\:** Wir sollten uns als Erstes Metas TMO und das Linux-Projekt [DAMO](https://github.com/damonitor/damo?utm_source=chatgpt.com) genauer ansehen. Damit hätten wir zwei sehr gute Ausgangspunkte, statt bei null zu beginnen.

Und vielleicht stellt sich dabei sogar heraus, dass unser erster sinnvoller Prototyp nur aus einigen Hundert Zeilen Python oder Rust bestehen muss, die bestehende Kernel-Schnittstellen intelligent ansteuern. Das wäre exakt dein angestrebter Ansatz: viel zusätzliche Effizienz, praktisch ohne neue Hardware.

## Prompt:
8.12.2026, 07:46:03

"Ich würde nicht mit der Entwicklung eines neuen Memory-Managers beginnen. Wir könnten bereits vorhandene Verfahren kombinieren" + "..., die bestehende Kernel-Schnittstellen intelligent ansteuern."
Das wäre genau mein bevorzugter ansatz. Bestehendes intelligent kombinieren/nutzen. 
Mach eine deepresearch zu dem Thema und sammle mal, was es dazu so gibt. 
Interessant sind Forschungsarbeiten und opensource Projekte. Kommerzielle Lösungen nur als Nachweis, dass ein ansatz ev so viel Potential, dass er von Firmen schon aufgegriffen wird.

## Response:
8.12.2026, 07:46:11 · gpt-6-thinking

Ich strukturiere die Recherche in drei Bereiche: vorhandene Linux-Kernelmechanismen, Open-Source-Steuerungen darauf und Forschungsarbeiten zu adaptivem RAM-/SSD-Tiering. Besonders prüfe ich, was sich ohne Kernel-Patches in einer Proxmox-VM kombinieren lässt, welche Ansätze bereits messbar RAM einsparen und wo echte Forschungslücken bleiben.

> **Planung der Recherche**
>
> Ich erstelle eine gründliche, aktuelle Übersicht zu Linux-Speicher-Tiering, Caching, Swap, Kompression und CXL. Dabei prüfe ich Quellen, ordne Projekte nach Reifegrad und bewerte praktische Einsatzmöglichkeiten für virtualisierte Systeme.
>
> **Planung der Recherche abgeschlossen**
>
> 
>
> **29 Websites durchsucht**
>
> 
>
> 40s nachgedacht

## Prompt:
8.12.2026, 07:46:45

Erstelle in meinem github ein repo, in welchem du alles sammeln kannst

## Response:
8.12.2026, 07:46:47 · gpt-6-thinking

Ich lege dafür ein separates GitHub-Repository an und strukturiere es als langfristig nutzbare Forschungsbasis: Literatur, Open-Source-Projekte, Linux-Mechanismen, Architekturideen und einen Versuchsplan für Proxmox. Ich beginne mit den bereits identifizierten Ansätzen und dokumentiere Quellen sowie offene Fragen direkt im Repository.

Die GitHub-Verbindung erlaubt mir Dateien und Commits in bestehenden Repositories, aber leider nicht das Anlegen eines neuen Repositories. Ich bereite deshalb die komplette Startstruktur mit den recherchierten Quellen vor. Sobald das leere Repository existiert, kann ich die Dateien direkt über die Verbindung einpflegen.

> **Erstellte umfassende Research- und Memory-Tiering-Dokumentation**
>
> 
>
> **16 Websites durchsucht**
>
> 
>
> **Prüfen von GitHub- und Git-Umgebung**
>
>
> **Prüfte GitHub- und Git-Umgebung**
>
> 
>
> **28 Websites durchsucht**
>
> 
>
> **Erstellen eines Linux-Memory-Tiering-Forschungsrepos**
>
>
> **Bereitstellen des Repositories**
>
> Ich habe die recherchierten Dateien als ZIP-Paket vorbereitet. Da ich kein neues GitHub-Repository direkt anlegen kann, erstelle ich nun einen direkten Link für ein privates Repository; anschließend kann ich beim Befüllen weiterhelfen.
>
> **Repository bereitgestellt**
>
> 
>
> **Erstellte ein Linux-Memory-Tiering-Forschungsrepository**
>
> 
>
> 2m 21s nachgedacht

# Deep Research: Intelligentes Linux Memory-Tiering mit vorhandener Hardware

Recherche-Stand: 8. Dezember 2026 · Schwerpunkt: Open Source, wissenschaftliche Arbeiten, Softwareoptimierung und kostengünstige Umsetzbarkeit

## 1\. Executive Summary

**Das Konzept, das wir gemeinsam entwickelt haben, ist nicht nur technisch realisierbar - wesentliche Teile werden bereits produktiv eingesetzt.** Die Forschung ist sogar deutlich weiter, als unsere bisherigen Gespräche vermuten ließen.

Die wichtigste Erkenntnis: Wir müssen weder einen eigenen Memory-Manager schreiben noch spezielle CXL-Hardware voraussetzen. Linux bietet inzwischen ausreichend Schnittstellen, um eine adaptive Speicherverwaltung weitgehend im Userspace zu realisieren.

**Das wirtschaftliche Potenzial ist nachgewiesen.**

Meta hat mit Transparent Memory Offloading (TMO) bereits 2022 Speicherersparnisse von 20-32 % in seiner Rechenzentrumsinfrastruktur veröffentlicht. Der Ansatz arbeitet mit Linux-Kernelmechanismen, PSI und einem Userspace-Controller. \[[Transparent memory offloading: more memory at a fraction of the cost and power](https://engineering.fb.com/2022/06/20/data-infrastructure/transparent-memory-offloading-more-memory-at-a-fraction-of-the-cost-and-power/?utm_source=chatgpt.com); [TMO: transparent memory offloading in datacenters \| Proceedings of the 27th ACM International Conference on Architectural Support for Programming Languages and Operating Systems](https://doi.org/10.1145/3503222.3507731?utm_source=chatgpt.com)\]

---

**Ein wesentlicher Teil ist bereits Open Source.**

Metas [Senpai](https://github.com/facebookincubator/senpai?utm_source=chatgpt.com) übernimmt adaptive Speicherrückgewinnung. Das aktiv entwickelte [DAMO](https://github.com/damonitor/damo?utm_source=chatgpt.com) ermöglicht die Beobachtung und gezielte Verdrängung von Speicherseiten. \[[senpai/README.md at main · facebookincubator/senpai](https://github.com/facebookincubator/senpai/blob/main/README.md?utm_source=chatgpt.com); [GitHub](https://github.com/damonitor/damo?utm_source=chatgpt.com)\]

---

**Die Forschung arbeitet bereits an intelligenten Entscheidungen statt bloßem Caching.**

Aktuelle Verfahren berücksichtigen nicht nur Zugriffshäufigkeiten, sondern auch CPU-Stall-Zeiten, Migrationskosten und Konkurrenz zwischen Anwendungen. Genau das könnte die Grundlage einer wirtschaftlich optimierten Speichersteuerung sein. \[[Tierce: Observability-Driven Tiered Memory Management for Colocated Workloads \| Proceedings of the ACM SIGOPS 32nd Symposium on Operating Systems Principles](https://doi.org/10.1145/3830418.3843905?utm_source=chatgpt.com); [GitHub - MoatLab/PACT: PACT: A Criticality-First Design for Tiered Memory (ASPLOS '26)](https://github.com/MoatLab/PACT?utm_source=chatgpt.com)\]

Meine zentrale Schlussfolgerung ist deshalb\:

**Der aussichtsreichste Ansatz ist ein schlanker, workloadübergreifender Policy-Controller, der vorhandene Linux-Technologien kombiniert und anhand messbarer Leistungsziele steuert.**

Die eigentliche Forschungsarbeit läge in der Entscheidungslogik, nicht in der Implementierung von Paging, Cache-Verwaltung oder neuen Kernel-Treibern.

---

Ich habe die Forschungsbasis vorbereitet. **Das neue Repository selbst konnte ich noch nicht anlegen\:** Deine verbundene GitHub-Integration erlaubt mir, Dateien zu erstellen und zu committen, aber keine neuen Repositories anzulegen.

## Vorgesehenes GitHub-Repository

**linux-memory-tiering-research**

GitHub: mmayr-kienbacher · Vorgeschlagen: Private

Forschung und Entwicklung zur kosteneffizienten Linux-Speicherverwaltung mit DRAM, Kompression und NVMe - ohne spezielle Hardware.

[Repository auf GitHub anlegen](https://github.com/new?name=linux-memory-tiering-research)

## Was ich bereits vorbereitet habe

**12 Dateien mit folgender Struktur**

linux-memory-tiering-research/
├── README.md
├── BACKLOG.md
├── research/
│   ├── overview.md
│   ├── papers.md
│   ├── projects.md
│   └── kernel-primitives.md
├── architecture/
│   └── policy-controller.md
├── experiments/
│   ├── proxmox-vm-plan.md
│   └── metrics.md
├── sources/
│   └── links.csv
└── scripts/
    └── guest-inventory.sh

Enthalten sind die ersten recherchierten Forschungsarbeiten, Open-Source-Projekte wie DAMO und Senpai, ein Architekturentwurf für unseren adaptiven Policy-Controller sowie ein konkreter Versuchsplan für Proxmox.

**Initiales Forschungsrepository**

ZIP · 12 Dateien · 17 recherchierte Quellen

[Vorbereitete Repository-Dateien herunterladen](sandbox:/mnt/data/linux-memory-tiering-research-initial.zip)

**Nächster Schritt\:** Lege das Repository über den Link als *Private* und am besten ohne automatisch erzeugte README an. Danach kann ich es direkt über deine GitHub-Verbindung befüllen und die weitere Forschung dort strukturiert dokumentieren.

Die Forschungsbasis ist damit nicht mehr nur eine Chat-Unterhaltung, sondern als versionierbares Projekt vorbereitet.

## Prompt:
8.12.2026, 08:36:51

https://github.com/moamarch/linux_memory_tearing

## Response:
8.12.2026, 08:36:54 · gpt-6-thinking

Ich prüfe das Repository und übernehme die vorbereitete Forschungsstruktur. Dabei verwende ich deinen tatsächlichen Repository-Namen `linux_memory_tearing` und kontrolliere anschließend, ob alle Dateien auf GitHub angekommen sind.

> **Repository geprüft, Dateien eingepflegt und GitHub-Konten aufgelistet**
>
> 
>
> **Prüfen vorhandener Repository-Artefakte**
>
>
> **Prüfte Repository-Artefakte sowie ZIP-Inhalte und README**
>
> 
>
> 22s nachgedacht

Ich habe dein Repository gefunden\:

**[moamarch/linux\_memory\_tearing](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)**

Branch: `main` · Öffentlich · Noch leer

**Es fehlt nur noch die Schreibberechtigung.** Deine GitHub-Verbindung ist momentan für die Organisation `Oswald-Kienbacher-GmbH` eingerichtet, nicht für das GitHub-Konto `moamarch`\.

Öffne bitte [GitHub-Zugriff konfigurieren](https://github.com/apps/chatgpt-codex-connector/installations/select_target?utm_source=chatgpt.com) und erlaube der ChatGPT-GitHub-App Zugriff auf `moamarch/linux_memory_tearing`\.

Die Forschungsbasis mit 12 Dateien habe ich bereits vorbereitet\:

[Vorbereitetes Repository als ZIP](sandbox:/mnt/data/linux-memory-tiering-research-initial.zip)

Sobald die Berechtigung eingerichtet ist, kann ich die Dokumentation, Forschungsarbeiten, Open-Source-Projekte und den Proxmox-Versuchsplan direkt in dein Repository committen.

**Noch ein Hinweis\:** Das Repository ist aktuell öffentlich. Für eine reine Forschungssammlung ist das durchaus sinnvoll; spätere persönliche Proxmox-Konfigurationen oder interne Messdaten sollten aber nicht ungeschützt dort landen.

## Prompt:
8.12.2026, 08:45:46

jetzt ist es verbunden. versuch es nochmal

## Response:
8.12.2026, 08:45:51 · gpt-6-thinking

Ich prüfe die neue Schreibberechtigung und übertrage dann die vorbereitete Forschungsstruktur in `moamarch/linux_memory_tearing`\. Anschließend kontrolliere ich die Dateien direkt auf GitHub.

> **Überprüfte GitHub-Repositories, Konten, Authentifizierung und Installationen**
>
> 
>
> **Prüfen von Dateien und ZIP-Archiv**
>
>
> **Prüfte Dateien und ZIP-Archiv**
>
> 
>
> **Prüfte die GitHub-Berechtigungen**
>
> 
>
> **GitHub-Repository-Metadaten abgerufen**
>
> 
>
> **Prüfen des ZIP-Inhalts und README**
>
>
> **Prüfte ZIP-Inhalt und README**
>
> 
>
> 29s nachgedacht

Ich habe es erneut versucht. Leider gibt es noch ein Problem mit der GitHub-Verbindung.

**Die Integration erkennt inzwischen zwei GitHub-Verbindungen, kann aber keine davon für den Zugriff auf dein Repository verwenden.** Die GitHub-Schnittstelle meldet einen Fehler bei der Kontoauswahl, noch bevor ich Dateien schreiben kann.

Das liegt nicht an den Repository-Dateien.

### Bitte prüfe Folgendes

1. Öffne **ChatGPT → Einstellungen → Plugins → GitHub**\.
2. Prüfe, ob das Konto `moamarch` als Verbindung angezeigt wird.
3. Stelle sicher, dass die GitHub-App für `moamarch/linux_memory_tearing` autorisiert ist.
4. Falls beide Verbindungen angezeigt werden, wähle für dieses Repository ausdrücklich `moamarch`\.

Die vorbereiteten **12 Dateien mit Forschungsarbeiten, Open-Source-Projekten, Architektur und Proxmox-Versuchsplan** sind weiterhin vorhanden\:

[Repository-Dateien als ZIP](sandbox:/mnt/data/linux-memory-tiering-research-initial.zip)

**Aktueller Status\:** Das Repository ist noch nicht befüllt. Sobald die Verbindung korrekt zugeordnet ist, kann ich die Dateien direkt committen.

## Prompt:
8.12.2026, 09:06:31

versuch es nochmal

## Response:
8.12.2026, 09:06:37 · gpt-6-thinking

> **Repositorymetadaten abgerufen und Repositoryzugriff überprüft**
>
> 
>
> **Prüfte GitHub-Berechtigungen und Fallbacks**
>
> 
>
> **Prüfen des bereitgestellten ZIP-Archivs**
>
>
> **Prüfte das bereitgestellte ZIP-Archiv**
>
> 
>
> 15s nachgedacht

Leider noch nicht erfolgreich. Ich habe die Verbindung erneut getestet.

**Aktueller Status\:**

- GitHub erkennt zwei verbundene Konten.
- Die Berechtigungseinstellung lautet „Allow all actions“.
- Der Zugriff auf `moamarch/linux_memory_tearing` scheitert weiterhin an der Kontoauswahl.
- Es wurden noch keine Dateien hochgeladen.

Der Fehler lautet: `link_id must identify an eligible linked account`\.

**Mein Vorschlag\:** Trenne unter **ChatGPT → Einstellungen → Plugins → GitHub** vorübergehend die ältere Verbindung zur Organisation `Oswald-Kienbacher-GmbH`, sodass nur noch dein Konto `moamarch` verbunden ist.

Danach sollten wir den Zugriff erneut testen. Die vorbereiteten [12 Repository-Dateien](sandbox:/mnt/data/linux-memory-tiering-research-initial.zip) sind weiterhin vorhanden.

Das Problem liegt derzeit an der GitHub-Kontozuordnung, nicht am Repository selbst.

## Prompt:
8.12.2026, 09:08:29

kann es sein, dass das einfach ein fehler der plugins ins ist? mein gh-konto ist dort mit der Mailadresse moamarch@gmail.com verbunden und das repo läuft unter dem nic "moamarch".

## Response:
8.12.2026, 09:08:39 · gpt-6-thinking

**Ja, das halte ich inzwischen sogar für die wahrscheinlichste Erklärung.** Und zwar für einen Fehler bei der Kontozuordnung innerhalb der GitHub-Integration von ChatGPT.

Deine E-Mail-Adresse `moamarch@gmail.com` und dein GitHub-Benutzername `moamarch` sind dabei völlig unproblematisch.

GitHub unterscheidet zwischen\:

- **E-Mail-Adresse\:** Für Anmeldung und Benachrichtigungen.
- **Benutzername\:** `moamarch`, unter dem dein Repository liegt.
- **GitHub-ID\:** Die eindeutige Kennung deines Kontos.

Die Integration arbeitet mit der GitHub-Kontoidentität und der OAuth- bzw. App-Autorisierung, nicht mit einer Übereinstimmung zwischen E-Mail und Benutzername.

## Was ich tatsächlich feststellen konnte

Bei meinen letzten Tests ergab sich\:

| Prüfung | Ergebnis |
|--------|--------|
| Repository `moamarch/linux_memory_tearing` | Existiert |
| GitHub-Verbindungen in ChatGPT | Zwei vorhanden |
| Plugin-Berechtigung | Allow all actions |
| GitHub-Zugriff über Connector | Fehler bei Kontozuordnung |

Die konkrete Fehlermeldung lautet\:

`link_id must identify an eligible linked account`

**Bemerkenswert ist, dass dieser Fehler bereits bei der Abfrage des angemeldeten GitHub-Kontos auftritt.** Es scheitert also nicht erst beim Versuch, in dein Repository zu schreiben.

Das spricht für ein Problem der ChatGPT-Integration oder ihrer Verbindungsverwaltung, nicht für eine falsche Repository-Adresse.

## Was ich jetzt machen würde

1. Öffne [GitHub – Installed GitHub Apps](https://github.com/settings/installations?utm_source=chatgpt.com) und kontrolliere, ob die ChatGPT-/Codex-App unter deinem persönlichen Konto `moamarch` installiert ist und Zugriff auf das Repository hat.
2. Falls das stimmt, würde ich **nicht weiter an den GitHub-Berechtigungen herumändern**\.
3. Probiere einen neuen Chat mit der verbundenen GitHub-App. Möglicherweise hängt die fehlerhafte Zuordnung an der aktuellen Sitzung.

Falls derselbe Fehler weiterhin auftritt, würde ich ihn als Connector-Problem melden.

Meine frühere Empfehlung, die Organisationsverbindung zu trennen, war daher etwas voreilig. Zwei GitHub-Verbindungen sollten grundsätzlich kein Problem darstellen.

**Aus meiner Sicht hast du bisher nichts offensichtlich falsch konfiguriert.** Wir können aktuell nur nicht sicher unterscheiden, ob die App-Installation für dein persönliches Konto nicht korrekt zugeordnet wurde oder ob tatsächlich ein Fehler in der ChatGPT-Kontoverwaltung vorliegt.

## Prompt:
8.12.2026, 09:12:32

ChatGPT-/Codex-App ist installiert. melde den fehler upstram beim conntector-repo

## Response:
8.12.2026, 09:12:38 · gpt-6-thinking

Ich prüfe, ob es ein öffentliches Upstream-Repository für den GitHub-Connector mit Issue-Tracker gibt und ob ich dort den Fehler melden kann. Ich dokumentiere dabei die konkrete Fehlermeldung und die bisherigen Tests, aber keine privaten Verbindungskennungen.

Ich habe einen passenden öffentlichen Issue-Tracker gefunden: `openai/codex`\. Dort sind bereits mehrere GitHub-Connector-Probleme dokumentiert. Unser Fehler ist allerdings spezifischer: Schon einfache Kontoabfragen scheitern mit `link_id must identify an eligible linked account`\. Ich versuche die Meldung direkt dort einzureichen.

Beim Einreichen habe ich den Fehler jetzt genauer eingrenzen können: Mit ausdrücklich ausgewähltem GitHub-Konto funktionieren die Zugriffe. Das spricht für ein Problem der automatischen Kontoauswahl, nicht für fehlende Berechtigungen. Ich ergänze diese Erkenntnis im Issue und kann damit auch dein Forschungsrepository endlich befüllen.

> **6 Websites durchsucht**
>
> 
>
> **Prüfte GitHub-Issues und Repositoryberechtigungen**
>
> 
>
> **9 Websites durchsucht**
>
> 
>
> **Korrigierte den GitHub-Issue-Befund**
>
> 
>
> **Used container tool**
>
> 
>
> **Aktualisierte die GitHub-Account-Routing-Analyse**
>
> 
>
> **README aus vorbereitetem Archiv anzeigen**
>
>
> **README aus vorbereitetem Archiv angezeigt**
>
> 
>
> **Erstellte Linux-Speicherforschungsdokumentation, Experimente, Skripte und überprüfte zwölf GitHub-Dateien**
>
> 
>
> 4m 41s nachgedacht

**Der Bugreport wurde erfolgreich auf GitHub erstellt.**

openai/codex · Issue \#66346 (Open)

**[GitHub plugin: two connected accounts trigger link\_id error](https://github.com/openai/codex/issues/66346)**

Das Issue wurde unter deinem GitHub-Konto `moamarch` erstellt.

Ich habe darin die genaue Fehlermeldung, die Reproduktionsschritte, die beiden verbundenen Konten als Ursache im Verdacht und das erwartete Verhalten dokumentiert. Interne Verbindungskennungen und persönliche E-Mail-Adressen habe ich nicht veröffentlicht.

## Und noch eine gute Nachricht

Durch die explizite Auswahl deines GitHub-Kontos `moamarch` funktioniert die Verbindung jetzt\!

Ich habe deshalb auch gleich dein ursprüngliches Vorhaben umgesetzt\:

**Alle 12 Forschungsdateien sind auf GitHub committed und überprüft.**

**[Forschungsrepository öffnen](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)**

Enthalten sind die Literaturübersicht, relevante Open-Source-Projekte, Linux-Kernelmechanismen, der Entwurf unseres Policy-Controllers und der Proxmox-Versuchsplan.

Ich habe außerdem das [Upstream-Issue \#66346](https://github.com/openai/codex/issues/66346) um die neue Erkenntnis ergänzt: Der Fehler liegt offenbar an der **automatischen Kontoauswahl bei mehreren GitHub-Verbindungen**\. Mit expliziter Kontozuordnung funktionieren die Aktionen.

Damit können wir die weitere Memory-Tiering-Forschung direkt in GitHub dokumentieren.

## Prompt:
8.12.2026, 09:20:06

okay, und jetzt mach nochmal eine breite, intensive webresearch dazu. aktuell hast du nur die aus unserem chat direkt offensichtlichen kandidaten rein. [$deep-research](app://connector_openai_deep_research)

## Response:
8.12.2026, 09:20:29 · gpt-6-2-instant

> **Recherchierte kosteneffiziente Linux-Speicherklassifizierung**
>
> 
>
> 25s nachgedacht

**Deep Research ist gestartet.** Die Recherche geht diesmal systematisch über die bisher bekannten Kandidaten hinaus.

Du erhältst den ausführlichen Forschungsbericht direkt über Deep Research.

# Deep Research: Kosteneffizientes softwarebasiertes Linux Memory Tiering auf Standardhardware

## Ergebnis in Kürze

Der aktuelle Stand des Repositorys `moamarch/linux_memory_tearing` bildet die richtige Grundidee ab, ist aber tatsächlich erst ein **Seed**: Es enthält derzeit im Wesentlichen TMO/Senpai, DAMON/DAMOS/DAMO, MGLRU, PSI, cgroups v2, zswap/zram, NVMe-Swap, vmtouch, QEMU-CXL und Ballooning. Das README formuliert bereits sauber die zentrale Zielgröße – eingesparter physischer DRAM bei vorgegebenem Anwendungs-SLA – und trennt Guest-Reclaim von tatsächlich an den Host zurückgegebenem RAM. [^1]

Die breitere Literatur verändert aber die Einschätzung des Projekts deutlich. **Die interessanteste Forschungsrichtung ist nicht mehr „TMO nachbauen“, sondern einen schlanken Control Plane über bereits vorhandene Linux-Mechanismen zu setzen und die Policy wesentlich besser zu machen.** Mehrere Arbeiten der letzten Jahre zeigen genau in diese Richtung: PageFlex externalisiert Paging-Policies mit eBPF und `process_madvise()` bei unter 1 % zusätzlichem Anwendungs-Slowdown gegenüber äquivalenten Kernel-Policies; MDK formuliert Memory Reclamation ausdrücklich als Optimierung von *Memory Savings unter Performance-SLO*; OBASE zeigt, dass die 4-KiB-Seite selbst ein fundamentales Hindernis sein kann; und neuere Kernel-DAMON-Versionen unterstützen bereits quotas mit PSI- oder sogar userspace-definiertem Feedback. [^2]

Damit zeichnet sich eine sehr konkrete Architektur ab:

**Linux macht die Mechanik; unser Agent macht die Entscheidung.**

Der Agent sollte zunächst **keine eigenen Page-Fault-Handler, keinen eigenen Swap-Stack und keinen Kernel-Fork** benötigen. Er beobachtet PSI, Refaults, Working-Set-Indikatoren, Swap-I/O, p99 und Durchsatz und steuert über `memory.high`, `memory.reclaim`, DAMOS-Quotas beziehungsweise `process_madvise()` die Menge und – soweit sinnvoll – die Auswahl der zurückzugewinnenden Pages. MGLRU und Linux-Reclaim bleiben dabei die Sicherheits- und Baseline-Schicht. Genau diese Trennung zwischen Mechanismus und Policy wird auch von PageFlex und TMO gestützt. [^3]

Besonders relevant für dein Ziel ist eine zweite Erkenntnis: **Die Forschungslücke liegt inzwischen weniger darin, „kalte Pages zu erkennen“, sondern darin, gleichzeitig vier Fragen richtig zu beantworten: wie viel reclaimen, was reclaimen, wann vorladen und wann Speicher wirklich dem Hypervisor zurückgeben.** MDK zeigt sogar, dass klassische Cache-Metriken wie Miss Ratio Curves und traditionelle OPT-Modelle für das Datacenter-Reclamation-Problem nicht direkt die richtige Zielfunktion darstellen. [^4]

## Breite Quellen- und Kandidatenmatrix

Die folgende Matrix konzentriert sich bewusst nicht nur auf Systeme, die direkt auf gewöhnlicher NVMe-Hardware laufen. Einige Arbeiten benötigen NVM, CXL, RDMA oder Kernel-Patches; ihre **Algorithmen, Kontrollsignale oder Messmethoden** lassen sich dennoch auf unseren Ansatz übertragen.

| Kandidat | Jahr / Venue | Kerngedanke | Eingriff / Hardware | Reife / Code | Relevanz für uns |
|---|---|---|---|---|---|
| **TMO – Transparent Memory Offloading in Datacenters**, Weiner et al. | 2022, ASPLOS | PSI-geregeltes proaktives Reclaim auf zswap/SSD; Userspace-Agent entscheidet *wie viel* | Upstream-Kernelmechanismen + Agent; keine Spezialhardware notwendig | Meta-Produktiveinsatz; Senpai/Mechanismen veröffentlicht | **P0 – zentrale Baseline**. Meta berichtet 20–32 % Memory Savings über Millionen Server. [^5] |
| **Senpai** | Open Source | Userspace-Regler für den Speicherbedarf einer laufenden Anwendung | privilegierter Agent / cgroups | GPLv2; öffentlich | **P0 – Codebasis und Regelstrategie studieren**, nicht blind übernehmen. [^6] |
| **DAMON / DAMOS / DAMON_RECLAIM** | Linux mainline | Sampling von Zugriffsmustern; cold-page targeting; `pageout`, `cold`, `willneed`, Quotas und Watermarks | Kernel-Konfiguration, aber kein Spezialgerät | Upstream Linux; DAMO aktiv | **P0 – stärkstes vorhandenes Aktuator-/Observability-Framework**. Neuere DAMOS-Versionen können PSI und Userspace-Feedback als Quota-Ziel verwenden. [^7] |
| **MGLRU** | Linux mainline | Generational Aging, Page-Table-Scanning und Refault-Feedback | Standardkernel | Upstream | **P0 – stärkste unveränderte Linux-Baseline**; enthält selbst einen PID-artigen Feedbackloop für anon/file Refaults. [^8] |
| **PageFlex**, Yelam et al. | 2025, USENIX ATC | Paging-Policy über eBPF externalisieren; Kernel-Swapmechanik beibehalten; Entscheidungen über `process_madvise()` umsetzen | Forschungs-Kerneländerungen + eBPF + Userspace | Paper; öffentliche Implementierung konnte in dieser Recherche nicht belastbar verifiziert werden | **P0 konzeptionell**. Zeigt nahezu exakt die von uns gewünschte Policy/Mechanism-Trennung; <1 % App-Slowdown ggü. äquivalenter Kernel-Policy. [^2] |
| **MDK – Memory Designer’s Kit**, Patel et al. | 2026, OSDI | Memory Performance Curves statt klassischer Cache-Miss-Kurven; „max savings unter SLO“ als mathematische Zielfunktion | Offline-/Policy-Framework | Paper; Code in Suche nicht verifiziert | **P0 – wahrscheinlich wichtigstes neues Mess-/Optimierungsmodell**; Policies bis 10 % mehr durchschnittliche Einsparung als SOTA im Paper. [^4] |
| **OBASE**, Banakar et al. | 2026, OSDI | „Hotness fragmentation“: heiße und kalte Objekte teilen Pages; Reclaim kann deshalb nicht freigeben | Compiler-/Runtime-Instrumentierung, App-seitiger Eingriff | Code öffentlich; Lizenz hier nicht verifiziert | **P1 Forschungsgrenze**. Bis zu 97 % der Bytes aktiver Pages waren in analysierten Google-Workloads kalt; 2–4× bessere Page-Ausnutzung, bis 70 % kleinerer Footprint bei 2–5 % Overhead. [^9] |
| **Hotness Fragmentation study**, Ju | 2026, arXiv | Experimenteller Nachweis derselben Granularitätsgrenze auf Stock Linux + zswap + `memory.reclaim` | Standard-Linux | Paper / Experiment | **P0 als Negativtest**: Bei verstreuten Hot Objects können große Teile der theoretisch kalten Daten nicht reclaimbar werden. [^10] |
| **g-swap** / Google production approach | vor TMO, in TMO/PageFlex beschrieben | zswap + per-page age / `kstaled`; statischer Promotion-Rate-Target | Google-Kernelinfrastruktur | Produktiv, aber kein allgemeines OSS-Paket verifiziert | **P1 als historische Baseline**; zeigt Nutzen und Grenzen von Refault-/Promotion-zentrierter Regelung. [^5] |
| **Hyperbolic caching** in PageFlex | in PageFlex evaluiert | Hit-density = Zugriffe / Age statt reinem LRU | über PageFlex/eBPF demonstriert | Policy klein implementierbar | **P1**: bis zu 5 Prozentpunkte mehr Memory Savings bei gleichem Refault-Level in einem Memcached-Trace. [^11] |
| **LFU/LRU-K/LRFU/LIRS/LHD** | klassische Cache-Literatur | alternative Eviction Scores | prinzipiell Userspace/eBPF/DAMOS-Policy | unterschiedlich | **P1 – Policies systematisch als Kandidaten prüfen**, nicht neu erfinden. PageFlex zeigt, dass viele als kleine Per-Page-Weight-Funktion ausdrückbar sind. [^11] |
| **Leap**, Al Maruf & Chowdhury | 2020, USENIX ATC | robustere Trend-Erkennung und Prefetching für ausgelagerte Pages | Originalsystem Kernel/RDMA, Algorithmus übertragbar | Code öffentlich laut PageFlex-Referenz | **P1 – beste Quelle für adaptives Swap-Prefetching**. PageFlex implementiert Leap mit 187 Policy-LoC nach. [^12] |
| **Linux swap readahead / VMA-based readahead** | seit 2017 | dynamische Readahead-Window-Größe pro VMA statt nur Swap-Slot-Sequenz | Standardkernel | upstream-nahe Historie | **P0 Baseline für Prefetch**; `vm.page-cluster` muss als Kontrollvariable gemessen werden. [^13] |
| **HeMem**, Raybuck et al. | 2021, SOSP | Hardware-Performance-Counter-Sampling statt Page-Table-Scanning; asynchrone Migration | Optane/NVM; Userspace-Policy; Spezialsetup | öffentlicher Artifact-Mirror | **P2 – Algorithmus/Telemetry interessant**, aber für Phase 1 zu invasiv; Paper berichtet bis 10× weniger NVM-Verschleiß. [^14] |
| **MEMTIS**, Lee et al. | 2023, SOSP | dynamische Page-Klassifikation plus Page-Size-Entscheidung | ~5k Kernel-LoC, Optane oder NUMA-emuliertes CXL | Code + reproduzierter Artifact-Teil; CC BY-NC 4.0 für Artifact | **P2 – gute Forschungsbaseline**, nicht Startpunkt für stock Linux. [^15] |
| **TPP – Transparent Page Placement**, Al Maruf et al. | 2023, ASPLOS | proaktive Demotion, Headroom für neue heiße Allocations, selective Promotion | CXL/NUMA; Teile upstream seit 5.18 | Paper, Linux-Teile upstream | **P1 Algorithmus**, obwohl wir kein CXL benötigen: „fast-tier headroom“ ist direkt auf DRAM-vs-Swap-Policy übertragbar. [^16] |
| **NOMAD**, Xiang et al. | 2024, OSDI | Shadow Copies und transaktionale Migration, um Ping-Pong/Thrashing zu vermeiden | Kerneländerungen, direkt adressierte Tiers | Paper | **P2**: wichtig als Warnung vor zu aggressiver Promotion/Demotion; bis 6× ggü. TPP unter Memory Pressure in ihren Tests. [^17] |
| **Chrono**, Qi et al. | 2025, EuroSys | timerbasierte Hotness-Messung und automatische Klassifikationsparameter | Linux-5.15-Fork | Code öffentlich; Artifact funktional evaluiert | **P1 Forschungsinput** für adaptive Coldness-Schwellen. [^18] |
| **SOAR + ALTO – Tiered Memory Management Beyond Hotness**, Liu et al. | 2025, OSDI | nicht Hotness allein, sondern *amortized offcore latency* inkl. Memory-Level Parallelism | Hardware-Counter / Kernelintegration | MIT-lizenziertes Artifact | **P1 konzeptionell wichtig**: Hot ≠ performancekritisch; bis 12,4× gegen bestimmte Tiering-Systeme, in einigen Fällen bis 3 % schlechter. [^19] |
| **TMTS – Transparent Memory Tiering System**, Google | 2023, ASPLOS | hardware-assisted Tiering + Userspace-Agent + SLO-Zielfunktion | Spezialhardware / direkt adressierbare Tiers | produktiv bei Google; OSS nicht verifiziert | **Industriebeleg**: zwei Jahre, Tausende Services; <5 % Performance-Verlust bei 25 % Ersatz von DRAM durch langsameren Speicher. [^20] |
| **ScaleSwap**, Ahn et al. | 2026, FAST | per-core Swap-Ressourcen, LRU-Affinität, Parallelisierung für viele NVMe | Kernelpatch, Multi-NVMe | Paper | **P2 für spätere Skalierung**. Auf 128 Cores/8 NVMe bis 3,4× Durchsatz und 11,5× niedrigere mittlere Latenz als Linux Swap. Für unseren kleinen Host zunächst irrelevant, aber zeigt, dass Linux Swap selbst später Flaschenhals werden kann. [^21] |
| **ZNSwap**, Bergman et al. | 2022, USENIX ATC | Swap-Layout + GC speziell für ZNS-SSDs | ZNS-Hardware + Kerneländerungen | Paper | **P3**, aber wichtig für SSD-Wear/Write-Amplification; im Memcached-Szenario bis 10× geringere p99 und 5× Durchsatz gegenüber normalem SSD-Swap. [^22] |
| **Infiniswap**, Gu et al. | 2017, NSDI | ungenutzten Remote-DRAM als transparentes Swap-Tier nutzen | RDMA | öffentliches Forschungsprojekt | **Vergleichsrichtung**, nicht Phase 1. Interessant als Nachweis, dass das Swap-Interface selbst beliebige „slow tiers“ kapseln kann. [^23] |
| **Fastswap** | 2020, EuroSys-Umfeld | schneller Kernelpfad für Remote-Swap | Kernel 4.11-Patches + RDMA; lokales DRAM-Backend vorhanden | öffentlicher Code | **P3/Simulatoridee**: DRAM-Backend kann ein synthetisches langsameres Tier erzeugen, ist aber alter Kernelcode. [^24] |
| **LightSwap** | 2021 | userspace-basiertes Swapping + lightweight threads | eigene Runtime / I/O-Pfad | Paper | **Negativ-/Vergleichspunkt**: zeigt Potenzial eigener Faultpfade, widerspricht aber unserem „bestehenden Kernel nutzen“-Ziel. [^25] |
| **Eden**, Yelam et al. | 2025, NSDI | `userfaultfd` + App-Hints + RDMA; Pages über `MADV_DONTNEED` evict | App-/Runtimeänderungen, RDMA, teilweise Kernel-Patches | Apache-2.0, öffentlicher Code | **P2 für Hint-Design**, nicht als Basis. Zeigt gleichzeitig Grenzen von reinem page-basiertem Paging. [^26] |
| **AIFM**, Ruan et al. | 2020, OSDI | Object-level far memory statt OS-Paging | App-/Datenstrukturänderungen | öffentlicher Code | **Negativer Gegenentwurf** für unser Transparenzziel: enorme Performance möglich, aber gerade durch Aufgabe der vollständigen Transparenz. [^27] |
| **virtio-mem**, Hildenbrand & Schulz | 2021, VEE | fein granularer, NUMA-fähiger VM Memory Hot/Unplug | KVM/QEMU + Guest-Kernel | upstream Linux/QEMU | **P1 für Phase Host/Guest**; deutlich sauberer Kandidat als nur Ballooning, wenn Proxmox/QEMU-Versionen es passend exposen. [^28] |
| **virtio-balloon + Free Page Reporting** | upstream Linux/QEMU | freie Guest-Pages explizit Host melden | vorhandene KVM-Technik | upstream | **P0 Host-Rückgabe-Baseline**. Free Page Reporting existiert ausdrücklich, damit der Host ungenutzte Guest-Pages decommitten kann. [^29] |
| **HyperAlloc**, Wrenger et al. | 2025, EuroSys | Hypervisor erhält direkten Zugriff auf Guest Page-Frame-Allocator | Kernel-/Hypervisoränderung | Source + reproduziertes Artifact | **P2 spätere Forschungsreferenz**: 362× schnelleres Shrinking als virtio-balloon und 10× schneller als virtio-mem in der Arbeit; zeigt, wie groß Host/Guest-Koordinationskosten sein können. [^30] |
| **VMware ESX Ballooning**, Waldspurger | 2002, OSDI | Guest entscheidet, welche Pages geopfert werden; Hypervisor reclaimt physische Pages | Hypervisor + Balloon Driver | historisch produktiv | **Grundlagenliteratur**: exakt die Trennung zwischen Guest-Wissen und Host-Ressourcenverteilung, die wir später benötigen. [^31] |

Diese Matrix legt nahe, dass die Forschung **nicht** bei CXL beginnen sollte. TPP, MEMTIS, NOMAD, Chrono, SOAR/ALTO und HeMem sind wertvoll, weil sie Klassifikation, Migration und Feedback untersuchen; für unseren ersten Prototyp sind aber Linux-Reclaim, DAMON, cgroups, PSI, zswap/NVMe und später virtio-balloon/virtio-mem die wesentlich günstigere und besser übertragbare Basis. [^16]

## Die bislang übersehenen Kandidaten mit dem größten Nutzen

### PageFlex ist fast die Blaupause für unseren Agenten

PageFlex ist für dieses Projekt die wichtigste Entdeckung außerhalb der bisher im Repo vorhandenen Kandidaten. Das System trennt **Policy von Mechanism**, lässt aber Linux weiterhin Page Faults, Swap-Backends, zswap, cgroup accounting und eigentliche Paging-I/O durchführen. Die Policy erhält Memory-Ereignisse über eBPF und setzt Entscheidungen über `process_madvise()` um. [^2]

Der Ansatz ist besonders wertvoll, weil die Autoren explizit `userfaultfd` gegen diesen Entwurf abgrenzen. In ihren Messungen kostete ein Kernel-Zero-Page-Fault etwa 1,2 µs, derselbe Fault über `userfaultfd` etwa 5,6 µs; bei zswap kann dieser Zusatz die Fault-Kosten um mehr als 50 % erhöhen. PageFlex vermeidet deshalb den synchronen Fault-Pfad in Userspace und delegiert nur nicht zeitkritische Policy-Entscheidungen. [^32]

Das ist eine klare Designregel für unser Projekt:

> **Keine Userspace-Page-Fault-Pipeline in Phase 1. Userspace entscheidet, Kernel paged.**

Auch die Aktuatorseite passt: PageFlex nutzt `process_madvise()` und batcht bis zu 64 Pages. Einzelnes Userspace-Offloading war im Experiment 57 % teurer als die Kernelvariante; durch Batching sank der Mehrpreis auf 14 % pro Page, und die Anwendungsperformance blieb innerhalb von rund 1 % der äquivalenten Kernel-LRU-Policy. [^11]

Für Stock Linux können wir PageFlex nicht einfach übernehmen, weil das Paper zusätzliche Tracepoints und einen Scanner verwendet. Aber wir benötigen zunächst auch nicht dessen vollständige Per-Page-Policy-Flexibilität: **DAMON kann die Beobachtung übernehmen und DAMOS beziehungsweise `process_madvise()` den Aktuator.** PageFlex wird damit eher Architekturvorbild als unmittelbare Dependency. [^33]

### MDK gibt uns die richtige Zielfunktion

MDK ist möglicherweise noch wichtiger für die Forschungsqualität. Die Autoren argumentieren, dass klassisches Memory Management normalerweise „Performance maximieren bei festem RAM“ optimiert, während Datacenter-Reclamation das inverse Problem lösen muss: **möglichst viel RAM zurückgewinnen, solange ein SLO eingehalten wird**. [^4]

Das entspricht exakt unserer Forschungsfrage.

Anstatt Ergebnisse ausschließlich als „QPS bei X GB“ darzustellen, sollten wir daher **Memory Performance Curves** erzeugen:

`x = physischer DRAM / Guest-RSS / Host-RAM`

`y = Durchsatzverlust, p99-Verlust oder SLA-Verletzungsrate`

Aus jeder Kurve lässt sich anschließend beispielsweise ablesen:

`MaxMemorySaving(Δp99 <= 5 %, Throughput >= 97 %)`

MDK liefert zudem einen optimalen Offline-Bound und beschreibt eine Methode, MPCs bis zu 208× schneller als eine vollständige Simulation zu erzeugen; die daraus konstruierten Policies sparen laut Paper durchschnittlich bis zu 10 % mehr Speicher als die dortige State-of-the-Art-Policy. [^4]

Für unser Repository sollte MDK deshalb nicht nur als Paper auftauchen, sondern die **gesamte Auswertungsmethodik** beeinflussen.

### DAMON ist inzwischen viel näher an einem Policy-Backend, als das Repo vermuten lässt

Der aktuelle Repo-Text beschreibt DAMON im Wesentlichen als Heatmap/gezieltes Reclaim. Das ist inzwischen zu zurückhaltend. DAMOS besitzt Aktionen wie `WILLNEED`, `COLD` und `PAGEOUT`, Größen- und Zeitquoten, Priorisierung sowie automatische Aktivierung über Watermarks. [^34]

Noch interessanter: aktuelles DAMON_RECLAIM kann die wirksame Reclaim-Quota anhand von systemweitem Memory-PSI automatisch nachführen. Die neuere DAMON-Design-Dokumentation beschreibt zudem ein **User-Input-Quota-Ziel**, bei dem eine externe Metrik – ausdrücklich etwa Workload-Latenz oder Durchsatz – als Feedbacksignal dienen kann. [^7]

Damit könnte unsere erste Policy-Engine sehr klein werden:

`Anwendungs-p99/Throughput → normiertes Feedback → DAMOS quota goal`

und DAMON übernimmt Scanning, Coldness und Pageout.

Das sollte als **erste experimentelle Abkürzung** vor einem eigenen Per-Page-Scoring getestet werden.

### Hotness reicht nicht aus

Chrono, SOAR/ALTO und OBASE zeigen drei unterschiedliche Grenzen einfacher „Hot/Cold“-Logik.

Chrono zeigt, dass die Messmethodik und die gewählten Klassifikationsschwellen selbst erheblichen Einfluss haben; das System nutzt timerbasierte Frequenzmessung und passt Klassifikationsparameter dynamisch an. [^18]

SOAR/ALTO geht weiter: **Eine oft gelesene Page muss nicht performancekritisch sein.** Die Arbeit verwendet amortisierte Offcore-Latenz, die Zugriffslatenz und Memory-Level Parallelism berücksichtigt, und schlägt damit in ihren Experimenten mehrere Hotness-basierte Systeme deutlich. [^19]

OBASE wiederum zeigt eine strukturelle Grenze: Hotness wird auf Page-Ebene beobachtet, Anwendungen besitzen aber Objekte. Wenn ein einziges heißes 64-Byte-Objekt auf einer 4-KiB-Seite liegt, kann der Kernel die anderen kalten Bytes dieser Seite nicht reclaimen. Google-Workloads in der OBASE-Analyse wiesen in Extremfällen bis zu 97 % kalte Bytes innerhalb aktiver Seiten auf. [^9]

Eine erst am 1. Dezember 2026 erschienene experimentelle Arbeit reproduziert das Problem auf Stock Linux mit `memory.reclaim` und zswap: Bei identischem Hotset waren gepackte Hot Objects wesentlich besser reclaimbar als zufällig verteilte; nach dem Reclaim der wirklich kalten Pages führte weiteres Reclaim unmittelbar zu Refaults und Slowdown ohne zusätzliche Einsparung. [^10]

**Das ist ein sehr wichtiger Negativbefund für uns.** Wenn unser Agent irgendwann an einer Memory-Savings-Grenze hängen bleibt, muss das nicht bedeuten, dass die Policy schlecht ist. Es kann schlicht keine weiteren vollständig kalten Pages geben.

### Prefetching ist vermutlich die zweite Hälfte des Projekts

Reclaim allein optimiert, was hinausgeht. Für p99 ist aber mindestens ebenso wichtig, was **vor einem Fault wieder hereingeholt** wird.

Linux hat Swap-Readahead bereits eingebaut; `vm.page-cluster` kontrolliert die maximale Zahl gemeinsam eingelesener Swap-Pages. VMA-based Swap Readahead versucht Zugriffsmuster pro VMA zu erkennen, kann bei wechselnden oder verrauschten Mustern aber nur begrenzt helfen. [^13]

Leap verwendet eine robustere Online-Trenderkennung und konnte bei Remote Memory stark bessere Fault-Latenzen erreichen. PageFlex zeigt interessanterweise, dass Leap als relativ kompakte Policy wiederverwendet werden kann; die Autoren kopierten rund 160 Zeilen der ursprünglichen Trenderkennung und implementierten insgesamt 187 Policy-Zeilen. [^12]

Für unsere NVMe-Variante wäre deshalb ein späterer Test **DAMOS `WILLNEED` / `process_madvise(MADV_WILLNEED)` gegen Linux Default Readahead gegen Leap-artige Trend Detection** besonders interessant. DAMOS stellt `WILLNEED` bereits als Aktion bereit. [^34]

## Integrationsarchitektur auf Standardhardware

Der attraktivste erste Prototyp benötigt nach dieser Recherche keine Forschungs-Kernelmodule.

| Schicht | Zunächst verwenden | Warum |
|---|---|---|
| Anwendungs-SLO | QPS/TPS + p95/p99 aus Benchmark | Das eigentliche Zielsignal; PSI allein ist Proxy |
| System-SLO | PSI `some/full`, CPU, I/O PSI | misst tatsächlich verlorene Arbeitszeit durch Resource Pressure; TMO bewährtes Signal. [^5] |
| Working-Set-/Reclaim-Signal | `memory.stat` Refaults + DAMON + MGLRU | Refaults zeigen falsche Evictions; DAMON liefert räumliche/zeitliche Nutzung; MGLRU bleibt Kernel-Referenz. [^8] |
| Budget | `memory.high` | Soft pressure statt sofortigem OOM; Kernel-Dokumentation empfiehlt `memory.high` ausdrücklich als Steuerpunkt für externe Manager. [^3] |
| Proaktives Reclaim | `memory.reclaim` | einfacher cgroup-spezifischer Aktuator ohne neuen Kernelcode. [^3] |
| Selektives Reclaim | DAMOS `PAGEOUT` | cold-region-aware statt nur mengenbasiert. [^34] |
| Prefetch | DAMOS/`process_madvise` `WILLNEED` | bestehende Kernel-Schnittstelle, kein eigener Fault Handler. [^34] |
| Kompressions-Tier | zswap | komprimierte Pages bleiben zunächst in RAM, können später zum echten Swap geschrieben werden. [^35] |
| Capacity-Tier | normale NVMe-Swap-Partition/-LV | Standardhardware |
| spätere Host-Rückgabe | virtio-balloon Free Page Reporting bzw. virtio-mem | erst hier wird Guest-Effizienz zu Host-Kapazität. [^29] |

`process_madvise()` ist dabei interessanter als es zunächst aussieht: Seit Linux 5.12 kann ein entsprechend berechtigter Prozess unter anderem `MADV_COLD`, `MADV_PAGEOUT` und `MADV_WILLNEED` auf Adressbereiche eines anderen Prozesses anwenden; dafür sind bei fremden Prozessen ptrace-Berechtigung und `CAP_SYS_NICE` erforderlich. [^36]

Für den ersten Agenten würde ich dennoch **cgroup- und DAMON-basierte Aktuatoren vor adressgenauem `process_madvise()` priorisieren**. Der Grund ist nicht fehlende Funktionalität, sondern Komplexität: Sobald der Agent einzelne VMAs und virtuelle Adressen verwaltet, muss er Mapping-Lebenszyklen, Fork/Exec, mmap/munmap, THP und Prozessrechte berücksichtigen. DAMON und memcg kapseln einen großen Teil davon bereits. Das ist eine Synthese aus den Kernel-Schnittstellen und den PageFlex-Erfahrungen. [^33]

eBPF sollte deshalb zunächst **Observability-Erweiterung, nicht Kernvoraussetzung** sein. Interessanterweise wurde 2026 sogar ein RFC für einen `bpf_proactive_reclaim()`-kfunc diskutiert, damit BPF-Policies gezielt memcg-Reclaim anstoßen können. Das ist noch kein Grund, unseren Prototyp darauf aufzubauen; es zeigt aber, dass genau die Policy/Mechanism-Trennung, die wir verfolgen, auch upstream diskutiert wird. [^37]

### Guest-Effizienz und echte Host-Einsparung

Hier muss das Projekt weiterhin streng zweigeteilt bleiben.

Wenn eine Guest-VM 8 GiB zugewiesen bekommt und davon 3 GiB auf ihre virtuelle NVMe auslagert, hat sie intern nur noch etwa 5 GiB residenten Nutzen – **QEMU besitzt aber nicht automatisch 3 GiB weniger Host-RAM**. Diese zweite Stufe benötigt eine Hypervisor-Kooperation. Das Repository weist bereits korrekt darauf hin. [^1]

Free Page Reporting existiert explizit dafür, dass der Guest dem Hypervisor ungenutzte Pages meldet. Virtio-mem geht einen Schritt weiter und ermöglicht feingranulareres dynamisches Hinzufügen/Entfernen von Guest-Memory; die VEE-Arbeit beschreibt auf x86 eine Granularität bis 4 MiB und NUMA-Awareness. [^29]

Das spätere Host-Control-Plane-Modell wäre daher:

**Guest Policy Agent → reclaimt sicher → Guest erzeugt wirklich freie Pages → Balloon/virtio-mem gibt sie zurück → Host Scheduler vergibt Kapazität neu.**

Diese Reihenfolge verhindert doppeltes Paging und lässt das Guest-Linux selbst entscheiden, welche Pages wertvoll sind – genau der Grundgedanke des klassischen VM-Ballooning. [^31]

## Forschungsstand, Grenzen und echte offene Fragen

Einige Teile unserer ursprünglichen Idee sind **bereits gelöst**. Dass transparentes, proaktives Offloading auf Standard-Linux wirtschaftlich relevant sein kann, ist durch TMO im großen Maßstab nachgewiesen. Dass ein Userspace-Control-Loop sinnvoll ist, ebenfalls. Dass Policy-Entscheidungen außerhalb des Kernels möglich sind, zeigt PageFlex. Dass cgroups und DAMON als Aktuatoren taugen, ist Upstream-Funktionalität. [^5]

Die **offenen** beziehungsweise für unser Projekt noch sinnvoll untersuchbaren Fragen liegen deshalb weiter oben im Stack.

| Forschungsfrage | Stand | Unsere Chance |
|---|---|---|
| „Kann Linux überhaupt RAM proaktiv offloaden?“ | gelöst | kein eigener Beitrag |
| „Kann das transparent und SLA-geregelt erfolgen?“ | TMO/TMTS: ja | gute Baseline |
| „Welche Seiten reclaimen?“ | LRU/MGLRU/DAMON/g-swap vorhanden; große Lücke zu Offline-OPT bleibt laut PageFlex | **hoch** |
| „Wie viel reclaimen?“ | PSI/TMO vorhanden; MDK zeigt neues Optimierungsmodell | **sehr hoch** |
| „Welches Signal repräsentiert Performance am besten?“ | PSI gut, aber SOAR/ALTO zeigt Hotness ≠ Kritikalität | **hoch** |
| „Wie Page Faults verstecken?“ | Linux readahead, Leap etc. | **hoch**, besonders für NVMe |
| „Wie zwischen zswap und NVMe budgetieren?“ | Mechanismen vorhanden; Workload-abhängig | **hoch** |
| „Kann jede kalte Information reclaimt werden?“ | nein; OBASE/hotness fragmentation zeigt fundamentale Page-Granularitätsgrenze | wichtige obere Schranke |
| „Wie viel Guest-Savings wird Host-Savings?“ | Balloon/FPR/virtio-mem lösen Mechanik | **Policy-Koordination offen und für uns relevant** |
| „Lohnt eigene Userspace-Paging-Pipeline?“ | PageFlex zeigt hohen `userfaultfd`-Fault-Overhead | für Phase 1 **nein** |
| „Ist NVMe-Swap unbegrenzt skalierbar?“ | nein; ScaleSwap/ZNSwap zeigen Kernellocks, Backend-Layout und Tail-Latency-Probleme | später relevant |

Besonders wichtig ist, **Refault Rate nicht mit Anwendungsschaden gleichzusetzen**. TMO kritisiert genau diesen Ansatz bei g-swap: Je nach Backendgeschwindigkeit kann eine höhere Promotion Rate durchaus akzeptabel sein. PSI misst näher am tatsächlich verlorenen Fortschritt; noch besser ist letztlich das Anwendungssignal selbst. [^5]

Auch SSD-Verschleiß darf kein nachträglicher KPI sein. HeMem berichtet bei einer anderen Speichertechnologie bis zu 10× weniger NVM-Wear durch intelligentere Datenbewegung, und ZNSwap zeigt, wie stark Swap-Layout und Garbage Collection die SSD-Seite beeinflussen können. Für unseren Agenten bedeutet das: **reclaimed GiB ist kein Gewinn, wenn dafür dieselben Pages ständig hinaus- und wieder hineingeschrieben werden.** [^38]

Ein weiterer Negativpunkt ist Kompression: zswap spart DRAM nur dann attraktiv, wenn Pages ausreichend komprimierbar sind; gleichzeitig kostet Kompression CPU. TMO weist ausdrücklich auf schlecht komprimierbare Workloads hin und verwendet deshalb auch SSD als Tier. [^5]

## Reproduzierbarer Versuchs- und Benchmarkplan

Der erste Versuchsstand sollte weiterhin eine isolierte Linux-VM auf Proxmox/KVM sein, aber die Methodik sollte gegenüber dem aktuellen Repo deutlich strenger werden. Die VM misst zunächst **Guest Memory Efficiency**; erst eine zweite Versuchsserie darf Aussagen über physisch zurückgewonnenen Host-RAM machen. [^39]

Die Vergleichsreihenfolge sollte nicht „unser Agent gegen schlechtes Linux“ lauten, sondern gegen sehr starke Baselines:

| Baseline | Zweck |
|---|---|
| ausreichend RAM, kein Swap-I/O | 100-%-Performance-Referenz |
| Stock Linux + MGLRU + NVMe Swap | wichtigste reale Baseline |
| Stock + zswap + NVMe | Kompressionseffekt |
| Stock + `memory.high` | reaktives cgroup-Reclaim |
| Stock + kontrolliertes `memory.reclaim` | einfaches proaktives Mengen-Reclaim |
| DAMON_RECLAIM | bestehendes cold-aware Reclaim |
| DAMON_RECLAIM + PSI autotune | bestehender adaptiver Regelkreis |
| Senpai/TMO-artiger PSI-Regler | starke Userspace-Baseline |
| eigener SLA-Regler | unser eigentliches Experiment |
| später: eigener Regler + Prefetch | zusätzliche Hypothese |

DAMON_RECLAIM muss hier besonders ernst genommen werden: aktuelle Implementierungen können PSI bereits als Zielwert für die Reclaim-Quota nutzen. Wenn ein einfacher DAMON-PSI-Regler bereits fast alle Gewinne erzielt, wäre ein komplexer Agent wissenschaftlich nur schwer zu rechtfertigen. [^7]

Als Workloads sollten mindestens drei sehr unterschiedliche Klassen enthalten sein. Redis/Memcached mit Zipf- und Sliding-Hotset-Verteilungen eignen sich gut, weil ähnliche Workloads in PageFlex, TMO und früherer Far-Memory-Forschung vorkommen. RocksDB `db_bench` ist für File-Cache plus anonymen Speicher interessant und wurde von PageFlex zur Nachbildung nichtuniformer KV-Muster verwendet. Ein relationaler Workload wie PostgreSQL/pgbench ergänzt Buffer-Cache- und OS-Cache-Interaktion. Zusätzlich brauchen wir einen synthetischen Generator, bei dem Working Set, Hotset-Größe, Objektverteilung, Sequentialität und Hotspot-Wechsel exakt kontrollierbar sind. [^11]

Die zentralen Messwerte sollten pro Run gemeinsam erfasst werden:

`throughput`, `p50/p95/p99/p999`, `application errors`, `PSI memory some/full`, `I/O PSI`, `memory.current`, `memory.swap.current`, `workingset_refault_anon/file`, `workingset_activate_*`, `pgscan`, `pgsteal`, Major/Minor Faults, Swap-in/out Bytes und IOPS, zswap pool size/compression, Host-QEMU-RSS/PSS, CPU-Zeit des Agents, CPU-Zeit von kswapd/DAMON, NVMe Read/Write Bytes und Device-Latency.

MGLRU selbst nutzt Refault-Raten in einem PID-artigen Feedbackmechanismus zur anon/file-Auswahl. Refaults sind deshalb nicht nur Ergebniskennzahl, sondern zugleich ein Hinweis darauf, wann unsere Policy gegen die vorhandene Kernelintelligenz arbeitet. [^8]

Für jedes Experiment sollten die folgenden Kontrollvariablen fest bleiben: Kernelversion, THP-Modus, Swap-Readahead (`vm.page-cluster`), Swappiness, zswap-Compressor und maximale Poolgröße, vCPU-Pinning, VM-RAM, Swap-Backend, NVMe-Queueing, Benchmarkdataset und Random Seed. `page-cluster` ist ausdrücklich relevant, weil es bestimmt, wie viele Swap-Pages Linux bei einem Fault vorausliest. [^13]

Auf dem Proxmox-Host müssen Host-Swap, Ballooning, Free Page Reporting und sonstige automatische Memory-Änderungen in der **Guest-only-Phase** deaktiviert oder zumindest konstant gehalten werden. Falls das VM-Storage auf ZFS liegt, muss insbesondere der ARC entweder kontrolliert begrenzt oder seine Belegung präzise mitgemessen werden; andernfalls kann Host-Cache die „NVMe“-Latenz verfälschen. Diese letzte Aussage ist eine experimentelle Ableitung aus der verschachtelten Cache-Hierarchie, nicht das Resultat einer der zitierten Arbeiten.

Die Auswertung sollte nicht primär eine Tabelle „X GB spart Y %“ erzeugen, sondern pro Workload eine MDK-inspirierte Kurve:

**Memory Saving vs. Performance Loss**

und daraus definierte Punkte wie:

`S_max@p99+5%`

`S_max@throughput-3%`

`S_max@PSI_some<target`

`writes_per_GiB_saved`

`CPU_seconds_per_GiB_saved`

Damit lässt sich verhindern, dass eine Policy durch aggressives Swapping auf dem Papier viel RAM „spart“, aber mehr CPU, Tail-Latency und SSD-Writes verbraucht als der eingesparte DRAM wirtschaftlich wert ist. Das folgt direkt aus dem MDK-Zielmodell und den Verschleiß-/Overhead-Ergebnissen der Tiering-Literatur. [^4]

Für Rollback sollte der Agent bewusst fail-open gebaut werden: Policy stoppen, DAMOS-Schemes deaktivieren, `memory.high=max`, kein weiteres `memory.reclaim`, Prefetch-Policies stoppen; Kernel-Reclaim und normaler Swap funktionieren danach unverändert weiter. PageFlex verfolgt ein ähnliches Prinzip, indem beim Ausfall einer Policy die cgroup-Bindung freigegeben wird und Kernel-Reclaim weiterarbeiten kann. [^11]

## Priorisierte Roadmap und Repository-Dokumentation

Aus der Recherche ergibt sich eine andere Priorisierung als im aktuellen Repository.

| Priorität | Arbeit | Erwartete Erkenntnis |
|---|---|---|
| **P0** | Stock Linux + MGLRU + zswap/NVMe reproduzierbar benchmarken | tatsächliche Ausgangslücke bestimmen |
| **P0** | DAMON_RECLAIM einschließlich PSI-Quota-Autotune testen | prüfen, wie viel unseres Agenten Linux inzwischen bereits kann |
| **P0** | TMO/Senpai-Regelkreis reproduzieren | belastbare Userspace-Baseline |
| **P0** | MDK-artige Memory Performance Curves implementieren | richtige Zielfunktion schaffen |
| **P0** | Hotness-Fragmentation-Microbenchmark nachbauen | theoretische Reclaim-Grenze der Workloads messen |
| **P1** | SLA-Regler: p99/Throughput + PSI als Multi-Signal-Feedback | zentrale eigene Hypothese |
| **P1** | DAMON-basierte Coldness gegen reines MGLRU/`memory.reclaim` vergleichen | Wert selektiver Auswahl bestimmen |
| **P1** | Hyperbolic/LFU-artige Klassifikation anhand Trace-Replay evaluieren | Policy-Lücke zu LRU quantifizieren |
| **P1** | Linux Readahead gegen Leap-artiges Prefetching | p99 von Refaults reduzieren |
| **P1** | zswap-Pool und NVMe-Tier gemeinsam adaptiv budgetieren | CPU/RAM/SSD-Kosten optimieren |
| **P2** | virtio-balloon/FPR und virtio-mem | Guest-Einsparung in reale Host-Einsparung umsetzen |
| **P2** | zwei oder mehr VMs mit phasenverschobenen Working Sets | Consolidation statt nur Einzelworkload beweisen |
| **P3** | PageFlex-artiges eBPF-Per-Page-Scoring | nur falls DAMON/cgroups messbar nicht ausreichen |
| **P3** | CXL/NUMA-emuliertes Tier | Portierbarkeit auf zukünftige Memory-Tiers |

Für das vorhandene Repository würde ich die Dokumentation folgendermaßen erweitern:

```text
research/
  overview.md
  papers.md
  projects.md
  kernel-primitives.md
  policy-algorithms.md          # neu
  negative-results.md           # neu
  virtualization.md             # neu

architecture/
  policy-controller.md
  feedback-loop.md              # neu
  guest-host-coordination.md    # neu
  actuator-selection.md         # neu

experiments/
  proxmox-vm-plan.md
  metrics.md
  baseline-matrix.md            # neu
  memory-performance-curves.md  # neu
  hotness-fragmentation.md      # neu
  prefetch.md                   # neu
  host-return.md                # neu
  reproducibility.md            # neu

sources/
  links.csv
  papers.csv                    # neu, strukturierte Literaturmatrix
  projects.csv                  # neu

BACKLOG.md
README.md
```

`research/papers.md` sollte TMO nicht länger fast allein stehen lassen, sondern mindestens PageFlex, MDK, OBASE, Chrono, SOAR/ALTO, MEMTIS, HeMem, TPP, NOMAD, Leap, ScaleSwap, ZNSwap, Infiniswap und HyperAlloc aufnehmen. Die aktuellen 24 Zeilen sind dafür nur ein Ausgangspunkt. [^40]

`research/projects.md` sollte neben DAMO, Senpai und vmtouch die öffentlich verfügbaren Artifacts von OBASE, MEMTIS, HeMem, Chrono, SOAR/ALTO, Eden, AIFM, Fastswap sowie später HyperAlloc verzeichnen und **Lizenz, letzter verifizierter Wartungsstatus, Kernelabhängigkeit, erforderliche Hardware und Reproduzierbarkeit getrennt erfassen**. Die bestehenden Einträge sind derzeit nur 18 Zeilen lang. [^41]

`research/kernel-primitives.md` sollte zusätzlich `process_madvise`, `MADV_COLD`, `MADV_PAGEOUT`, `MADV_WILLNEED`, Swap Readahead/`page-cluster`, Free Page Reporting, virtio-mem, DAMOS quota goals und die MGLRU-Refault/PID-Logik dokumentieren. [^36]

Für `sources/papers.csv` würde ich folgende Felder verwenden:

```csv
id,title,authors,year,venue,category,paper_url,code_url,doi,
hardware_required,kernel_patch,app_changes,privileged_agent,
license,artifact_status,workloads,baselines,key_result,
limitations,transferability,priority,next_step,last_verified
```

Für `sources/projects.csv`:

```csv
project,upstream_url,purpose,language,license,kernel_dependency,
special_hardware,privileges,maintenance_status,last_commit_verified,
reproducible_artifact,our_use,priority,notes
```

Die **erste eigene Hypothese**, die nach dieser Recherche noch wirklich interessant und mit deinem Homeserver untersuchbar erscheint, würde ich so formulieren:

> Ein SLA-gesteuerter Userspace-Policy-Agent, der Anwendungs-p99/Durchsatz mit PSI, Refaults und DAMON-Coldness kombiniert und ausschließlich vorhandene Linux-Aktuatoren (`memory.high`, `memory.reclaim`, DAMOS und später `process_madvise`) verwendet, kann bei typischen Serverworkloads mehr DRAM freisetzen als unverändertes Linux beziehungsweise ein reiner PSI-Regler, ohne mehr als einen vorher definierten Performanceverlust und ein definiertes SSD-Write-Budget zu verursachen.

Die **zweite Hypothese** wäre:

> Ein Teil der verbleibenden Performanceverluste lässt sich durch workload-unabhängiges adaptives Prefetching reduzieren, sodass bei gleichem p99-SLA ein größeres Verhältnis von NVMe- zu DRAM-Kapazität möglich wird.

Die **dritte und spätere Hypothese** wäre:

> Guest-seitiges proaktives Reclaim kombiniert mit Free Page Reporting beziehungsweise virtio-mem kann die innerhalb einer VM nachgewiesene Memory-Einsparung in tatsächlich anderweitig nutzbaren Host-RAM übersetzen, ohne doppeltes Paging und ohne SLA-Verletzungen.

Diese Hypothesen sind enger und belastbarer als „intelligentes Memory Tiering spart RAM“, weil jede von ihnen gegen starke vorhandene Mechanismen falsifizierbar ist.

**Keine Änderungen wurden in dieser Recherche in GitHub committed.** Ich konnte das öffentliche Repository lesen, habe in dieser Sitzung aber keinen autorisierten GitHub-Schreib-Connector zur Verfügung. Die bestehende Struktur und Inhalte wurden daher nicht verändert. Die oben vorgeschlagenen Pfade und CSV-Schemata sind commit-fertig als Dokumentationsplan; beim späteren Einpflegen sollte ausschließlich `moamarch/linux_memory_tearing` verwendet und bestehender Inhalt erweitert statt überschrieben werden. [^1]

---

## References

[^1]: [GitHub - moamarch/linux_memory_tearing · GitHub](https://github.com/moamarch/linux_memory_tearing)

[^2]: [{PageFlex}: Flexible and Efficient User-space Delegation of Linux Paging Policies with {eBPF}](https://www.usenix.org/conference/atc25/presentation/yelam?utm_source=chatgpt.com)

[^3]: [Control Group v2 — The Linux Kernel documentation](https://www.kernel.org/doc/html/latest/admin-guide/cgroup-v2.html?highlight=freezer&utm_source=chatgpt.com)

[^4]: [{MDK}: Rethinking the Data Center Memory Reclamation Problem](https://www.usenix.org/conference/osdi26/presentation/patel?utm_source=chatgpt.com)

[^5]: [TMO: Transparent Memory Offloading in Datacenters](https://www.cs.cmu.edu/~dskarlat/publications/tmo_asplos22.pdf?utm_source=chatgpt.com#page=2)

[^6]: [senpai/README.md at main · facebookincubator/senpai · GitHub](https://github.com/facebookincubator/senpai/blob/main/README.md?utm_source=chatgpt.com)

[^7]: [DAMON-based Reclamation — The Linux Kernel documentation](https://www.kernel.org/doc/html/latest/admin-guide/mm/damon/reclaim.html?utm_source=chatgpt.com)

[^8]: [Multi-Gen LRU — The Linux Kernel documentation](https://docs.kernel.org/mm/multigen_lru.html?utm_source=chatgpt.com)

[^9]: [OBASE: Object-Based Address-Space Engineering to Improve Memory Tiering](https://research.google/pubs/obase-object-based-address-space-engineering-to-improve-memory-tiering/?utm_source=chatgpt.com)

[^10]: [Hotness Fragmentation Limits Linux Proactive Reclaim: An Experimental Study of Object Placement, zswap, and cgroup v2 memory.reclaim](https://arxiv.org/abs/2612.02176?utm_source=chatgpt.com)

[^11]: [# PageFlex: Flexible and Efficient User-space Delegation of Linux Paging Policies with eBPF](https://www.usenix.org/system/files/atc25-yelam.pdf#page=2)

[^12]: [Effectively Prefetching Remote Memory with Leap](https://www.usenix.org/conference/atc20/presentation/al-maruf?utm_source=chatgpt.com)

[^13]: [Documentation for /proc/sys/vm/ — The Linux Kernel documentation](https://www.kernel.org/doc/html/v6.14/admin-guide/sysctl/vm.html?utm_source=chatgpt.com)

[^14]: [GitHub - cuhk-mass/hemem: A mirror of https://bitbucket.org/ajaustin/hemem/src/sosp-submission/ · GitHub](https://github.com/cuhk-mass/hemem?utm_source=chatgpt.com)

[^15]: [GitHub - cosmoss-jigu/memtis: Tiered memory management · GitHub](https://github.com/cosmoss-jigu/memtis?utm_source=chatgpt.com)

[^16]: [TPP: Transparent Page Placement for CXL-Enabled Tiered-Memory](https://arxiv.org/abs/2206.02878?utm_source=chatgpt.com)

[^17]: [Nomad: {Non-Exclusive} Memory Tiering via Transactional Page Migration](https://www.usenix.org/conference/osdi24/presentation/xiang?utm_source=chatgpt.com)

[^18]: [GitHub - SJTU-DDST/chrono-project: Tiering solution based on Linux kernel. · GitHub](https://github.com/SJTU-DDST/chrono-project?utm_source=chatgpt.com)

[^19]: [Tiered Memory Management Beyond Hotness](https://www.usenix.org/conference/osdi25/presentation/liu?utm_source=chatgpt.com)

[^20]: [ASPLOS 2023: Proceedings of the 28th ACM International Conference on Architectural Support for Programming Languages and Operating Systems, Volume 3](https://sigplan-pages.sigplan.hosting.acm.org/OpenTOC/asplos23-3.html?utm_source=chatgpt.com)

[^21]: [{ScaleSwap}: A Scalable {OS} Swap System for {All-Flash} Swap Arrays](https://www.usenix.org/conference/fast26/presentation/ahn?utm_source=chatgpt.com)

[^22]: [{ZNSwap}: {un-Block} your Swap](https://www.usenix.org/conference/atc22/presentation/bergman?utm_source=chatgpt.com)

[^23]: [Efficient Memory Disaggregation with Infiniswap](https://www.usenix.org/conference/nsdi17/technical-sessions/presentation/gu?utm_source=chatgpt.com)

[^24]: [GitHub - clusterfarmem/fastswap: Fastswap, a fast swap system for far memory through RDMA · GitHub](https://github.com/clusterfarmem/fastswap?utm_source=chatgpt.com)

[^25]: [Revisiting Swapping in User-space with Lightweight Threading](https://arxiv.org/abs/2107.13848?utm_source=chatgpt.com)

[^26]: [GitHub - eden-farmem/eden: Userfaultfd-based Far Memory Runtime built on Shenango · GitHub](https://github.com/eden-farmem/eden?utm_source=chatgpt.com)

[^27]: [GitHub - AIFM-sys/AIFM: AIFM: High-Performance, Application-Integrated Far Memory · GitHub](https://github.com/AIFM-sys/AIFM?utm_source=chatgpt.com)

[^28]: [virtio-mem: Paravirtualized Memory Hot(Un)Plug (VEE 2021 - Research Papers) - VEE 2021](https://conf.researchr.org/details/vee-2021/vee-2021-papers/4/virtio-mem-Paravirtualized-Memory-Hot-Un-Plug?utm_source=chatgpt.com)

[^29]: [Free Page Reporting — The Linux Kernel documentation](https://docs.kernel.org/mm/free_page_reporting.html?utm_source=chatgpt.com)

[^30]: [HyperAlloc: Efficient VM Memory De/Inflation via Hypervisor-Shared Page-Frame Allocators](https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/?theme=2019%2Findex.html&utm_source=chatgpt.com)

[^31]: [Memory resource management in VMware ESX server](https://doi.org/10.1145/844128.844146?utm_source=chatgpt.com)

[^32]: [maintain page ordering. TMO [48] reuses Linux’s active/inactive lists to track pages for on-demand reclamation. While efficient, these lists track page coldness at a very coarse granularity (active vs. inactive) and do not track page access counts. Recent improvements like MGLRU [6] enable a configurable number of levels, allowing for more fine-grained page coldness tracking. MGLRU also introduces page “aging” scans to scan page tables and constantly move pages from younger to older generations, rather than relying on memory pressure events. Another approach, employed by g-swap [32], maintains an implicit ordering based on a per-page coldness “age”, which tracks time since the last access for every page. Similar to MGLRU, g-swap employs aging scans using its *kstaled* kernel thread; the resulting aging allows bucketing pages by coldness at a fine granularity. g-swap relies on a pre-configured age threshold to trigger reclamation.](https://www.usenix.org/system/files/atc25-yelam.pdf?utm_source=chatgpt.com#page=5)

[^33]: [linux/Documentation/mm/damon/design.rst at master · torvalds/linux · GitHub](https://github.com/torvalds/linux/blob/master/Documentation/mm/damon/design.rst?utm_source=chatgpt.com)

[^34]: [API Reference — The Linux Kernel documentation](https://cdn.kernel.org/doc/html/latest/mm/damon/api.html?utm_source=chatgpt.com)

[^35]: [zswap — The Linux Kernel documentation](https://static.lwn.net/kerneldoc/admin-guide/mm/zswap.html?utm_source=chatgpt.com)

[^36]: [GNU/Linux Programmer's Manual](https://www.kernel.org/pub/linux/docs/man-pages/book/man-pages-6.12.pdf?utm_source=chatgpt.com#page=663)

[^37]: [[PATCH bpf-next v12 0/2] bpf: BPF-driven proactive memcg reclaim](https://www.mail-archive.com/linux-kernel%40vger.kernel.org/msg2657433.html?utm_source=chatgpt.com)

[^38]: [HeMem | Proceedings of the ACM SIGOPS 28th Symposium on Operating Systems Principles](https://doi.org/10.1145/3477132.3483550?utm_source=chatgpt.com)

[^39]: [linux_memory_tearing/experiments/proxmox-vm-plan.md at main · moamarch/linux_memory_tearing · GitHub](https://github.com/moamarch/linux_memory_tearing/blob/main/experiments/proxmox-vm-plan.md)

[^40]: [linux_memory_tearing/research/papers.md at main · moamarch/linux_memory_tearing · GitHub](https://github.com/moamarch/linux_memory_tearing/blob/main/research/papers.md)

[^41]: [linux_memory_tearing/research/projects.md at main · moamarch/linux_memory_tearing · GitHub](https://github.com/moamarch/linux_memory_tearing/blob/main/research/projects.md)

## Prompt:
8.12.2026, 18:16:04

Ist das Ergebnis der deepresearch schon im repo?

## Response:
8.12.2026, 18:16:10 · gpt-6-thinking

> **Überprüfte den GitHub-Repository-Baum**
>
> 
>
> 8s nachgedacht

**Nein, die Ergebnisse der Deep Research sind noch nicht im Repository.**

Die Recherche ist abgeschlossen und enthält zahlreiche neue Kandidaten, darunter **PageFlex, MDK, OBASE, Chrono, SOAR/ALTO und HyperAlloc**\.

Der Forschungsbericht bestätigt ausdrücklich, dass er **keine GitHub-Commits durchgeführt** hat. Im Repository liegen daher zunächst weiterhin die 12 ursprünglichen Dateien.

Ich habe den GitHub-Stand zusätzlich direkt überprüft: **Es sind nach wie vor genau 12 Dateien vorhanden.**

[Repository öffnen](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)

Die neue Recherche sollte nun strukturiert eingepflegt werden: bestehende Dokumente erweitern, neue Paper und Projekte aufnehmen und die Benchmark-Roadmap aktualisieren. Dafür ist der GitHub-Zugriff über `moamarch` inzwischen funktionsfähig.

**Fazit\:** Recherche fertig, Übernahme ins Repository noch ausständig.

## Prompt:
8.12.2026, 18:16:50

Dann mach!

## Response:
8.12.2026, 18:16:54 · gpt-6-thinking

Ich übernehme die Deep-Research-Ergebnisse jetzt strukturiert in `moamarch/linux_memory_tearing`\: zusätzliche Papers und Open-Source-Projekte, Quellenmatrizen, Architekturentscheidungen und konkrete Experimente. Die bestehenden Inhalte bleiben erhalten; anschließend prüfe ich die Commits und die Dateistruktur direkt auf GitHub.

Die zusätzlichen Forschungs- und Architekturkapitel sind bereits committed. Als Nächstes ergänze ich die maschinenlesbaren Quellenmatrizen und aktualisiere die bisherigen Einstiegsdokumente, damit die Recherche nicht nur als separater Bericht im Repo liegt.

> **Erstellte umfassende Dokumentation zu Memory-Tiering und Experimenten**
>
> 
>
> **Aktualisierte Forschungsdokumentation, Kernel-Übersichten, Backlogs und Projekt-CSV**
>
> 
>
> 3m 59s nachgedacht

**Die Deep-Research-Ergebnisse sind jetzt auf GitHub committed.**

[Repository moamarch/linux\_memory\_tearing öffnen](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)

Ich habe den Repository-Stand anschließend direkt über GitHub überprüft.

# 27

Dateien gesamt

# 15

Neue Dateien

# 6

Aktualisierte Dateien

## Was jetzt enthalten ist

- **[Forschungsbericht](https://github.com/moamarch/linux_memory_tearing/blob/main/research/deep-research-2026-12-08.md?utm_source=chatgpt.com)** - die vertiefte Synthese der Recherche mit technischen Schlussfolgerungen.
- **[Literaturmatrix](https://github.com/moamarch/linux_memory_tearing/blob/main/sources/papers.csv?utm_source=chatgpt.com)** - 26 wissenschaftliche Arbeiten und Mechanismen, jeweils mit Quellen, Voraussetzungen und Relevanz.
- **[Open-Source-Matrix](https://github.com/moamarch/linux_memory_tearing/blob/main/sources/projects.csv?utm_source=chatgpt.com)** - 13 Projekte und Forschungsartefakte.
- **Architektur** - SLA-/PSI-Regelkreis, Aktuatorauswahl und Guest-/Host-Koordination.
- **Experimente** - starke Linux-Baselines, Memory Performance Curves, Hotness Fragmentation, Prefetching, reale Host-RAM-Rückgabe und Reproduzierbarkeit.

Die bisherigen Dokumente, darunter README, Forschungsübersicht und Backlog, habe ich ebenfalls erweitert. Bestehende Inhalte wurden nicht gelöscht.

## Wichtigste Konsequenz der Recherche

Unsere Forschung sollte sich jetzt auf **einen adaptiven SLA-gesteuerten Userspace-Controller über den vorhandenen Linux-Mechanismen** konzentrieren.

Die nächste sinnvolle Arbeit ist deshalb nicht die Implementierung eines eigenen Memory Managers, sondern ein reproduzierbarer Vergleich gegen Stock Linux, DAMON\_RECLAIM und PSI-gesteuerte Verfahren.

**Status\:** Recherche dokumentiert und versioniert. Eigene Benchmarks oder ein funktionierender Policy-Agent existieren noch nicht.

## Prompt:
8.12.2026, 19:18:40

Ich habe mir eine Frage gestellt, und zwar, wenn unserem tiering-System, alles, was auch immer daherkommt, egal aus welcher Anwendung, irgendwie bewerten muss und dann entscheiden, ob es in den RAM kommt, vom RAM wieder losgelöst werden muss und so weiter, stelle ich mir das relativ schwierig vor. Stell dir mal vor, die Anwendungen könnten mit diesem Tiering-System reden. Die Anwendungen, die genau wissen, welche Daten innerhalb von ihnen selbst verarbeitet werden und welche Daten echtzeitrelevant sind und welche Daten vielleicht nicht so wichtig sind und deswegen locker gecached/ausgelagert werden können. Stell dir vor, man würde eine Applikation zuerst mit einem LLM oder sonst einem System scannen/analysieren, dann in Teilchen einteilen und für jedes dieser Teilchen eine Art Recommendation für unser Tiering-System entwickeln. 
Das würde die Komplexität und die Anforderungen des Tiering- Algorithmus enorm vereinfachen, wenn quasi die Anwendungen aktiv mitentscheiden würden, was sie bei sich selbst für wichtig halten und was für eher unwichtig

## Response:
8.12.2026, 19:18:44 · gpt-6-thinking

Das ist ein interessanter Richtungswechsel: Statt ausschließlich aus Speicherzugriffen auf die Wichtigkeit von Daten zu schließen, könnten Anwendungen ihre **semantische Bedeutung und Latenzanforderungen** selbst mitteilen. Ich gleiche die Idee mit bestehender Forschung zu Application-Directed Memory Management ab und prüfe besonders, wie man solche Hinweise ohne tiefgreifende Änderungen an jeder Anwendung nutzbar machen könnte.

> **29 Websites durchsucht**
>
> 
>
> 18s nachgedacht

**Ich halte das für eine sehr interessante Erweiterung unseres Forschungsansatzes - möglicherweise sogar für einen der wichtigsten Hebel.** Denn du schlägst damit nicht einfach einen besseren Tiering-Algorithmus vor, sondern eine andere Aufgabenverteilung\:

Der Kernel weiß, **welche Speicherseiten verwendet werden**\. Die Anwendung weiß dagegen, **wofür ihre Daten benötigt werden und welche Konsequenzen ein langsamer Zugriff hätte**\.

Diese Informationen sind nicht identisch.

## 1\. Der entscheidende Unterschied: Zugriffshäufigkeit vs. Bedeutung

Stell dir vier Speicherbereiche einer Anwendung vor\:

| Speicherbereich | Zugriffsmuster | Bedeutung für Tiering |
|--------|--------|--------|
| Aktuell bearbeitete Anfrage | Möglicherweise nur wenige Zugriffe | Extrem latenzkritisch |
| Historischer Analyse-Cache | Gelegentlich große Datenmengen | Meist gut auslagerbar |
| Hintergrundindex | Regelmäßige Zugriffe | Darf eventuell langsamer werden |
| In Kürze benötigte Daten | Aktuell keine Zugriffe | Sollten rechtzeitig im RAM sein |

Ein klassisches Tiering-System kann diese Unterschiede nur indirekt erkennen. Besonders problematisch ist die letzte Kategorie: **Der Speicher ist kalt, wird aber gleich wichtig.**

Deine Idee würde eine zusätzliche Informationsebene einführen: *Application Semantics*\.

Und dazu gibt es bereits bemerkenswert passende Forschungsarbeiten.

## 2\. Die Forschung bestätigt den Ansatz

[![Java Memory Management Objectives Understand how the memory](https://images.openai.com/static-rsc-4/IBBF4LJ7ssjkDLSLRL1b1pm_vf8lnELUOP_J8P8hqmO79h_THZewyreIu2fZ628wQj7sPqmqCD9NFn_cEyRvxNETEYqmEATuv1jOloPitFuxsIFK9EZbHCC6E3Hvkji1LHRqL77jcndUBVUdcOtU_HPpngwfs4hTmcg4Kn7fhCmh-pUbm5teuQUogo1pDR5K?purpose=fullsize)](https://slidetodoc.com/java-memory-management-objectives-understand-how-the-memory/)

**[Eden – NSDI 2025](https://www.usenix.org/conference/nsdi25/presentation/yelam?utm_source=chatgpt.com)**

Besonders nah an deiner Idee: Anwendungen liefern gezielte Hinweise zu ihren Speicherzugriffen. Eden kombiniert diese mit automatischer Speicherverwaltung und erreicht laut den Autoren eine mit stärker integrierten Ansätzen vergleichbare Leistung bei fast 100-mal weniger Codeänderungen. \[[Eden: {Developer-Friendly} {Application-Integrated} Far Memory](https://www.usenix.org/conference/nsdi25/presentation/yelam?utm_source=chatgpt.com); [The parsimonius use of software guards balances their expressive power against their runtime overhead. By capturing most far memory accesses with code annotations, we avoid almost all expensive kernel-mediated page fetches. Moreover, we show that Eden can effectively coalesce related far memory accesses to provide the same type of application-specific optimizations as systems that resort to object-based interfaces, but with significantly less programmer effort. Finally, by employing software guards only where accesses are likely to be remote, Eden minimizes their overhead.](https://www.usenix.org/system/files/nsdi25-yelam.pdf?utm_source=chatgpt.com#page=3)\]

---

[![PPT - MEMORY OPTIMIZATION PowerPoint Presentation, free download - ID:1275910](https://images.openai.com/static-rsc-4/jS3fHPEzVX2TUfXeEvB9pCyBo7_8A6FAIE1W-0HIicr5ZxIMxzLDtoYHv52s0YBPPp4nZAfg_jFanvKlTpE0xN6rxfzWgPuhU7zhoAdRxArTDFkqltvT6y5AmQWQH0NLOFLXt4hVw1pMXBUh1LPf4fv0r-yzV6FLDGbscwWnZGDBBEIt5Zi7sNROsR3TzXpN?purpose=fullsize)](https://www.slideserve.com/Audrey/memory-optimization)

**[OBASE – OSDI 2026](https://www.usenix.org/conference/osdi26/presentation/banakar?utm_source=chatgpt.com)**

Zeigt ein zusätzliches Problem: Wichtige und unwichtige Objekte liegen oft gemeinsam auf derselben Speicherseite. Dann hilft auch die perfekte Empfehlung wenig. Die Anwendung beziehungsweise ihr Allocator muss die Objekte nach Zugriffsmustern gruppieren. \[[{OBASE}: {Object-Based} {Address-Space} Engineering to Improve Memory Tiering](https://www.usenix.org/conference/osdi26/presentation/banakar?utm_source=chatgpt.com); [OBASE: Object-Based Address-Space Engineering to Improve Memory Tiering](https://5ujinkang.github.io/obase/?utm_source=chatgpt.com)\]

---

[![Memory Hierarchy](https://images.openai.com/static-rsc-4/BY6bI1L7sNL6r78YlaXknEJHT-oJuiTbZ4P_wlx_EZnp7beDhk4G9whc0uwHHT7tFXyxNvO6wkoM5MeOXaQPzL5GeDO2SjISmirK7Dc4bNPjC4lwCxsRfzgozvT-WvX2n4UUpRCrVqJ1oF3LOrWTb8fDRKVWepV_5dBxJWA_sqtVMxJluLWNW1Kjck0rnTqZ?purpose=fullsize)](https://runestone.academy/ns/books/published/welcomecs2/computer-architecture_memory-hierarchy.html)

**[M2T – Semantic Data Placement](https://ieeexplore.ieee.org/abstract/document/11168267?utm_source=chatgpt.com)**

Diese Arbeit untersucht ausdrücklich semantische Speicherplatzierung mit einem spezialisierten Allocator. Die Autoren berichten bei einem Key-Value-Store 3,39- bis 4,69-fachen Durchsatz gegenüber untersuchten pagebasierten Tiering-Konfigurationen. Das ist ein Ergebnis für spezifische Workloads, keine allgemeine Leistungsprognose. \[[Improving Performance on Tiered Memory With Semantic Data Placement \| IEEE Journals &amp; Magazine](https://ieeexplore.ieee.org/abstract/document/11168267?utm_source=chatgpt.com)\]

Das ist wichtig: Die Grundidee hat wissenschaftliche Substanz. **Dein spezieller Vorschlag, eine Anwendung durch ein LLM analysieren und daraus automatisch Speicherhinweise erzeugen zu lassen, wäre aber eine zusätzliche Forschungsfrage.**

## 3\. So würde ich deine Idee technisch umsetzen

Konzeptarchitektur: Anwendungshinweise verbessern die Entscheidungen des Controllers, ersetzen aber weder Kernel-Reclaim noch die Laufzeitmessungen.

Ich würde drei Ebenen vorsehen.

**Ebene A - Automatische Analyse vor dem Start**

Ein LLM analysiert den Quellcode, Datenstrukturen und bekannte Nutzungsmuster. Ergänzt durch statische Codeanalyse und Profiling erzeugt es eine Art *Memory Profile* der Anwendung.

Dabei geht es nicht darum, jede Variable zu klassifizieren, sondern größere Speicherklassen, etwa Query-Caches, temporäre Berechnungen, Arbeitspuffer, Indizes oder Hintergrunddaten.

**Ebene B - Aktive Kommunikation zur Laufzeit**

Die Anwendung meldet Ereignisse, die das Tiering-System sonst erst verspätet erkennen würde\:

- „Dieser Bereich wird in den nächsten 200 ms benötigt.“
- „Dieser Cache kann bei Speicherdruck verdrängt werden.“
- „Diese Berechnung ist abgeschlossen; ihre temporären Daten sind nicht mehr nötig.“
- „Dieser Bereich gehört zum aktuellen interaktiven Request und hat ein strenges Latenzbudget.“

**Ebene C - Der Controller entscheidet weiterhin selbst**

Die Anwendung liefert Empfehlungen, keine absoluten Anweisungen. Der Controller berücksichtigt zusätzlich RAM-Kapazität, Speicherdruck, Refaults, tatsächliche Latenzen und die Anforderungen anderer Anwendungen.

Das ist gerade in einer Multi-VM-Umgebung entscheidend: Jede Anwendung würde bevorzugt möglichst viel schnellen RAM behalten.

## 4\. Ein mögliches Application-Memory-Profil

So könnte eine durch LLM und Profiler erstellte Konfiguration aussehen\:

**Beispiel: `memory-profile.yaml`** [Kopieren]

Illustratives Schema - noch keine existierende API

```yaml

application: example-service

regions:
  - id: request-working-set
    priority: critical
    max_extra_latency_ms: 2
    lifetime: request

  - id: historical-cache
    priority: low
    reclaimable: true
    prefetch_hint: on-demand

  - id: background-index
    priority: medium
    reclaimable: true
    max_extra_latency_ms: 100
```

Ein solches Profil wäre allerdings nur dann technisch wirksam, wenn der Controller die Regionen konkreten Speicheradressen, Allocator-Arenen oder cgroups zuordnen kann.

**Genau diese Zuordnung ist die eigentliche technische Schwierigkeit.** Ein LLM kann erkennen, dass ein bestimmter Cache unkritisch ist. Es weiß damit aber noch nicht, auf welchen physischen Speicherseiten dieser Cache zur Laufzeit landet.

OBASE zeigt, warum eine nach Wichtigkeit getrennte Speicherallokation hier besonders wertvoll sein kann. \[[OBASE: Object-Based Address-Space Engineering to Improve Memory Tiering](https://research.google/pubs/obase-object-based-address-space-engineering-to-improve-memory-tiering/?utm_source=chatgpt.com)\]

## 5\. Der LLM-Anteil: vielversprechend, aber nicht ausreichend

Ich würde ein LLM ausdrücklich **nicht** laufend über einzelne Speicherentscheidungen entscheiden lassen. Dafür wären Latenz, Kosten und Unzuverlässigkeit zu hoch.

Seine Rolle läge vielmehr in der Vorbereitung\:

| Aufgabe | LLM geeignet? |
|--------|--------|
| Datenstrukturen semantisch klassifizieren | Sehr gut als Hypothesengenerator |
| Kritische Codepfade erkennen | Mit Profiling und Tests |
| Speicherregionen und Lebensdauer zuordnen | Teilweise, dynamisch verifizieren |
| Instrumentierung oder Allocator-Anpassungen generieren | Ja, mit Code-Review und Tests |
| Jede Speicherseite zur Laufzeit bewerten | Nein |
| Dynamische Hotset-Wechsel erkennen | Besser durch Laufzeittelemetrie |

Der LLM-generierte Vorschlag müsste anhand realer Workloads validiert werden. Sonst besteht die Gefahr, dass aus plausibel klingenden Empfehlungen falsche Performanceannahmen entstehen.

## 6\. Was das für unser Projekt bedeutet

Ich sehe hier drei Ausbaustufen, die man auch getrennt evaluieren kann.

**Stufe 1: Transparentes Tiering**

Unser bisheriger Ansatz mit DAMON, PSI, cgroups und SLA-Regelung. Funktioniert auch mit unveränderten Anwendungen.

---

**Stufe 2: Cooperative Tiering**

Anwendungen können freiwillig Speicherregionen registrieren und Ereignisse oder Prioritäten melden. Besonders interessant für eigene Software, Datenbanken mit Plugins und kontrollierte Runtimes.

---

**Stufe 3: AI-Assisted Application Memory Profiling**

LLM + statische Analyse + dynamisches Profiling erstellen Vorschläge für Stufe 2 und können gegebenenfalls Instrumentierungsänderungen generieren.

Der wissenschaftlich interessante Vergleich wäre dann\:

**Wie viel zusätzliches RAM können wir bei identischem Anwendungss-SLO einsparen, wenn wir dem transparenten Tiering-System semantische Anwendungshinweise geben?**

Damit könnten wir unmittelbar messen, ob diese zusätzlichen Informationen den Aufwand rechtfertigen.

## Meine Einschätzung

Ich würde den Gedanken **als eigenständigen Forschungsstrang in unser Repository aufnehmen**, nicht bloß als kleines Feature des bestehenden Controllers.

Die besonders interessante Kombination wäre\:

**OBASE-artige objektbewusste Speicheranordnung + Eden-artige Anwendungshinweise + unser SLA-geregelter Controller + LLM-gestützte Instrumentierung.**

Das Entscheidende daran ist, dass das Gesamtsystem weiterhin mit unveränderten Anwendungen funktioniert, aber bei kooperierenden Anwendungen wesentlich präzisere Entscheidungen treffen könnte.

Und tatsächlich könnte darin mehr Potenzial stecken, als nur die Heuristiken eines vollständig transparenten Tiering-Systems immer weiter zu verfeinern. Ob der zusätzliche Gewinn groß genug ist, bleibt eine experimentell zu beantwortende Frage.

## Prompt:
8.12.2026, 19:23:55

"Ich würde ein LLM ausdrücklich nicht laufend über einzelne Speicherentscheidungen entscheiden lassen." Das hatte ich auch nicht vor. Es ist, wie du weiter oben geschrieben hast, dass das LLM die Codebasis einer Application zuerst abscannt und dann für die relevanten Teile entscheidet, welche relevant sind normalerweise haben. Wenn diese Teile dann laufen, müssen sie selber aktiv zur Laufzeit diese Signale mitsenden, ohne LLM

## Response:
8.12.2026, 19:24:02 · gpt-6-thinking

Genau. Dann hatte ich deine Idee an dieser Stelle zu weit in Richtung Laufzeit-KI interpretiert.

Du beschreibst im Grunde ein **zweistufiges System aus KI-gestützter Entwicklungszeitanalyse und deterministischer Laufzeitsteuerung**\.

1. **Einmalige Analyse der Anwendung\:** Ein LLM untersucht die Codebasis, erkennt relevante Datenstrukturen, Komponenten und Speicherlebenszyklen und schlägt eine Klassifikation vor.
2. **Automatische Instrumentierung\:** Aus dieser Analyse entstehen konkrete Änderungen im Anwendungscode oder in verwendeten Bibliotheken. Dadurch weiß die Anwendung später selbst, welche Speicherbereiche zu welcher Klasse gehören.
3. **Laufzeitkommunikation ohne LLM\:** Die instrumentierte Anwendung sendet bei definierten Ereignissen Signale an unseren Tiering-Controller.
4. **Speicherentscheidung\:** Der Controller kombiniert diese Signale mit der aktuellen Systemsituation und steuert die vorhandenen Linux-Speichermechanismen.

Das bedeutet: **Das LLM erzeugt die Intelligenz zur Entwicklungszeit; zur Laufzeit bleibt nur eine schlanke, deterministische Schnittstelle übrig.**

## Beispiel: Ein Dokumentenserver

Nehmen wir eine Anwendung, die Dokumente verwaltet und durchsucht.

Das LLM identifiziert bei der Codeanalyse drei relevante Komponenten\:

| Komponente | Erkenntnis aus Codeanalyse | Laufzeitsignal |
|--------|--------|--------|
| Dokumentenindex | Häufig benötigt, aber teilweise rekonstruierbar | `CACHE_RECLAIMABLE` |
| Aktive Dokumentenverarbeitung | Während eines Requests latenzkritisch | `CRITICAL_BEGIN` / `CRITICAL_END` |
| Hintergrund-OCR | Durchsatz wichtiger als kurze Antwortzeit | `BACKGROUND_BEGIN` / `BACKGROUND_END` |

Die Anwendung versendet diese Signale später automatisch. Das LLM wird nicht mehr benötigt.

Und noch wichtiger: Die Signale müssen nicht ständig übertragen werden. Häufig reichen **Zustandswechsel** oder Lebenszyklusereignisse.

## Der technisch entscheidende Punkt

Ich würde die Instrumentierung möglichst nahe an der **Speicherallokation und am Lebenszyklus der Daten** platzieren, nicht einfach an jedem Funktionsaufruf.

Beispielsweise\:

```text
allocate(document_cache, 512 MB)
    → register_region(id, RECLAIMABLE)

request_started()
    → set_priority(active_request, CRITICAL)

request_finished()
    → release_priority(active_request)

cache_invalidated()
    → mark_discardable(document_cache)
```

Der große Vorteil: Die Anwendung muss dem Controller nicht ständig erklären, welche Daten sie besitzt. Sie registriert Speicherbereiche einmal und aktualisiert deren Zustand bei relevanten Ereignissen.

Allerdings brauchen wir dafür eine zuverlässige Verbindung zwischen den logisch identifizierten Datenstrukturen und den tatsächlichen Speicherbereichen. Das könnte über spezielle Allocator-Arenen, Speicherregionen oder gezielte Instrumentierung erfolgen. Ein reines Signal „dieser Funktionsblock ist wichtig“ reicht für pagebasiertes Tiering noch nicht.

## Eine interessante zusätzliche Konsequenz

Damit könnten wir Anwendungen in zwei Kategorien unterstützen\:

- **Unveränderte Anwendungen\:** Unser Tiering verwendet ausschließlich Kernel-Telemetrie.
- **KI-instrumentierte Anwendungen\:** Unser Tiering bekommt zusätzlich semantische Hinweise direkt aus der Anwendung.

Das wäre eine saubere experimentelle Trennung. Wir könnten dieselbe Anwendung einmal ohne und einmal mit Instrumentierung ausführen und den zusätzlichen Speichervorteil bei gleicher Leistung messen.

**Ich würde das als „AI-Assisted Application-Aware Memory Tiering“ bezeichnen.** Die KI ist dabei ein Entwicklungswerkzeug, keine Laufzeitkomponente.

Das eröffnet möglicherweise sogar eine zweite Produktidee: einen Analyzer, der bestehende Anwendungen untersucht und automatisch passende Memory-Hints samt Instrumentierung erzeugt. Der eigentliche Tiering-Controller bleibt davon unabhängig.

## Prompt:
8.12.2026, 19:29:29

Im Endeffekt hast du es selber schon erwähnt. Ich betrachte das Ganze wie eine Art zusätzliche Schnittstelle. Das mit den LLM wäre nur für mich jetzt der logische nächste Ansatz, wo ich selber nicht so viel Aufwand investieren müsste. Natürlich können Softwareentwickler, die ihr Programm selber besonders gut kennen, selber entscheiden, welche Teile sie wie priorisieren möchten, damit die Performance stimmt und trotzdem der RAM-Verbrauch ausgewogen bleibt. Aber der Unterschied ist trotzdem, dass das wirklich aktiv quasi in die Codebasis mit reinkommt. Die Besonderheit wäre wahrscheinlich die, dass man im laufenden Code gar nicht so viel dazupacken müsste. Es muss ja jetzt auch schon eine Schnittstelle geben, mit der entschieden wird, was in den RAM soll. Und neben dieser Schnittstelle wird einfach parallel noch unsere Recommendation-Schnittstelle mit ausgesendet. Das heißt, wenn man einmal je Code-Teil, wo definiert hat, wie der priorisiert werden muss, wäre das dazu implementieren dieser zweiten Recommendation-Schnittstelle für die das Tiering wahrscheinlich relativ einfach, weil sie parallel und losgelöst von den eigentlichen Mechanismen vielleicht mitexistieren kann

## Response:
8.12.2026, 19:29:34 · gpt-6-thinking

Ja, als **zusätzliche, vom eigentlichen Speicherzugriff entkoppelte Schnittstelle** wird die Idee deutlich einfacher. Ich prüfe kurz, welche bestehenden Linux-APIs dieses Prinzip bereits abbilden und wo tatsächlich noch eine Lücke für unsere eigene Schnittstelle wäre.

> **17 Websites durchsucht**
>
> 
>
> 7s nachgedacht

Ja, genau das ist der Punkt. **Du willst keine zweite Speicherverwaltung implementieren, sondern eine zusätzliche Empfehlungsschnittstelle, die parallel zur normalen Speicherverwaltung existiert.**

Und ich glaube, dieser Ansatz ist technisch deutlich schlanker, als es unsere bisherigen Architekturüberlegungen vermuten lassen.

Eine wichtige Unterscheidung gibt es allerdings: Eine Anwendung entscheidet unter Linux normalerweise nicht explizit, wann Daten physisch in den RAM geladen oder wieder ausgelagert werden. Sie fordert über `malloc()`, `mmap()` oder ähnliche Mechanismen Speicher an und greift darauf zu. Der Kernel kümmert sich um die physische Bereitstellung, Page Faults und Reclaim. \[[Page Tables](https://docs.kernel.org/mm/page_tables.html?utm_source=chatgpt.com); [madvise(2)](https://www.man7.org/linux/man-pages/man2/madvise.2.html?utm_source=chatgpt.com)\]

**Aber genau an den Stellen, an denen die Anwendung Speicher anfordert, nutzt und freigibt, können wir unsere zusätzliche Schnittstelle einhängen.**

## 1\. So stelle ich mir deine Schnittstelle vor

```svg
<svg viewBox="0 0 340 275" width="100%" xmlns="http://www.w3.org/2000/svg"><rect x="75" y="8" width="190" height="48" rx="8" fill="#64748b" fill-opacity=".12" stroke="#64748b" /><text x="170" y="28" font-size="13" font-weight="600" text-anchor="middle" fill="currentColor">Anwendungscode</text><text x="170" y="43" font-size="10" text-anchor="middle" fill="currentColor">Speicher anfordern / nutzen</text><path d="M170 56 V71 M170 71 H85 V86 M170 71 H255 V86" fill="none" stroke="#64748b" stroke-width="1.5" /><rect x="8" y="86" width="154" height="57" rx="8" fill="#64748b" fill-opacity=".1" stroke="#64748b" /><text x="85" y="108" text-anchor="middle" font-size="12" font-weight="600" fill="currentColor">Normale API</text><text x="85" y="125" text-anchor="middle" font-size="10" fill="currentColor">malloc / mmap</text><rect x="178" y="86" width="154" height="57" rx="8" fill="#0d9488" fill-opacity=".12" stroke="#0d9488" stroke-width="1.7" /><text x="255" y="108" text-anchor="middle" font-size="12" font-weight="600" fill="currentColor">Recommendation API</text><text x="255" y="125" text-anchor="middle" font-size="10" fill="currentColor">Region / Priorität / Status</text><path d="M85 143 V180 M255 143 V180" stroke="#64748b" stroke-width="1.5" /><rect x="8" y="180" width="154" height="57" rx="8" fill="#64748b" fill-opacity=".12" stroke="#64748b" /><text x="85" y="203" text-anchor="middle" font-size="12" font-weight="600" fill="currentColor">Linux Kernel</text><text x="85" y="220" text-anchor="middle" font-size="10" fill="currentColor">Paging / Reclaim</text><rect x="178" y="180" width="154" height="57" rx="8" fill="#2563eb" fill-opacity=".13" stroke="#3b82f6" /><text x="255" y="203" text-anchor="middle" font-size="12" font-weight="600" fill="currentColor">Tiering Controller</text><text x="255" y="220" text-anchor="middle" font-size="10" fill="currentColor">Policy + Kernel-Telemetrie</text><path d="M178 208 H162" stroke="#64748b" stroke-width="1.5" stroke-dasharray="4 3" /><path d="M169 203 L162 208 L169 213" fill="none" stroke="#64748b" stroke-width="1.5" /><text x="170" y="259" font-size="10" text-anchor="middle" fill="currentColor">Die Empfehlung beeinflusst die Policy, nicht den Speicherzugriff.</text></svg>
```

Der normale Speicherzugriff bleibt vollständig unverändert.

Die Anwendung ergänzt lediglich eine Information wie\:

```c
void *buffer = malloc(size);

// Zusätzliche Schnittstelle
tier_hint(buffer, size, TIER_RECLAIMABLE);
```

Das ist tatsächlich nur ein zusätzlicher Aufruf.

Wenn sich die Bedeutung des Speichers ändert\:

```c
tier_hint(buffer, size, TIER_CRITICAL);
```

Oder wenn der Speicher nicht mehr unmittelbar gebraucht wird\:

```c
tier_hint(buffer, size, TIER_COLD);
```

Die Anwendung bestimmt also nicht, wann eine Page ausgelagert wird. Sie liefert zusätzliche Informationen, die unser Controller verwenden kann.

## 2\. Und dafür existieren bereits passende Grundlagen

Hier wird es interessant: Linux besitzt bereits APIs, die in diese Richtung gehen.

| Bestehende Technik | Was sie ermöglicht |
|--------|--------|
| `madvise()` | Anwendung gibt dem Kernel Hinweise wie `MADV_COLD`, `MADV_WILLNEED` oder `MADV_PAGEOUT` |
| `process_madvise()` | Ein berechtigter externer Prozess kann solche Hinweise für andere Prozesse abgeben |
| `memkind` | Anwendungen können Speicher bereits beim Allokieren einer Speicherklasse zuordnen |
| DAMON/DAMOS | Externe Steuerung anhand beobachteter Speicherzugriffsmuster |

Diese Schnittstellen sind dokumentiert und technisch real. \[[madvise(2)](https://www.man7.org/linux/man-pages/man2/madvise.2.html?utm_source=chatgpt.com); [process\_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html?utm_source=chatgpt.com); [Memkind](https://wlemkows.github.io/memkind/?utm_source=chatgpt.com); [Detailed Usages](https://www.kernel.org/doc/html/v6.0/admin-guide/mm/damon/usage.html?utm_source=chatgpt.com)\]

**Was ich daran besonders interessant finde\:**

Wir müssten möglicherweise nicht einmal eine umfangreiche neue Kernel-Schnittstelle entwickeln.

Unsere Recommendation API könnte zunächst nur eine kleine Userspace-Bibliothek sein, welche die Anwendung mit unserem Controller verbindet.

Der Controller übersetzt die Empfehlungen dann, soweit sinnvoll und unterstützt, in bestehende Linux-Mechanismen.

## 3\. Der eigentliche Vorteil: Wir könnten Empfehlungen standardisieren

Statt Anwendungen direkt `MADV_COLD`, `MADV_PAGEOUT` usw. verwenden zu lassen, würde ich eine abstraktere Schnittstelle definieren.

Zum Beispiel\:

| Empfehlung | Semantische Bedeutung |
|--------|--------|
| `CRITICAL` | Latenzkritisch; möglichst resident halten |
| `ACTIVE` | Normaler Arbeitsbereich |
| `RECLAIMABLE` | Bei Bedarf auslagern |
| `DISCARDABLE` | Inhalt darf unter definierten Bedingungen verworfen werden |
| `PREFETCH` | Wird voraussichtlich bald benötigt |
| `RELEASE` | Empfehlung für diese Region entfernen |

Dabei ist `DISCARDABLE` besonders heikel: Der Controller darf nicht einfach Daten verwerfen, wenn die Anwendung nicht ausdrücklich garantiert, dass sie diese rekonstruieren kann. Eine Priorität ist keine Freigabe zur Datenvernichtung.

Diese Abstraktion hätte einen entscheidenden Vorteil: **Die Anwendung muss die tatsächliche Speicherhierarchie überhaupt nicht kennen.**

Ob das System später DRAM, zswap, NVMe, CXL oder andere Speichertechnologien verwendet, bleibt eine Entscheidung des Controllers.

## 4\. Wie viel Code wäre tatsächlich notwendig?

Ich würde drei Integrationsstufen unterscheiden.

**Minimalintegration\:** Ein Entwickler ergänzt beim Erzeugen großer, zusammenhängender Speicherbereiche einen Recommendation-Aufruf. Für C/C++-Anwendungen kann das tatsächlich sehr wenig Code sein.

**Automatische Instrumentierung\:** Ein LLM ergänzt diese Aufrufe im Quellcode, idealerweise an Allocator- oder Komponenten-Grenzen. Der Entwickler prüft und übernimmt den Patch.

**Tiefere Integration\:** Spezielle Allocator-Arenen trennen beispielsweise latenzkritische Daten von verdrängbaren Caches. Das ist aufwendiger, kann aber entscheidend sein, weil Linux auf Seitenebene arbeitet und nicht einzelne Objekte beliebig voneinander trennen kann.

Bei Anwendungen mit Garbage Collector, etwa Java oder .NET, wird die Zuordnung schwieriger. Objekte können sich bewegen und sich Speicherbereiche teilen. Dort wären Runtime- oder Allocator-Integrationen oft geeigneter als einzelne Pointer-Hints.

## 5\. Ein Aspekt gefällt mir besonders an deinem Ansatz

Du könntest daraus eine **offene, optionale Standardschnittstelle** machen.

Eine Anwendung könnte das Tiering unterstützen, ohne vom Tiering abhängig zu sein. Ist kein Controller vorhanden, sind die Recommendation-Aufrufe einfach wirkungslose No-ops. Die Anwendung funktioniert unverändert weiter.

Das würde die Integrationshürde stark reduzieren.

Man könnte sogar unterschiedliche Implementierungen hinter derselben API anbieten: Unser eigener Controller, eine direkte `madvise()`\-Übersetzung oder später eine andere Memory-Management-Engine.

## Wo ich allerdings noch eine Herausforderung sehe

Die zusätzliche Recommendation selbst ist leichtgewichtig. **Der schwierige Teil bleibt die eindeutige Zuordnung zwischen Anwendungskomponente und physischen beziehungsweise virtuellen Speicherseiten.**

Wenn die Anwendung mit `malloc()` 500 kleine Objekte erzeugt, die über unterschiedliche Pages verteilt sind, genügt es nicht, nur die ganze Komponente als unwichtig zu deklarieren. Kritische und unwichtige Objekte könnten auf denselben Pages liegen.

Deshalb wäre für mich die Architektur\:

**Application Recommendation API + optionale Memory-Arenen + zentraler Tiering-Controller.**

Und dein LLM übernimmt die Arbeit, diese Empfehlungen im Quellcode möglichst automatisiert anzubringen.

Das ist aus meiner Sicht eine sehr schlüssige Erweiterung unseres bisherigen Ansatzes. Vor allem, weil wir die vorhandene transparente Speicherverwaltung damit nicht ersetzen, sondern um Informationen ergänzen, die sie aus reinem Zugriffsverhalten niemals zuverlässig ableiten könnte.

**Ich würde dieses Konzept nicht „AI Memory Tiering“ nennen, sondern „Application-Aware Memory Tiering“ mit einer optionalen KI-gestützten Integrationsmethode.** Damit bleibt die eigentliche technische Idee unabhängig vom LLM.

## Prompt:
8.12.2026, 19:42:36

"eine offene, optionale Standardschnittstelle" Genau so habe ich mir das auch vorgestellt. Und das ist auch das Einzige, was mittelfristig Sinn macht. Man wird jetzt schlecht irgendwelche Anwendungen dazu bringen können, einfach diese Schnittstelle zwangshalber einzubauen. Aber die, die es machen oder vielleicht noch eleganter, wenn man das sogar einfach als Add-on machen könnte, dann haben es die User, vor allem bei Open Source, selber in der Hand, ob sie das schon nutzen wollen oder nicht. Und im Laufe der Zeit, wenn es funktioniert, wird es sich von alleine etablieren. Ich glaube, die meisten Standards, die es heutzutage gibt, haben sich genau über diese Weise etabliert, ohne Zwang, sondern einfach das bessere System gewinnt. Und man kann es leichtgewichtig und niederschwellig dazu basteln oder eben nicht. Und die verschiedenen Abbildungsebenen, die du vorschlägst, ja, von diesen Arenen bis hin zu einfachen LLMs, die das in den Code verankern. Ja, umso besser, ja, wenn man das Ganze von fein bis grob, von harter personenbezogener Arbeit bis zu einfachen LLM-Aufgaben sich im Grunde nach eigenem Anwendungszweck auch einfach aussuchen kann. 
Ich möchte, dass du dieses Thema und diese ganzen Gedanken, die wir dazu jetzt hatten, bitte auch ins Repo mit übernimmst. Ich glaube, dass das ein wesentlicher Punkt ist und deutlich mehr bringt als diese technische Ebene, die wir vorher besprochen haben. Ich würde mich bei der Entwicklung auch eher auf das hier fokussieren und würde dir jetzt im Anschluss nochmal auftragen, eine Deep Research zu genau diesem Thema und diesem Ansatz zu machen

## Response:
8.12.2026, 19:42:40 · gpt-6-thinking

Ich verankere den Ansatz jetzt als neue Hauptausrichtung im Repository: eine offene, optionale Recommendation-API, die Anwendungen schrittweise integrieren können – vom Add-on über LLM-generierte Instrumentierung bis zur gezielten Allocator-Anpassung. Die bisherige Kernel-Tiering-Forschung bleibt als technische Ausführungsebene erhalten, bekommt aber eine nachgeordnete Rolle.

> **Aktualisierte Dokumentation, Evaluierungen, Backlogs und Policy-Inhalte**
>
> 
>
> 1m 34s nachgedacht

**Erledigt. Die neue Ausrichtung ist im GitHub-Repository dokumentiert und committed.**

[Repository linux\_memory\_tearing öffnen](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)

Ich habe drei neue Dokumente erstellt und README, Backlog sowie die bestehende Controller-Architektur angepasst.

## Die drei neuen Dokumente

**[Offene Application Recommendation API](https://github.com/moamarch/linux_memory_tearing/blob/main/architecture/application-recommendation-interface.md?utm_source=chatgpt.com)**

Architektur, API-Semantik, freiwillige Integration, Add-ons, LLM-gestützte Instrumentierung, Memory-Arenen, Sicherheits- und Kompatibilitätsanforderungen.

---

**[Neue Forschungsrichtung](https://github.com/moamarch/linux_memory_tearing/blob/main/research/application-aware-direction.md?utm_source=chatgpt.com)**

Hält die strategische Entscheidung fest: Application-Aware Memory Tiering wird unser primärer Forschungsfokus. Die bisherigen Linux-Mechanismen bilden weiterhin die technische Grundlage.

---

**[Evaluierungsplan](https://github.com/moamarch/linux_memory_tearing/blob/main/experiments/application-hints-evaluation.md?utm_source=chatgpt.com)**

Vergleich zwischen transparentem Tiering, einfachen API-Hints, Add-on-Integration, manueller und LLM-generierter Instrumentierung sowie spezialisierten Memory-Arenen.

## Was ich als Leitprinzip festgehalten habe

**Die Recommendation API ist der eigentliche neue Ansatz.** Sie soll offen, optional, möglichst leichtgewichtig und unabhängig von der zugrunde liegenden Speichertechnologie sein.

Anwendungen können selbst entscheiden, wie sie teilnehmen: mit wenigen zusätzlichen Codezeilen, über ein Add-on, durch ein LLM-generiertes und geprüftes Code-Patch oder durch eine tiefere Runtime-Integration.

Der Tiering-Controller bleibt auch ohne diese Schnittstelle voll funktionsfähig.

Ich habe zudem die offenen Fragen für die angekündigte Deep Research vorbereitet - insbesondere zu bereits existierenden APIs, Plugin-Integrationen, Memory-Allocators und der Frage, wie eine solche Schnittstelle tatsächlich breite Akzeptanz finden könnte.

**Verifiziert\:** Das Repository enthält jetzt 30 Dateien. Die drei neuen Dokumente sind auf GitHub vorhanden.

## Prompt:
8.12.2026, 19:44:41

Vielleicht noch zur Deep Research, besonders wichtig wäre mir hier herauszufinden, welche Standardwege es für diese api unter Linux schon gibt. Und ich sage einmal die extremste Ausbaustufe wäre, dass ich eigentlich auf meinem normalen produktiven Ubuntu das testen kann mit Anwendungen, die es wirklich gibt, indem ich einfach die Anwendung ein zweites Mal mit dieser Engine betreibe und dann Workloads nochmal teste. Das heißt Dinge, wo mir möglichst wenig Betriebssystem oder Kernel selber herumfingern müssen, sondern wirklich diese eBPF einfach als Add-on dazupacken können. Das wäre, glaube ich, interessant. Wie leicht man da wirklich bei Linux schon andocken kann

## Response:
8.12.2026, 19:44:45 · gpt-6-thinking

Ich nehme das als zentrale Vorgabe für die nächste Deep Research: **Stock Ubuntu, unveränderter Kernel, möglichst kein Eingriff in Anwendungen und ein optional zuschaltbares Add-on.** Ich prüfe dazu die vorhandenen Linux-Andockpunkte – insbesondere eBPF, cgroups, DAMON, `madvise` und `process_madvise` – und ergänze den Forschungsauftrag im Repository.

> **24 Websites durchsucht**
>
> 
>
> **Erstellte und verifizierte einen Ubuntu-eBPF-Forschungsbericht**
>
> 
>
> 41s nachgedacht

Das ist eine wichtige Präzisierung. **Die entscheidende Forschungsfrage ist nicht nur, ob Application-Aware Tiering funktioniert, sondern ob wir es auf einem unveränderten Ubuntu als zuschaltbares Add-on betreiben können.**

Die ersten überprüften Linux-Schnittstellen sehen dafür durchaus vielversprechend aus\:

| Schnittstelle | Was sie uns bringt | Einschränkung |
|--------|--------|--------|
| **eBPF / uprobes** | Laufende Anwendungen beobachten und relevante Funktionen oder Allokationen instrumentieren | Kennt die semantische Bedeutung der Daten nicht automatisch |
| **DAMON / DAMOS** | Speicherzugriffsmuster beobachten und Reclaim steuern | Granularität und Aktionen hängen vom Kernel ab |
| **cgroups v2** | Einzelne Prozesse beziehungsweise Anwendungen hinsichtlich ihres Speicherverbrauchs steuern | Keine semantische Zuordnung einzelner Datenstrukturen |
| **`process_madvise()`** | Von außen Speicherhinweise für einen anderen Prozess geben | Benötigt entsprechende Berechtigungen und bekannte Adressbereiche |

Diese Möglichkeiten existieren bereits im Linux-Umfeld. \[[libbpf Overview](https://www.kernel.org/doc/html/v6.15/bpf/libbpf/libbpf_overview.html?utm_source=chatgpt.com); [Detailed Usages](https://kernel.org/doc/html/v6.6/admin-guide/mm/damon/usage.html?utm_source=chatgpt.com); [Ubuntu Manpage: process\_madvise - give advice about use of memory to a process](https://manpages.ubuntu.com/manpages/noble/man2/process_madvise.2.html?utm_source=chatgpt.com)\]

Ein wichtiger Vorbehalt: **eBPF ist ein sehr guter Andockpunkt für Beobachtung und Instrumentierung, aber noch keine universelle Schnittstelle zur beliebigen Steuerung der Linux-Speicherverwaltung.** Genau solche zusätzlichen Reclaim-Hooks wurden 2026 als Kernel-RFC diskutiert; für unseren Ansatz dürfen wir deren Verfügbarkeit nicht voraussetzen. \[[\[RFC PATCH bpf-next v7 00/11\] mm: BPF struct\_ops for dynamic memory protection and async reclaim](https://mail-archive.com/linux-kernel%40vger.kernel.org/msg2632773.html?utm_source=chatgpt.com)\]

Deshalb würde ich als bevorzugte Architektur untersuchen\:

**eBPF für Beobachtung und optionales Andocken an Anwendungen, Userspace für unsere Policy und vorhandene Linux-APIs für die tatsächlichen Speichermaßnahmen.**

Und als Zieltest: dieselbe reale Open-Source-Anwendung unter Ubuntu zweimal betreiben, einmal unverändert und einmal mit zugeschaltetem Tiering-Add-on, bei gleichen Workloads und identischen Ressourcenbudgets.

## Im Repository ergänzt

Ich habe deine Anforderungen als eigenen, priorisierten Forschungsauftrag dokumentiert und den GitHub-Commit überprüft\:

**[Stock Ubuntu &amp; eBPF Add-on – Forschungsauftrag](https://github.com/moamarch/linux_memory_tearing/blob/main/research/stock-ubuntu-ebpf-addon-research-brief.md?utm_source=chatgpt.com)**

Darin sind besonders folgende Fragen festgehalten\:

- Welche Schnittstellen funktionieren bereits auf Ubuntu-LTS-Kerneln ohne Patches?
- Wie weit kommen wir mit eBPF, uprobes, DAMON, cgroups und `process_madvise()`?
- Können wir bestehende Open-Source-Anwendungen ohne Änderung ihres Kerncodes integrieren?
- Welche Erweiterungen wären über Plugins, Allocator-Wrapper oder optionale SDKs möglich?
- Wie aufwendig ist die Installation, und welche Berechtigungen benötigen wir tatsächlich?
- Wie testen wir eine Anwendung mit und ohne Engine unter identischen Bedingungen?

**Das konkrete Ziel für die nächste Deep Research lautet damit\:**

Eine realistisch installierbare, abschaltbare Tiering-Erweiterung für Standard-Ubuntu, zunächst ohne Kernel- oder Anwendungspatches - einschließlich der ehrlichen Grenzen dieses Ansatzes.

Der erste Test sollte auf einer isolierten Anwendung laufen, nicht mit aggressiven Speichereingriffen in deine produktiven Dienste.

Die detaillierte Deep Research dazu ist noch nicht gestartet. Der Forschungsauftrag ist aber jetzt im Repository vorbereitet.

## Prompt:
8.12.2026, 19:46:39

@Deep Research  starte die deepresearch dazu. Diese soll generell Recommendation Tiering umfassen und insbesondere eben diese Idee der API und wie man die unter einem Standard Linux umsetzen könnte. Wobei ich mich nicht nur auf Standard Linux versteifen würde, also kleine Anpassungen, Erweiterungen und so weiter sind natürlich denkbar. Genau diese Grenze wollen wir ja herausfinden. Wie viel geht schon im Standard und wie viel wäre erweiterbar?

## Response:
8.12.2026, 19:47:08 · gpt-6-2-instant

> **Startete quellenkritische Forschung zu semantischem Memory-Tiering**
>
> 
>
> 34s nachgedacht

**Die Deep Research wurde gestartet.** Ich habe unsere bisherigen Überlegungen und deine Präzisierung in den Forschungsauftrag übernommen.

Der Forschungsplan wird dir direkt in Deep Research angezeigt und kann dort bei Bedarf noch angepasst werden.

# Recommendation-basiertes Application-Aware Memory Tiering unter Linux

Stand: **8. Dezember 2026**. Gegenstand dieser Recherche ist nicht ein weiterer transparenter „Hot/Cold“-Heuristik-Algorithmus, sondern eine **offene, optionale Recommendation-Schicht zwischen Anwendung und Memory-Management-Policy**. Die Anwendung darf semantisches Wissen über ihre Daten liefern; der Controller behält die globale Entscheidungshoheit. Das entspricht der inzwischen im Projekt formulierten Richtung: unveränderte Anwendungen funktionieren weiterhin, kooperierende Anwendungen können zusätzliche Informationen liefern, und eine LLM-Analyse wäre lediglich eine mögliche Methode zur einmaligen Instrumentierung des Codes, nicht Bestandteil des Laufzeitpfads. [^1]

Das wichtigste Ergebnis der Recherche ist überraschend günstig: **Ein sinnvoller erster Prototyp lässt sich bereits auf einem unveränderten aktuellen Ubuntu-Kernel bauen.** Linux stellt heute fast alle Bausteine bereit, aber nicht in Form einer einzigen semantischen API. Was fehlt, ist vor allem eine dauerhafte, feingranulare, unverbindliche **per-region residency/reclaim priority**, die Anwendungen ausdrücken können und die der Kernel bei globalem Reclaim automatisch berücksichtigt. Genau diese Lücke macht eine Recommendation-API interessant. eBPF ist dabei sehr nützlich, aber nicht als eigentliche Tiering-API: Auf Stock Linux eignet es sich hervorragend zum Beobachten, zum Ableiten von Regionen aus bestehenden Binärprogrammen und zum Adaptieren alter Anwendungen; die eigentliche Aktuation sollte zunächst über vorhandene Userspace- und Kernel-ABIs wie `process_madvise()`, DAMON/DAMOS und cgroup v2 erfolgen. [^2]

## Kernergebnis und Neuheitsgrad

Die Grundidee „eine Anwendung kennt ihre Daten besser als ein allgemeiner OS-Algorithmus“ ist **nicht neu**. Bereits ältere Arbeiten zu compiler- und application-directed I/O ließen Programme zukünftige Zugriffe ankündigen oder Daten explizit freigeben; Linux und POSIX besitzen seit Langem advisory Interfaces wie `madvise()` und `posix_fadvise()`. Neuere Systeme wie AIFM, Eden, ExtMem und OBASE zeigen erneut, dass semantisches Wissen der Anwendung bei Speicherplatzierung und Reclaim wertvoll sein kann. [^3]

**Die konkrete Kombination dieses Projekts scheint hingegen nicht bereits als allgemeiner Linux-Standard vorhanden zu sein.** Die untersuchten Systeme lösen jeweils Teilprobleme: AIFM integriert Far Memory tief in C++-Anwendungen; Eden verwendet gezielte Software-Hints für Far Memory; OBASE reorganisiert Objekte nach Hotness; DAMON ermittelt Zugriffsmuster ohne Anwendungssemantik; TMO/Senpai steuern Speicher transparent über Drucksignale; PageFlex delegiert Paging-Policy über neue Kernel-eBPF-Hooks; ExtMem schafft einen erweiterbaren Userspace-Pager. Keines dieser Systeme stellt nach den überprüften Quellen eine hardwareunabhängige, freiwillige Recommendation-ABI bereit, die gleichzeitig als no-op verwendbar ist, vorhandene Linux-Mechanismen als Backend benutzt und von manueller Annotation bis zu externem Add-on und automatischer Codeinstrumentierung dieselbe Semantik trägt. Das ist eine **Synthese aus den Quellen, keine Prioritäts- oder Patentprüfung**. [^4]

Ein wichtiger historischer Befund spricht sogar für diese Trennung von **Semantik** und **Mechanismus**. Untersuchungen zu application-directed prefetching nutzten bereits `posix_fadvise()`, stellten aber fest, dass die vorhandenen Linux-Hinweise für feinere Priorisierung und Reordering nicht immer ausreichten und Kerneländerungen nötig wurden. Das ist für unser Vorhaben wichtiger als ein einzelner positiver Benchmark: Linux hat seit Langem advisory APIs, aber deren Semantik ist häufig an einen konkreten Mechanismus gekoppelt und zu schwach, um eine allgemeine Speicherpriorität auszudrücken. [^5]

Eine weitere relevante Erkenntnis liefert OBASE: Selbst wenn ein Controller perfekt weiß, welches **Objekt** heiß oder kalt ist, operiert Linux beim Reclaim typischerweise auf Pages. OBASE berichtet für untersuchte Google-Workloads eine erhebliche „hotness fragmentation“, bei der heiße und kalte Objekte auf denselben Pages liegen; seine Compiler-/Runtime-Technik gruppiert Objekte deshalb anders und berichtet in den evaluierten Workloads eine bessere Page-Auslastung und teilweise deutliche Footprint-Reduktionen. Das ist kein allgemeiner Leistungsnachweis für unser System, aber ein starker Hinweis darauf, warum eine Recommendation-API von einer optionalen Arena-/Allocator-Ebene profitieren kann. [^6]

Eden ist besonders nah an einem Teil unserer These. Die Autoren untersuchten viele Speicherfehler in Anwendungen und fanden, dass ein großer Anteil der Faults an relativ wenigen Code-Stellen entsteht. Eden lässt solche Stellen durch leichte Hints unterstützen und berichtet in seiner Far-Memory-Evaluation höhere Performance als Fastswap sowie eine mit AIFM vergleichbare Leistung bei deutlich weniger Codeänderungen. Diese Zahlen gelten für die untersuchten Workloads und das Eden-System; sie sind keine Prognose für DRAM+zswap+NVMe. [^4]

Die stärkste Gegenposition zur Notwendigkeit von Anwendungshinweisen ist ebenfalls ernst zu nehmen: Transparente Verfahren werden besser. TMO zeigte bei Meta, dass PSI-/Reclaim-basierte Mechanismen ohne Anwendungswissen in den untersuchten Produktionsumgebungen relevante Speicherersparnisse erzielen konnten; DAMON bietet inzwischen einen stabilen Userspace-Kontrollpfad für access-aware operations; MGLRU verbessert die generische Reclaim-Entscheidung und stellt sogar Working-Set-Information sowie experimentelle/proaktive Reclaim-Mechanismen bereit. Eine Recommendation-API muss deshalb **nicht gegen schlechtes Default-Linux gewinnen**, sondern gegen eine starke transparente Baseline. [^7]

Damit ergibt sich als eigentliche Forschungsfrage:

> **Wie viel zusätzliche DRAM-Effizienz lässt sich bei gleichem SLO erzielen, wenn ein bereits guter transparenter Linux-Memory-Manager zusätzlich semantische, unverbindliche Informationen der Anwendung erhält?**

Die Innovation wäre damit weniger „ein neuer Swap-Algorithmus“ als eine **Interoperabilitätsschicht für semantische Memory-Intent-Information**.

### Literatur- und OSS-Matrix

| System / Arbeit | Ansatz | App-Wissen | Stock-Kernel? | Relevanz für dieses Projekt |
|---|---|---:|---:|---|
| POSIX/Linux `madvise`, `fadvise` | Advisory hints für Pages/File-I/O | ja | ja | Historische API-Basis; Semantik aber mechaniknah und begrenzt. [^8] |
| Compiler-directed I/O Prefetch/Release, OSDI ’96 | Compiler kennt zukünftige Zugriffe | ja | Forschungsarbeit | Früher Beleg für Semantik, die OS allein schwer erkennt. [^3] |
| Application-controlled physical memory, OSDI 2000 | App kooperiert bei Prefetch/Release | ja | Forschungs-OS | Sehr früher Cooperative-Memory-Vorläufer. [^9] |
| AIFM, OSDI ’20 | Object-/Pointer-basierte Far-Memory-API | stark | nein/integriert | Zeigt maximale App-Integration, aber hohe Adoptionskosten. [^10] |
| TMO, ASPLOS ’22 | PSI-/Reclaim-gesteuerte transparente Offloads | nein | Linux-orientiert | Starke transparente Baseline. [^7] |
| Senpai | PSI + cgroup-v2 Working-Set-Steuerung | nein | ja | Praktischer Userspace-Controller-Referenzpunkt; GPLv2. [^11] |
| ExtMem, ATC ’24 | Application-aware Userspace-VM | optional | kleiner Custom-Kernel | Zeigt, wie weit Userspace kommt und wo Kernel-Unterstützung nötig wird. [^12] |
| Eden, NSDI ’25 | gezielte Software-Hints für Far Memory | ja | spezieller Stack | Sehr nahe an „wenige semantische Hooks statt Vollintegration“. [^4] |
| PageFlex, ATC ’25 | eBPF-programmierbare Paging-Policy | Policy, nicht primär App-Semantik | nein | Belegt Attraktivität von eBPF, benötigt aber Kernel-Infrastruktur. [^13] |
| OBASE, OSDI ’26 | object-aware address-space engineering | stark | Runtime/Compiler | Löst Hot/Cold-Mischung innerhalb von Pages. [^6] |
| M2T | semantische Datenplatzierung über Allocator | stark | workloadabhängig | Zeigt Nutzen semantischer Objektgruppierung; berichtete Werte sind workload-spezifisch. [^14] |
| DAMON/DAMOS + DAMO | Zugriffserkennung und access-aware Aktionen | nein | ja, bei Kernel-Support | Sehr guter Backend-/Baseline-Kandidat. [^15] |
| MGLRU | generischer generationenbasierter Reclaim | nein | mainline | Starke transparente Baseline und Working-Set-Signal. [^16] |
| UMF | Allocator-/Memory-Pool-Abstraktionen | explizit | Userspace | Möglicher moderner Baustein für optionale Arenen; hardware-/providerorientiert, nicht unsere Recommendation-Semantik. [^17] |

**Neuheitsbewertung:** Eine komplett neue Kernel-API zu erfinden wäre verfrüht. Vielversprechender ist zunächst eine **Userspace-Semantik über bestehenden Linux-Mechanismen**, mit klarer Trennung zwischen offenem Recommendation-Protokoll und austauschbaren Aktuatoren. Erst die Experimente sollten zeigen, welche Information Linux tatsächlich nicht ausdrücken kann und welche minimale Kernel-Erweiterung dafür gerechtfertigt wäre.

## Linux- und Ubuntu-Machbarkeit

Für den gewünschten „ganz normalen Ubuntu“-Versuch ist die Ausgangslage Ende 2026 gut. Ubuntu 24.04 LTS verwendet als ursprünglichen GA-Kernel 6.8; der 24.04.5-HWE-Stack liegt bei Kernel 7.0. Ubuntu 26.04 LTS wurde mit 7.0 veröffentlicht. Canonicals aktuelle Lifecycle- und Livepatch-Dokumentation bestätigt diese Kernelstände. Das bedeutet aber nicht, dass jede Kernel-Konfiguration und jeder Flavor dieselben MM-/BPF-Optionen besitzt; ein PoC sollte die laufende Maschine immer direkt prüfen statt Features allein aus der Versionsnummer abzuleiten. [^18]

Die zentrale technische Trennung lautet:

| Ebene | Stock Linux heute | Bewertung |
|---|---|---|
| **Beobachtung** | PSI, cgroup-Statistiken, DAMON, MGLRU-Daten, eBPF/tracepoints/uprobes | sehr gut |
| **Semantische Hint-Erfassung** | eigene SDK/API, USDT, uprobes bestehender App-Funktionen, Allocator-Wrapper | gut |
| **Adress-/Region-Mapping** | App registriert Pointer+Länge; extern über uprobes/Allocator-Hooks ableitbar | möglich, aber schwierigster Stock-Teil |
| **Grobe Aktuation pro Anwendung** | cgroup v2 `memory.high`, `memory.low`, `memory.reclaim`, Swap-Steuerung | sehr gut |
| **Negative Priorität pro Region** | `madvise/process_madvise(MADV_COLD/PAGEOUT)` | gut |
| **Baldiger Bedarf pro Region** | `MADV_WILLNEED`, ggf. Populate-Mechanismen | brauchbar |
| **Persistente positive Priorität pro Region** | keine allgemeine advisory Prioritäts-ABI | **wesentliche Lücke** |
| **Direkte programmierbare MM-Policy in eBPF** | nur begrenzt; relevante MM-`struct_ops`/Reclaim-Hooks noch Patch-/RFC-Arbeit | **nicht als Stock-Funktion voraussetzen** |

### Beobachtung: bereits sehr weitgehend vorhanden

Linux uprobes können Ereignisse an Funktionen in Userspace-Binaries anhängen. libbpf stellt dafür uprobe-, uretprobe- und USDT-Attach-Funktionen bereit; CO-RE kombiniert BTF, Compiler und libbpf zur Portabilität von BPF-Programmen über Kernelversionen hinweg; BPF ring buffers bieten einen effizienten Transport von Ereignissen Richtung Userspace. Damit kann ein Add-on zum Beispiel `malloc`, `free`, anwendungsspezifische Cache-Funktionen oder Runtime-Allocator beobachten, ohne die Anwendung neu zu kompilieren, sofern die relevanten Funktionen zuverlässig identifizierbar sind. [^19]

Dabei darf man eBPF nicht überschätzen. Ein uprobe an `cache_insert()` weiß nur dann, dass Argument 2 ein verdrängbarer 8-MiB-Bereich ist, wenn ein Adapter die konkrete ABI dieser Anwendungs-/Build-Version kennt. ASLR ist lösbar, weil uprobes ELF-/Datei-Offsets bzw. Symbole verwenden können; **semantische Bedeutung entsteht dadurch aber nicht automatisch**. Eine freiwillige native Recommendation-API oder USDT-Probe ist stabiler als Reverse Engineering eines beliebigen Binaries. [^19]

PSI ergänzt diese semantischen Ereignisse um die globale Realität: PSI misst Zeitverluste durch CPU-, Memory- und I/O-Contention und eignet sich deshalb als Feedbacksignal für den Controller. cgroup v2 liefert dazu pro Workload Verbrauch, Limits, Reclaim- und Eventinformationen. Senpai demonstriert genau die Grundidee eines Userspace-Reglers auf Basis von PSI und cgroup-v2-Memory-Control. [^20]

DAMON ist für die zweite Wahrheitsebene besonders interessant: Die Anwendung kann behaupten, ein Bereich sei kalt oder bald wichtig; DAMON kann unabhängig davon beobachten, wie er tatsächlich benutzt wird. DAMOS kann auf erkannten Regionen Aktionen anwenden und bietet Quoten, Gewichte und Goals über das sysfs-ABI. Damit kann der Controller Vertrauen in Hints lernen oder falsche Hints begrenzen, statt sie blind zu befolgen. [^21]

### Aktuation: Stock Linux kann mehr, als zunächst zu erwarten war

`madvise()` besitzt mit `MADV_COLD` und `MADV_PAGEOUT` seit Linux 5.4 bereits zwei sehr passende Mechanismen. `MADV_COLD` macht Pages zu attraktiveren Reclaim-Kandidaten; `MADV_PAGEOUT` fordert Reclaim/Pageout für den angegebenen Bereich an. `MADV_WILLNEED` signalisiert voraussichtlichen zukünftigen Zugriff. Diese Mechanismen wirken auf ganze Pages und sind Empfehlungen bzw. Reclaim-Aktionen, keine harte „Tier 0/Tier 1“-Platzierungsgarantie. [^8]

Noch wichtiger für den Add-on-Fall ist `process_madvise()`: Ein externer Prozess kann geeignete Advice-Operationen auf den Address Space eines anderen Prozesses anwenden. Für den Zugriff auf einen anderen Prozess gelten ptrace-Zugriffsprüfungen; zusätzlich verlangt die aktuelle Linux-Manpage für diese Anwendung `CAP_SYS_NICE`. Mit `pidfd_open()` lässt sich die Zielprozessidentität robuster behandeln als mit einer nackten PID. Damit existiert bereits ein Stock-Linux-Pfad **Controller → fremder Prozess → konkrete virtuelle Region**, ohne In-Process-Agent. [^2]

cgroup v2 ergänzt die feingranulare Regionsebene um die globale Budgetebene. `memory.low` ist eine Best-Effort-Reclaim-Protection, `memory.min` eine stärkere Schutzgrenze, `memory.high` übt Reclaim-Druck aus und throttelt bei Überschreitung, und `memory.reclaim` kann proaktiv Reclaim für die Ziel-cgroup anstoßen. Gerade `memory.high` ist ausdrücklich für kontrollierten Druck geeignet, ohne unmittelbar die harte OOM-Semantik von `memory.max` zu besitzen. [^22]

Das ergibt bereits eine brauchbare Hierarchie:

```text
Application hint: "cold/reclaimable"
        ↓
Region bekannt?
   ja → process_madvise(MADV_COLD / MADV_PAGEOUT)
   nein → nur grobe cgroup-Policy

Application hint: "critical"
        ↓
Controller erhöht globales Budget / memory.low
        +
vermeidet aktives Pageout für diese Region
        +
beobachtet DAMON/PSI/SLO
```

Der entscheidende asymmetrische Punkt ist: **Linux besitzt bessere APIs für „diesen Bereich darfst du eher loswerden“ als für „diesen Bereich sollst du gegenüber anderen Bereichen bevorzugt resident halten“.** `mlock()` wäre dafür zu stark und semantisch falsch; es ist keine abgestufte Tiering-Empfehlung. `memory.low/min` schützen auf cgroup-Ebene, nicht beliebige Subregionen innerhalb eines Prozesses. Genau hier liegt der stärkste Kandidat für eine spätere minimale Kernel-Erweiterung. [^22]

`MADV_FREE` und `MADV_DONTNEED` dürfen dabei **niemals** einfach aus einer niedrigen Priorität abgeleitet werden. `MADV_FREE` erlaubt Linux, Inhalte später zu verwerfen; `MADV_DONTNEED` kann die sichtbare Semantik privater anonymer Mappings verändern. Ein „reclaimable“-Hint ist daher etwas völlig anderes als ein **Discard-Vertrag**. Die API sollte diese beiden Bedeutungen strikt trennen. [^8]

Für File-Backed-Caches existiert parallel `posix_fadvise()`: `WILLNEED`, `DONTNEED`, `SEQUENTIAL`, `RANDOM` und – auf modernen Linux-Versionen wieder wirksam – `NOREUSE` beeinflussen Page-Cache-/Readahead-Verhalten. Das ist ein gutes Beispiel dafür, warum der Recommendation-Standard nicht direkt „madvise-Befehle“ spiegeln sollte: dieselbe semantische Aussage kann für anonyme Pages, mmap-Dateien und explizites File-I/O verschiedene Aktuatoren benötigen. [^23]

### MGLRU, zswap und gewöhnliche Hardware

MGLRU ist eine starke Stock-Baseline. Der Kernel dokumentiert dafür stabile Controls unter `/sys/kernel/mm/lru_gen/`; die Debug-/Experimentalschnittstelle kann Working-Set-Generationen anzeigen und kalte Generationen pro memcg proaktiv reclaimen. Entscheidend ist, die tatsächliche Maschine zu prüfen, weil Kernel-Flavor und Konfiguration relevant sind. [^16]

zswap passt sehr gut zur gewünschten DRAM+NVMe-Hardware: Es ist ein komprimierter RAM-Cache vor dem eigentlichen Swap-Device und tauscht CPU-Arbeit gegen potenziell weniger bzw. schnellere Swap-I/O. Aktuelle Kernel-Dokumentation beschreibt zudem cgroup-bezogene zswap-Writeback-Steuerung und einen optionalen Shrinker für kalte zswap-Inhalte. Damit lässt sich ein sinnvoller mehrstufiger Pfad **DRAM → komprimiertes zswap → NVMe-Swap** testen, ohne CXL oder RDMA vorauszusetzen. [^24]

### eBPF: hervorragende Adapterebene, noch kein allgemeiner MM-Aktuator

PageFlex zeigt, wie attraktiv tieferes eBPF-Memory-Policy-Programming wäre: Policies reagieren direkt auf Paging-Ereignisse und können Kernelzustand verwenden. PageFlex ist aber gerade **kein Beweis, dass Stock Linux das heute vollständig kann**. Das System kombiniert Kerneländerungen, Userspace-Agent und eBPF-Programme; seine zusätzlichen Page-Events/Hooks sind Teil der Forschungsinfrastruktur. [^13]

Auch die Upstream-Diskussion bestätigt diese Grenze. Im Laufe von 2026 wurden BPF-`struct_ops` für dynamischen Memory-Schutz/Reclaim und separate BPF-getriebene proaktive memcg-Reclaim-Hooks vorgeschlagen. Die recherchierten Patchsets waren als RFC bzw. Patch-Serie im Umlauf; die LSFMM+BPF-Berichterstattung hielt fest, dass entsprechende allgemeine BPF-Memory-Management-Ansätze zu diesem Zeitpunkt noch nicht mainline waren. Deshalb darf ein PoC auf Ubuntu 7.0 diese Interfaces nicht voraussetzen. [^25]

Das ist zugleich ein guter Hinweis für eine spätere Upstream-Richtung: Falls der Userspace-Prototyp zeigt, dass `process_madvise()`/sysfs-Feedback zu teuer oder zu unpräzise ist, wäre ein kleiner allgemeiner MM-Hook wesentlich überzeugender als ein eigener Kernel-Fork.

### Ubuntu-Berechtigungen und Produktionsrealität

Ein Add-on mit eBPF sollte auf Ubuntu praktisch als **privilegierter System-Agent** gedacht werden. Ubuntu aktiviert seit 20.04 Kernel Lockdown im Integrity-Modus in Verbindung mit UEFI Secure Boot; unprivilegiertes BPF ist in Ubuntu bewusst stark eingeschränkt. Welche Attach-Arten auf einem konkreten System funktionieren, muss daher zur Laufzeit geprüft werden. [^26]

Das ist kein Showstopper: Ein Memory-Tiering-Daemon, der fremde Prozesse per `process_madvise()` beeinflusst und cgroups konfiguriert, ist ohnehin sicherheitsrelevant. Die bessere Architektur ist daher nicht „jede App darf privilegiertes eBPF laden“, sondern **ein vertrauenswürdiger Controller mit klar begrenzter IPC-API**, während normale Apps nur Hints senden.

### Capability-Matrix für einen Ubuntu-PoC

| Fähigkeit | Ubuntu 24.04 GA 6.8 | 24.04.5 HWE / 26.04 7.0 | Kerneländerung nötig? | PoC-Eignung |
|---|---:|---:|---:|---|
| cgroup v2 Memory Controller | ja | ja | nein | sehr hoch |
| PSI | ja | ja | nein | sehr hoch |
| `MADV_COLD/PAGEOUT` | ja | ja | nein | sehr hoch |
| `process_madvise()` | ja | ja | nein | sehr hoch |
| uprobes/uretprobes | ja, bei Config/Berechtigung | ja, bei Config/Berechtigung | nein | hoch |
| BTF/CO-RE | typischer moderner Ubuntu-Pfad, prüfen | typischer moderner Ubuntu-Pfad, prüfen | nein | hoch |
| DAMON/DAMOS sysfs | kernel-/configabhängig, prüfen | kernel-/configabhängig, prüfen | nein, wenn aktiviert | hoch |
| MGLRU | kernel-/configabhängig, prüfen | kernel-/configabhängig, prüfen | nein, wenn aktiviert | hoch |
| zswap | configabhängig, prüfen | configabhängig, prüfen | nein | hoch |
| Persistente per-region „protect priority“ | nein | nein | **ja bzw. neue ABI** | spätere Erweiterung |
| PageFlex-artige BPF-Paging-Hooks | nicht Stock | nicht als Stock voraussetzen | **ja** | Forschungsstufe |
| Voller Userspace-Pager via userfaultfd | vorhanden, privilegien-/policyabhängig | vorhanden | nein, aber invasiv | nicht für ersten PoC |

Der richtige Installationsstil ist deshalb **Feature Detection statt Kernel-Version-Guessing**. Canonical dokumentiert, dass die tatsächlich gebaute Kernelkonfiguration flavorabhängig ist. [^27]

Ein erster Diagnoseblock könnte beispielsweise nur lesen:

```bash
uname -a
stat -fc %T /sys/fs/cgroup

grep -E 'CONFIG_(BPF|BTF|UPROBE|DAMON|LRU_GEN|ZSWAP)=' \
  /boot/config-$(uname -r)

test -r /sys/kernel/btf/vmlinux && echo "BTF: yes"
test -e /sys/kernel/mm/lru_gen/enabled &&
  cat /sys/kernel/mm/lru_gen/enabled

find /sys/kernel/mm/damon -maxdepth 3 -type f 2>/dev/null | head
cat /sys/module/zswap/parameters/enabled 2>/dev/null
sysctl kernel.unprivileged_bpf_disabled
cat /sys/kernel/security/lockdown 2>/dev/null
```

Damit kann ein Installer ein Capability-Profil erzeugen und automatisch den jeweils stärksten verfügbaren Backend-Pfad wählen, statt einen bestimmten Ubuntu-Kernel hart vorauszusetzen.

## Architektur einer offenen Recommendation-API

Die Recherche spricht klar dafür, **die API nicht als eBPF-API und nicht als `madvise()`-Wrapper zu definieren**. Beide sind Implementierungsmechanismen. Die öffentliche API sollte ausdrücken, *was die Anwendung weiß*, nicht *was Linux damit tun soll*.

Ein sinnvoller Datenfluss wäre:

```text
          freiwillige Anwendung
                   │
        Recommendation SDK / USDT
                   │
                   ├───────────────┐
                   │               │
          Region Registry      State Events
                   │               │
                   └──────┬────────┘
                          ▼
                   Policy Controller
          ┌───────────────┼────────────────┐
          ▼               ▼                ▼
      DAMON/MGLRU        PSI/cgroup       SLO/Refaults
          │               │                │
          └───────────────┼────────────────┘
                          ▼
                      Arbitration
                          │
        ┌─────────────────┼─────────────────┐
        ▼                 ▼                 ▼
 process_madvise       cgroup v2        DAMOS / fadvise
 COLD/PAGEOUT/         high/low/        / future backend
 WILLNEED              reclaim
```

Die Anwendung liefert dabei **keinen Befehl**, sondern einen priorisierten Informationsbeitrag. Ein `CRITICAL`-Hint darf beispielsweise nicht garantieren, dass Speicher resident bleibt, wenn das System OOM geht. Umgekehrt darf eine fremde oder fehlerhafte Anwendung durch `CRITICAL` nicht das gesamte DRAM monopolisieren. Die globale Policy muss Budgets, Fairness, PSI und SLOs über alle Anwendungen hinweg durchsetzen. cgroup-v2-Reclaim-Protection ist bereits budgetorientiert; das passt gut zu dieser Rollenverteilung. [^22]

### Minimaler API-/ABI-Vorschlag

Die erste Version sollte klein bleiben:

```c
#include <stdint.h>
#include <stddef.h>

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
    MT_RECONSTRUCTIBLE = 1u << 2,
    MT_IMMUTABLE       = 1u << 3
};

struct mt_recommendation_v1 {
    uint32_t abi_version;
    int32_t  priority;

    uint32_t flags;
    uint32_t confidence;          /* 0..1000 */

    uint64_t expected_use_ns;     /* 0 = unknown */
    uint64_t latency_budget_ns;   /* 0 = unspecified */

    uint64_t semantic_id;         /* app-defined stable class */
};

int mt_register_region(
    const void *addr,
    size_t len,
    const struct mt_recommendation_v1 *hint,
    mt_region_t *out);

int mt_update_region(
    mt_region_t region,
    const struct mt_recommendation_v1 *hint);

int mt_unregister_region(mt_region_t region);
```

Daneben sollte ein **separater, stärkerer Vertrag** existieren:

```c
int mt_set_discard_contract(
    mt_region_t region,
    enum mt_discard_contract contract);
```

`RECONSTRUCTIBLE` allein sollte nicht automatisch ein destruktives `MADV_FREE/DONTNEED` auslösen. Der Controller benötigt einen eindeutig definierten Vertrag über Datenverlust und Rekonstruktion, weil die Linux-Semantik dieser Advice-Operationen wesentlich stärker ist als „niedrige Priorität“. [^8]

Die API sollte absichtlich **keine Begriffe wie „DRAM“, „NVMe“, „CXL“ oder „Tier 1“** enthalten. Das wäre sonst eine Placement-API statt einer Recommendation-API. `HOT` bedeutet: „Ein zusätzlicher Zugriffslatenz-Penalty ist hier teuer“, nicht: „Lege diese Bytes in DIMM 0.“

Ebenso sollte `priority` nicht die einzige Dimension sein. Zwei Datenregionen können beide kalt sein, aber eine wird in 40 ms wieder benötigt und die andere wahrscheinlich erst in einer Stunde. Deshalb sind Lebenszyklus, erwartete nächste Nutzung und gegebenenfalls ein Latenzbudget wertvolle orthogonale Informationen. Eden und ältere Prefetch-Forschung stützen gerade den Wert zukünftiger Zugriffsinformation, die reine Recency-Heuristiken nicht besitzen. [^4]

### Transport

Für freiwillig instrumentierte Anwendungen ist ein einfacher Userspace-Transport wahrscheinlich sinnvoller als eBPF: Unix-Domain-Socket oder shared-memory queue zum lokalen Controller. Ist kein Controller vorhanden, gibt die SDK nach einer billigen Feature-/Connection-Prüfung sofort zurück. Das ist eine Designempfehlung dieser Recherche, nicht eine bestehende Linux-Norm.

Zusätzlich kann dieselbe Semantik über **USDT-Probes** angeboten werden. Damit wäre eine Anwendung nur leicht instrumentiert, aber ein externer eBPF-Agent kann die Events abonnieren, ohne dass ein laufender Daemon zwingend Teil des App-Prozesses ist. libbpf unterstützt USDT-Anhänge bereits. [^28]

Für vollständig unveränderte Anwendungen kann ein Adapter dieselben internen Recommendation-Events aus uprobes ableiten:

```text
memcached slab allocation
      ↓ uretprobe
Pointer + Größe bekannt
      ↓
Adapter erzeugt:
REGISTER(region, semantic_id=CACHE_SLAB, priority=NORMAL)

interne LRU-Transition → COLD
      ↓ uprobe
UPDATE(region/class, priority=COLD)
```

Das ist aber bewusst eine **Compatibility Layer**, nicht der Standard selbst. Solche Adapter sind versionsabhängig und können mit LTO, stripped binaries oder internen ABI-Änderungen brechen.

### Adress-Lifecycle: wichtiger als die API-Syntax

Der technisch schwierigste Teil ist nicht das Senden eines Hints, sondern sicherzustellen, dass ein Hint weiterhin zum richtigen virtuellen Speicher gehört.

Ein robustes Region Registry benötigt daher Prozessidentität über pidfd, Start-/Generationsnummern für Handles und Behandlung von `munmap`, `mremap`, `fork`, `exec` und Allocator-Reuse. Linux stellt mit pidfds einen geeigneten Prozessanker bereit. [^29]

Bei Moving-GC-Runtimes wie JVM- oder .NET-Heaps ist externes Per-Object-Mapping grundsätzlich fragil: Objekte ändern ihre Adresse. Dort sollte die Integration auf Runtime-Ebene erfolgen – etwa Generation, Heap, Arena oder native backing region – statt dass ein eBPF-Adapter einzelne Objektadressen dauerhaft registriert. Das ist eine architektonische Folgerung aus dem Adressmodell, keine Behauptung über eine bereits standardisierte JVM-Tiering-API.

Shared Pages sind ebenfalls problematisch. Zwei Prozesse können dieselbe physische Page mit unterschiedlichen semantischen Interessen besitzen; eine virtuelle Regionsempfehlung ist daher keine eindeutige physische Priorität. Der Controller muss solche Fälle konservativ behandeln.

Transparent Huge Pages vergrößern wiederum die Aktuationseinheit. Linux bietet `MADV_NOHUGEPAGE`, `MADV_HUGEPAGE` und weitere THP-bezogene Advice-Operationen, aber eine vorschnelle Deaktivierung von THP kann TLB-/CPU-Kosten erhöhen. Für Experimente sollte THP deshalb als eigene Variable erfasst und nicht einfach „wegoptimiert“ werden. [^30]

### Arenen als optionale Vertiefung

Ein Allocator-Layer ist kein Zwang, sondern eine hochwertige Integrationsstufe. jemalloc unterstützt explizite Arenen und Extent-Hooks; UMF bietet moderne Memory-Pool-/Provider-Abstraktionen. Damit könnten beispielsweise `CRITICAL`, `NORMAL` und `CACHE` getrennte Page-Pools bekommen, sodass die Recommendation nicht an einer Page mit gemischten Objekten scheitert. [^31]

Die historische memkind/libmemtier-Familie ist ebenfalls aufschlussreich: `libmemtier` konnte über `LD_PRELOAD` sogar vorgefertigte dynamische Binaries mit Memory-Tiering-Allocator-Verhalten versehen. Das zeigt, dass eine „Addon ohne Recompile“-Schicht technisch realistisch sein kann. Das ursprüngliche memkind-Projekt ist inzwischen eingestellt und verweist auf modernere Nachfolger; es sollte daher eher als Architekturprecedent als als neue Kernabhängigkeit betrachtet werden. [^32]

### LLM-Rolle

Die LLM-Komponente sollte ausdrücklich **außerhalb des Runtime-Designs** bleiben. Ihre Aufgabe wäre:

```text
Quellcode + Tests + vorhandene Profile
        ↓
statische/semantische Analyse
        ↓
Kandidaten:
- Cache
- Request Working Set
- temporärer Buffer
- immutable index
- reconstructible data
        ↓
vorgeschlagener Patch / USDT-Hook / Arena-Zuordnung
        ↓
Review + Benchmark + Validierung
        ↓
normal kompilierte Anwendung
```

Zur Laufzeit gibt es danach nur deterministische Events. Ein nützlicher Zusatz wäre das Feld `confidence`: Ein manuell bestätigter Hint könnte mit höherem Vertrauen behandelt werden als eine automatisch erzeugte Annotation. Der Controller sollte dennoch jede Quelle durch beobachtete Realität – DAMON, Refaults, PSI und Anwendungs-SLOs – korrigieren.

## Reale Anwendungen und ein Stock-Ubuntu-PoC

Für den ersten Versuch sind Anwendungen sinnvoll, die vier Eigenschaften kombinieren: reproduzierbarer Benchmark, große kontrollierbare Speicherbereiche, bereits sichtbare semantische Klassen und ein glaubwürdiger Weg von „kein App-Patch“ zu „native Annotation“.

### Memcached

**Memcached ist der beste erste Kandidat.** Die Anwendung besitzt bereits explizite semantische Strukturen für ihren Cache: Slab-Klassen und HOT/WARM/COLD/TEMP-LRU-Segmente; `extstore` kann Objektdaten sogar auf Flash auslagern. Diese internen Zustände sind geradezu ein natürliches Ground Truth für eine Recommendation-Schnittstelle. [^33]

Für einen unveränderten Binary-Test könnten uprobes an bekannten LRU-/Slab-Funktionen Ereignisse sammeln. Das ist build-/versionsabhängig und muss an der konkret installierten Version validiert werden. Eine native Integration wäre später wesentlich sauberer: Sobald ein Slab oder eine Objektklasse von HOT nach COLD wechselt, sendet die Anwendung einen Recommendation-State-Change.

`memtier_benchmark` unterstützt sowohl Redis als auch Memcached, Multi-Client-Last, konfigurierbare Read/Write-Verhältnisse und umfangreiche Latenzperzentile; aktuelle Pakete werden auch für Ubuntu 24.04 und 26.04 beschrieben. Damit lässt sich derselbe workload reproduzierbar gegen Baseline und Engine fahren. [^34]

**Was ohne Änderung sichtbar ist:** Allokationen, interne Funktionen/LRU-Transitions, Prozess- und cgroup-Druck.

**Was erst mit nativer Integration zuverlässig sichtbar wird:** semantischer Grund einer Transition, echte Lebensdauer, Reconstructibility, zukünftige Nutzung.

### PostgreSQL

PostgreSQL ist besonders interessant, weil die Anwendung selbst bereits über **Memory Contexts** und klar getrennte Lebenszyklen arbeitet. Zusätzlich existiert mit `pgbench` ein offizieller reproduzierbarer Benchmark. Konfigurationsparameter wie `shared_buffers` geben außerdem einen großen, wohlbekannten Speicherbereich vor. [^35]

Ein externer Adapter könnte Alloc-/Reset-/Delete-Funktionen der Memory-Context-Infrastruktur beobachten und daraus Lebenszyklen ableiten. Eine PostgreSQL-Extension oder ein kleiner Source-Patch könnte wesentlich reichere Bedeutung liefern, etwa „request-/transaction-local“, „cache-like“, „maintenance/background“. Der Vorteil gegenüber einem künstlichen Microbenchmark ist, dass PostgreSQL typische schwierige Fälle wie Shared Memory, langlebige Buffer-Pools und kurzlebige per-query Daten zusammenbringt.

**Ohne Änderung:** MemoryContext-Lifecycle teilweise über Funktionsprobes, shared-buffer pressure, cgroup/PSI, DAMON.

**Mit Plugin/Patch:** semantische Context-Klassen und explizite SLO-/Phase-Events.

### Redis

Redis ist als dritter Kandidat nützlich, weil die offizielle Dokumentation den verwendeten Allocator ausweist und Speicherstatistiken, einschließlich jemalloc-bezogener Daten, bereitstellt. `redis-benchmark` und `memtier_benchmark` erlauben reproduzierbare Last. [^36]

Für „ohne Recompile“ ist Redis jedoch weniger elegant als Memcached, weil die konkrete Allocator-Verlinkung und interne Objektpfade des jeweiligen Builds geprüft werden müssen. Ein generisches `LD_PRELOAD`-Interposing darf nicht einfach als garantiert funktionierend angenommen werden. Dafür eignet sich Redis gut zur Frage, wie viel Semantik ein reiner Allocator-Wrapper **nicht** sieht: `malloc(64 KiB)` sagt noch nicht, ob darin ein latency-critical index oder ein leicht rekonstruierbarer Cache steckt.

### RocksDB

RocksDB besitzt sehr klare Speicherkategorien: Block Cache, Index-/Filterblöcke, Memtables und weitere Datenstrukturen. Die offizielle Dokumentation behandelt diese separat, und `db_bench` ist als Workload-Generator im Projekt etabliert. [^37]

Damit ist RocksDB ein sehr guter **native/allocator-aware** Kandidat, aber weniger ideal als allererster „unverändertes Binary“-Versuch. Gerade hier dürfte sich die zweite Forschungsstufe lohnen: getrennte Arenen für Block Cache versus latency-kritische Steuerdaten.

### PoC-Stufen

Die folgende Staffelung isoliert den tatsächlichen Mehrwert der Semantik:

| Variante | Anwendung | Kernel | Semantische Information | Zweck |
|---|---|---|---|---|
| **A0 Stock** | unverändert | Stock Ubuntu | keine | Linux/MGLRU/zswap Baseline |
| **A1 Transparent** | unverändert | Stock | keine | DAMON + PSI + SLO-Controller |
| **A2 Observe-only eBPF** | unverändert | Stock | abgeleitete Events, keine Aktuation daraus | eBPF-Overhead und Erkennbarkeit |
| **A3 External semantic adapter** | unverändert | Stock | uprobe-basierte grobe Klassen | eigentlicher Add-on-Test |
| **A4 Native Recommendation SDK** | wenige App-Zeilen | Stock | verlässliche Regionen + Lifecycle | Nutzen echter Kooperation |
| **A5 Plugin/Runtime integration** | Plugin/Extension | Stock | reichere Semantik | niedrige Adoptionshürde |
| **A6 LLM-generierter Review-Patch** | gepatcht | Stock | wie A4/A5 | Integrationsaufwand untersuchen |
| **A7 Arena-aware** | Allocator-Anpassung | Stock | Semantik + Page-Separation | obere Grenze ohne Kernelpatch |
| **A8 Minimaler Kernel-Hook** | wie A4–A7 | kleiner Patch | persistente per-region Policy | messen, was Stock wirklich fehlt |

Das knüpft direkt an die bereits im Projekt vorgesehenen A0–A8-Vergleiche an, schärft aber besonders den Unterschied zwischen **abgeleiteter Semantik** und **expliziter Semantik**. [^38]

### Konkreter erster Aufbau

Für einen sicheren Test auf einer normalen Ubuntu-Maschine sollte der Controller die Testanwendung in eine eigene cgroup stellen. Lesende Beobachtung ist relativ risikoarm; aktiver Reclaim sollte zunächst nur den dedizierten Testprozess bzw. eine VM betreffen. cgroup v2 erlaubt genau diese Isolation. [^22]

Der erste wirklich aussagekräftige Test wäre:

```text
Ubuntu 24.04.5 HWE 7.0 oder Ubuntu 26.04 / 7.0
ordinary DRAM
zswap enabled
NVMe swap
        │
        ├── memcached baseline
        │      └── memtier_benchmark fixed workload
        │
        └── memcached + recommender-agent
               ├── same binary
               ├── uprobes → semantic adapter
               ├── PSI + DAMON
               ├── process_madvise
               └── cgroup budget controller
```

Der Controller muss dabei nicht versuchen, physisch „eine Page nach NVMe zu schicken“. Er markiert einen kalten Bereich mit `MADV_COLD/PAGEOUT`; der vorhandene Linux-Reclaim-/Swap-Pfad entscheidet über die tatsächliche Bewegung, wobei zswap als komprimierte Zwischenstufe wirken kann. [^8]

Attach/Detach sollte reversibel sein:

```bash
# Beispielhafte Struktur, keine bereits ausgeführten Befehle

# 1. Capability probe
sudo ./mtctl probe

# 2. eigene cgroup / service scope
sudo ./mtctl run --profile memcached \
    -- memcached ...

# 3. rein lesend anfangen
sudo ./mtctl attach --observe <pid>

# 4. Empfehlungen aktivieren
sudo ./mtctl policy enable <pid>

# 5. sauberer Rollback
sudo ./mtctl policy disable <pid>
sudo ./mtctl detach <pid>
```

Beim Detach müssen BPF-Links entfernt, Recommendation-Registrierungen verworfen und veränderte `memory.high/low`-Werte auf ihren dokumentierten Ausgangszustand zurückgesetzt werden. Pages, die bereits ausgelagert wurden, müssen **nicht** künstlich sofort wieder resident gemacht werden; sie können normal faulten. zswap verhält sich beim Runtime-Deaktivieren ähnlich: bereits im Pool vorhandene Daten bleiben dort bis Fault/Invalidierung, statt schlagartig zurückkopiert zu werden. [^24]

## Kleine Erweiterungen jenseits von Stock Linux

Stock Linux reicht für den Forschungsbeginn, aber nicht für die maximal elegante Endarchitektur. Die Grenzen lassen sich in vier Eskalationsstufen einteilen.

### Reine Userspace-/App-Erweiterung

**Aufwand: gering. Upstream-Risiko: sehr gering.**

Hierzu gehören SDK, USDT-Probes, Unix-Socket-Protokoll, uprobes, DAMON-Steuerung, cgroups und `process_madvise()`. Das deckt bereits Registrierung, Updates, negative Reclaim-Präferenz und grobe positive Workload-Protection ab. Kerneländerungen sind nicht notwendig. [^2]

Das ist die empfohlene erste Implementierung.

### Allocator-/Runtime-Erweiterung

**Aufwand: mittel. Nutzen: potenziell hoch.**

Hier werden semantische Klassen in separate Pages/Arenen gelegt. jemalloc-Arenen oder UMF-artige Pools sind dafür passende vorhandene Konzepte. Das adressiert das von OBASE untersuchte Problem gemischter Hot-/Cold-Objekte auf denselben Pages. [^31]

Diese Stufe ist besonders interessant, wenn A4 zeigt: „Die Hints sind richtig, aber der Kernel kann die gewünschte Region wegen Page-Mischung nicht sinnvoll reclaimen.“

### Kleine Kernel-Erweiterung

**Aufwand: mittel bis hoch. Upstream-Potenzial: plausibel, aber nur mit überzeugender Evidenz.**

Die sinnvollste neue Kernel-Fähigkeit wäre nach dieser Recherche **nicht zunächst ein komplett programmierbarer eBPF-Pager**, sondern etwas wesentlich Kleineres:

```text
persistente advisory region priority

VMA/Page Range:
    reclaim_priority = -N ... +N
    optional expiry/deadline

Semantik:
    hint, keine Garantie
    globaler Reclaim darf überstimmen
    cgroup/Fairness bleibt übergeordnet
```

Eine zweite Möglichkeit wäre ein kleiner BPF-MM-Hook, der eine solche Priorität dynamisch liefert. Die laufenden 2026er RFCs zu BPF `struct_ops` für Memory Protection/Reclaim zeigen, dass der Upstream-Bedarf nach programmierbarer MM-Policy real ist, aber auch, dass diese Schnittstellen noch nicht als stabiler Bestand vorausgesetzt werden können. [^25]

PageFlex illustriert den möglichen Gewinn tiefer Hooks, gleichzeitig aber auch die Wartungskosten eines Forschungs-Kernel-Patches. [^13]

### Voller Userspace-Pager / Forschungs-Kernel

**Aufwand: hoch. Für das Projekt zunächst nicht empfehlenswert.**

`userfaultfd` erlaubt es, Page Faults an Userspace zu delegieren und damit sehr weitgehende Paging-Systeme zu bauen. ExtMem zeigt einen verwandten Ansatz mit kleiner Kernel-Unterstützung und syscall interception. Das ist mächtig, erhöht aber Korrektheits-, Latenz- und Wartungsrisiko deutlich. [^39]

Für die Forschungsfrage „Bringt Application-Semantik überhaupt genug zusätzlichen Nutzen?“ wäre diese Komplexität anfangs kontraproduktiv.

### Entscheidungsgrenze

| Stufe | Kernel | App | Was wird gewonnen? | Wann gerechtfertigt? |
|---|---|---|---|---|
| Userspace Add-on | unverändert | unverändert | Beobachtung + grober Reclaim | **sofort** |
| Recommendation SDK | unverändert | wenige Hints | echte Semantik | nach Add-on-Baseline |
| Plugin/Runtime | unverändert | optionale Integration | stabilere Semantik | bei realer App |
| Arenen | unverändert | tiefer | Page-Purity | wenn Fragmentierung limitiert |
| Minimal MM ABI | kleiner Patch | optional | echte per-region Priorität | nur wenn Stock-Lücke gemessen |
| PageFlex-/Pager-artig | Custom-Kernel | variabel | volle Policy-Freiheit | spätere Forschungsstufe |

Damit ist die Antwort auf die zentrale Frage **„Wie weit kommen wir unter Standard-Linux?“**:

**Sehr weit für die erste wissenschaftlich relevante Demonstration.** Beobachtung, semantische Ereigniserfassung, Remote-Region-Aktuation, grobe Workload-Protection, proaktiver Reclaim und DRAM→zswap→NVMe lassen sich ohne Kernelpatch kombinieren. Was Stock Linux nicht sauber bietet, ist eine persistente, positive und negative **per-region advisory priority**, die automatisch in allen Reclaim-Entscheidungen berücksichtigt wird. Diese Grenze sollte experimentell gemessen werden, bevor wir sie durch Kernelcode überschreiten. [^2]

## Roadmap, Messplan und offene Fragen

Die Forschungsreihenfolge sollte sich jetzt gegenüber einem rein transparenten Tiering-Projekt verändern.

**Priorität 1 ist nicht ein eigener Reclaim-Algorithmus, sondern die Recommendation-Schicht und ihre Messbarkeit.** Der transparente Controller bleibt als Backend und Baseline wichtig, weil wir sonst nicht wissen, ob die zusätzliche Semantik tatsächlich etwas beiträgt.

Der erste Meilenstein sollte deshalb ein **stock-Ubuntu, single-application PoC** sein: eigener cgroup-Scope, PSI, MGLRU-/DAMON-Telemetrie, zswap+NVMe-Swap, pidfd, `process_madvise()`, optional uprobes. Er muss zunächst ohne Recommendation laufen und eine belastbare transparente Baseline erzeugen. Linux stellt die nötigen Bausteine bereits bereit. [^2]

Danach sollte **Memcached** als erste semantische Anwendung dienen. Derselbe Binary-Build wird zuerst unverändert gemessen, dann mit einem externen eBPF/uprobes-Adapter. Erst danach kommt ein minimaler nativer SDK-Patch. Dadurch beantwortet das Experiment gleich drei Fragen: Wie viel Semantik lässt sich extern rekonstruieren? Wie viel besser ist explizite Semantik? Und wie viel App-Arbeit spart die externe Variante tatsächlich? Die vorhandenen HOT/WARM/COLD/TEMP-Klassen und `memtier_benchmark` machen Memcached dafür besonders geeignet. [^33]

Die Messung darf nicht auf „wie viele GB sind geswappt?“ reduziert werden. Pro Konfiguration sollten mindestens **effektiv benötigter DRAM bei gleichem SLO, p50/p95/p99/p99.9-Latenz, Throughput, CPU-Verbrauch, Swap- und SSD-I/O, Refault-Rate, PSI-Memory-Stall, zswap-Größe/Writeback sowie Controller-/Hint-CPU-Zeit** erfasst werden. Die Integrationskosten gehören ebenfalls in die Forschungsmetriken: Codezeilen, Zahl der Hook-Punkte, Version-Abhängigkeit und Wartungsaufwand. Das ist wesentlich, weil PageFlex selbst darauf hinweist, dass komplexere Policy-Entscheidungen eigene CPU-/Memory-Kosten haben. [^40]

Für jede App sollten mindestens folgende Vergleiche unter identischem Workload und identischem SLO gefahren werden:

| Vergleich | Was er beantwortet |
|---|---|
| Stock MGLRU + zswap | Wie gut ist Linux ohne uns? |
| DAMON/PSI transparent | Wie gut ist ein starker semantikfreier Controller? |
| eBPF observe-only | Was kostet reine Beobachtung? |
| externe coarse hints | Wie viel gewinnen wir ohne App-Änderung? |
| native Recommendation-Hints | Wert echter App-Semantik |
| LLM-generierter, reviewter Patch | Automatisierbarkeit der Integration |
| separate Arenen | Wert sauberer Page-Zuordnung |
| absichtlich falsche/stale Hints | Robustheit und Trust-Modell |

Der letzte Punkt ist wichtig. Ein offener Standard muss auch bei schlechten Hints funktionieren. Ein Controller sollte Empfehlungen nicht nur akzeptieren, sondern **kalibrieren**: Meldet eine App `COLD`, DAMON sieht aber hohe Aktivität und Refaults steigen, muss das Gewicht dieses Hints sinken. Meldet ein Prozess alles als `CRITICAL`, begrenzt sein cgroup-Budget den Schaden. DAMON-Quotas/Goals und cgroup-v2-Protektionen liefern dafür bereits geeignete Mechanismen. [^21]

Die wichtigsten noch offenen Forschungsfragen sind damit nicht „Kann Linux überhaupt Speicher auslagern?“ – das kann es – sondern **wie viel semantische Information tatsächlich benötigt wird**. Vielleicht reichen fünf grobe Lebenszyklusereignisse pro Anwendung. Vielleicht benötigt man region-level Deadlines. Vielleicht verschwindet ein Großteil des Vorteils, sobald MGLRU+DAMON gut konfiguriert sind. Vielleicht ist nicht die Policy, sondern Page-Hotness-Fragmentierung der echte Engpass, wie OBASE nahelegt. Genau deshalb sollten API und Controller zunächst klein bleiben. [^16]

Eine weitere offene Frage ist, ob der langfristige Standard überhaupt als eigene C-Bibliothek enden sollte. Denkbar sind drei interoperable Ebenen: eine sprachunabhängige semantische Spezifikation, eine kleine C-ABI/SDK als Referenz und USDT als optionales Probe-Format. Allocatoren und Runtimes könnten dieselben Begriffe übernehmen, ohne denselben Transport verwenden zu müssen. Diese Architektur wäre kompatibler mit Java/.NET/Go, Datenbanken und nativen C/C++-Anwendungen als ein Linux-spezifischer Satz neuer `madvise()`-Flags.

Die Recherche legt deshalb folgende **priorisierte Entwicklungsrichtung** nahe:

1. **Recommendation-Semantik spezifizieren**, bevor Kernelcode geschrieben wird: Region, Scope, Lifecycle, Priorität, erwartete Nutzung, Deadline/Latenzbudget, Confidence und strikt separater Discard-Vertrag.
2. **Stock-Ubuntu-Backend bauen**: cgroup v2 + PSI + pidfd/process_madvise + DAMON, optional eBPF als Adapter.
3. **Memcached A/B testen**, zunächst unverändert, danach externer Adapter und kleine native Integration.
4. **PostgreSQL, Redis und RocksDB** als unterschiedliche Semantik-/Allocator-Fälle ergänzen.
5. **Arenen nur bei gemessener Hotness-Fragmentierung** hinzufügen.
6. **Erst danach** entscheiden, ob eine persistente per-region Priority oder ein allgemeiner BPF-MM-Hook genug zusätzlichen Nutzen bringt, um eine kleine Kernel-ABI vorzuschlagen.

Damit verschiebt sich auch die langfristige Positionierung des Projekts. Der wertvollste Teil wäre wahrscheinlich nicht der Mechanismus, der eine konkrete Page heute nach NVMe verdrängt. Linux besitzt dafür bereits zahlreiche Mechanismen und verbessert sie weiter. Der potenziell langlebige Teil ist die **gemeinsame Sprache zwischen Anwendung und Memory Manager**: eine Sprache, mit der Software ausdrücken kann, was sie über ihre Daten weiß, ohne selbst festzulegen, auf welcher zukünftigen Speicherhardware diese Daten liegen sollen.

Genau dadurch könnte die Schnittstelle auf einem Notebook mit DRAM+zswap genauso funktionieren wie später mit NUMA, CXL oder anderen Tiers. Linux besitzt bereits NUMA-Placement-APIs und moderne Allocator-/Pool-Abstraktionen für unterschiedliche Speicherressourcen; die Recommendation-Ebene müsste davon unabhängig bleiben. [^41]

**Gesamturteil:** Die Idee ist technisch wesentlich realistischer als eine erste Betrachtung vermuten lässt. Für einen ernsthaften PoC ist weder CXL noch ein Kernel-Fork nötig. Der aussichtsreichste erste Stack besteht aus einem privilegierten Userspace-Controller, einer optionalen offenen Recommendation-SDK, eBPF/uprobes als Compatibility-Adapter für unveränderte Anwendungen, DAMON/PSI als unabhängiger Wahrheitsquelle und `process_madvise()` plus cgroup v2 als Stock-Linux-Aktuatoren. Die entscheidende fehlende Linux-Funktion ist nicht „Tiering“, sondern eine saubere **persistente, advisory per-region Reclaim-/Residency-Priorität**. Ob diese Lücke groß genug ist, eine neue Kernel-ABI zu rechtfertigen, sollte der Stock-Ubuntu-PoC beantworten – nicht eine Vorannahme. [^2]

---

## References

[^1]: [linux_memory_tearing/architecture/application-recommendation-interface.md at main · moamarch/linux_memory_tearing · GitHub](https://github.com/moamarch/linux_memory_tearing/blob/main/architecture/application-recommendation-interface.md)

[^2]: [process_madvise(2) - Linux manual page](https://man7.org/linux/man-pages/man2/process_madvise.2.html?utm_source=chatgpt.com)

[^3]: [Papers - OSDI '96](https://static.usenix.org/publications/library/proceedings/osdi96/full_papers/mowry/index.html?utm_source=chatgpt.com)

[^4]: [Eden: {Developer-Friendly} {Application-Integrated} Far Memory](https://www.usenix.org/conference/nsdi25/presentation/yelam?utm_source=chatgpt.com)

[^5]: [Reducing Seek Overhead with Application-Directed Prefetching](https://www.usenix.org/legacy/event/usenix09/tech/full_papers/vandebogart/vandebogart_html/index.html?utm_source=chatgpt.com)

[^6]: [{OBASE}: {Object-Based} {Address-Space} Engineering to Improve Memory Tiering](https://www.usenix.org/conference/osdi26/presentation/banakar?utm_source=chatgpt.com)

[^7]: [TMO: transparent memory offloading in datacenters | Proceedings of the 27th ACM International Conference on Architectural Support for Programming Languages and Operating Systems](https://doi.org/10.1145/3503222.3507731?utm_source=chatgpt.com)

[^8]: [madvise(2) - Linux manual page](https://man7.org/linux/man-pages/man2/madvise.2.html?utm_source=chatgpt.com)

[^9]: [but the first process will not be informed of this change until it issues a prefetch/release request, page faults, or has memory stolen from it. The alternative approach of immediate updates would require the OS to either maintain a list of processes that should be informed, or to scan the list of all processes each time the amount of free memory in the system changes. This additional expense does not appear to be justified. Another alternative that we have not explored would be to notify interested applications if conditions change by more than a set threshold, rather than waiting for memory activity to occur.](https://www.usenix.org/legacy/event/osdi00/full_papers/demkebrown/demkebrown.pdf?utm_source=chatgpt.com#page=6)

[^10]: [{AIFM}: {High-Performance}, {Application-Integrated} Far Memory](https://www.usenix.org/conference/osdi20/presentation/ruan?utm_source=chatgpt.com)

[^11]: [GitHub - facebookincubator/senpai: Senpai is an automated memory sizing tool for container applications. · GitHub](https://github.com/facebookincubator/senpai?utm_source=chatgpt.com)

[^12]: [{ExtMem}: Enabling {Application-Aware} Virtual Memory Management for {Data-Intensive} Applications](https://www.usenix.org/conference/atc24/presentation/jalalian?utm_source=chatgpt.com)

[^13]: [{PageFlex}: Flexible and Efficient User-space Delegation of Linux Paging Policies with {eBPF}](https://www.usenix.org/conference/atc25/presentation/yelam?utm_source=chatgpt.com)

[^14]: [Improving Performance on Tiered Memory With Semantic Data Placement | IEEE Journals & Magazine | IEEE Xplore](https://ieeexplore.ieee.org/abstract/document/11168267?utm_source=chatgpt.com)

[^15]: [linux/Documentation/mm/damon/design.rst at master · torvalds/linux · GitHub](https://github.com/torvalds/linux/blob/master/Documentation/mm/damon/design.rst?utm_source=chatgpt.com)

[^16]: [Multi-Gen LRU — The Linux Kernel documentation](https://docs.kernel.org/next/admin-guide/mm/multigen_lru.html?utm_source=chatgpt.com)

[^17]: [GitHub - oneapi-src/unified-memory-framework: A library for constructing allocators and memory pools. It also contains broadly useful abstractions and utilities for memory management. UMF allows users to manage multiple memory pools characterized by different attributes, allowing certain allocation types to be isolated from others and allocated using different hardware resources as required. · GitHub](https://github.com/oneapi-src/unified-memory-framework?utm_source=chatgpt.com)

[^18]: [Ubuntu kernel lifecycle and enablement stack | Ubuntu](https://ubuntu.com/kernel/lifecycle?utm_source=chatgpt.com)

[^19]: [Uprobe-tracer: Uprobe-based Event Tracing — The Linux Kernel documentation](https://docs.kernel.org/6.0/trace/uprobetracer.html?utm_source=chatgpt.com)

[^20]: [linux/kernel/sched/psi.c at master · torvalds/linux · GitHub](https://github.com/torvalds/linux/blob/master/kernel/sched/psi.c?utm_source=chatgpt.com)

[^21]: [Detailed Usages — The Linux Kernel documentation](https://docs.kernel.org/admin-guide/mm/damon/usage.html?utm_source=chatgpt.com)

[^22]: [Control Group v2 — The Linux Kernel documentation](https://docs.kernel.org/admin-guide/cgroup-v2.html?highlight=bpf_cgroup_device&utm_source=chatgpt.com)

[^23]: [posix_fadvise(2) - Linux manual page](https://www.man7.org/linux/man-pages/man2/posix_fadvise.2.html?utm_source=chatgpt.com)

[^24]: [zswap — The Linux Kernel documentation](https://docs.kernel.org/admin-guide/mm/zswap.html?utm_source=chatgpt.com)

[^25]: [mm: BPF struct_ops for dynamic memory protection and async reclaim [LWN.net]](https://prodcs.lwn.net/Articles/1074479/?utm_source=chatgpt.com)

[^26]: [Kernel protections - Ubuntu security documentation](https://documentation.ubuntu.com/security/security-features/kernel-protections/?utm_source=chatgpt.com)

[^27]: [Working with the Ubuntu kernel config - Canonical Kernel Team 0.2 documentation](https://documentation.ubuntu.com/kteam-docs/public/reference/kernels/uknext/kernel_config.html?utm_source=chatgpt.com)

[^28]: [Program Types and ELF Sections — The Linux Kernel documentation](https://kernel.org/doc/html/latest/bpf/libbpf/program_types.html?utm_source=chatgpt.com)

[^29]: [pidfd_open(2) - Linux manual page](https://man7.org/linux/man-pages/man2/pidfd_open.2.html?utm_source=chatgpt.com)

[^30]: [madvise(2) - Linux manual page](https://www.man7.org/linux/man-pages/man2/madvise.2.html?utm_source=chatgpt.com)

[^31]: [JEMALLOC](https://jemalloc.net/jemalloc.3.html?utm_source=chatgpt.com)

[^32]: [memkind/doc/libmemtier.7.md at master · memkind/memkind · GitHub](https://github.com/memkind/memkind/blob/master/doc/libmemtier.7.md?utm_source=chatgpt.com)

[^33]: [Flash Storage – Memcached Documentation](https://docs.memcached.org/features/flashstorage/?utm_source=chatgpt.com)

[^34]: [memtier_benchmark/README.md at master · redis/memtier_benchmark · GitHub](https://github.com/redis/memtier_benchmark/blob/master/README.md?utm_source=chatgpt.com)

[^35]: [PostgreSQL: Documentation: 19: pgbench](https://www.postgresql.org/docs/current/pgbench.html?utm_source=chatgpt.com)

[^36]: [MEMORY MALLOC-STATS | Docs](https://redis.io/docs/latest/commands/memory-malloc-stats//?utm_source=chatgpt.com)

[^37]: [Memory usage in RocksDB · facebook/rocksdb Wiki · GitHub](https://github.com/facebook/rocksdb/wiki/Memory-usage-in-RocksDB?utm_source=chatgpt.com)

[^38]: [linux_memory_tearing/experiments/application-hints-evaluation.md at main · moamarch/linux_memory_tearing · GitHub](https://github.com/moamarch/linux_memory_tearing/blob/main/experiments/application-hints-evaluation.md)

[^39]: [Userfaultfd — The Linux Kernel documentation](https://www.kernel.org/doc/html/latest/admin-guide/mm/userfaultfd.html?utm_source=chatgpt.com)

[^40]: [the policy complexity to user space while the eBPF handlers merely export the necessary state instead of running the policy. However, in such cases, policies are left to account for the CPU/memory costs of exporting the state when weighing against the potential memory savings. It is worth noting that policy complexity generally translates to increased cost in making policy decisions to which paging policies are highly sensitive; as a result the increased cost may discourage such complex policies regardless of where they are implemented.](https://www.usenix.org/system/files/atc25-yelam.pdf?utm_source=chatgpt.com#page=10)

[^41]: [linux/Documentation/admin-guide/mm/numa_memory_policy.rst at master · torvalds/linux · GitHub](https://github.com/torvalds/linux/blob/master/Documentation/admin-guide/mm/numa_memory_policy.rst?utm_source=chatgpt.com)

## Prompt:
8.12.2026, 21:29:12

Übernimm die Ergebnisse der Deep Research in unser Repo.

## Response:
8.12.2026, 21:29:17 · gpt-6-thinking

Ich übernehme die abgeschlossene Recherche jetzt in strukturierter Form ins Repository: Forschungsbericht, Linux-Machbarkeitsmatrix, relevante Arbeiten und konkrete PoC-Roadmap. Dabei trenne ich bestehende Standard-Linux-Funktionen ausdrücklich von vorgeschlagenen Erweiterungen und noch ungetesteten Annahmen.

> **Dokumentierte Memory-Tiering-Forschung und erstellte Quellenmatrizen, APIs sowie Backlogs**
>
> 
>
> 2m 13s nachgedacht

Die zentralen Ergebnisse sind bereits im Repository gespeichert. Besonders wichtig ist das Ergebnis zur technischen Machbarkeit: **Für einen ersten Recommendation-Tiering-Prototyp brauchen wir voraussichtlich keinen eigenen Linux-Kernel.** eBPF kann die Beobachtung und die Anbindung bestehender Anwendungen übernehmen; die eigentliche Speichersteuerung lässt sich zunächst über vorhandene Linux-Schnittstellen erproben.

Die neue Dokumentation enthält bereits den Forschungsbericht, eine Linux-Funktionsmatrix, einen API-Entwurf und einen konkreten Ubuntu-Testplan. Ich ergänze noch die strukturierte Quellenübersicht und die Verweise im README, damit die Recherche als Grundlage für die weitere Entwicklung nutzbar ist.

**Erledigt. Die Ergebnisse der Deep Research sind auf GitHub übernommen.**

[Repository linux\_memory\_tearing öffnen](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)

Ich habe **fünf neue Dateien** erstellt sowie `README.md` und `BACKLOG.md` aktualisiert. Alle Änderungen sind auf `main` committed und überprüft.

## Neue Forschungsdokumente

**[Forschungsbericht: Recommendation Tiering](https://github.com/moamarch/linux_memory_tearing/blob/main/research/deep-research-application-recommendations-2026-12-08.md?utm_source=chatgpt.com)**

Ausführliche, quellenbasierte Synthese der Recherche mit technischer Machbarkeit, bestehenden Ansätzen, eBPF-Grenzen, Architekturentscheidungen und Forschungsfragen.

---

**[Linux- und Ubuntu-Machbarkeitsmatrix](https://github.com/moamarch/linux_memory_tearing/blob/main/research/stock-linux-capability-matrix.md?utm_source=chatgpt.com)**

Was ohne Kernelpatch bereits möglich ist, welche Berechtigungen nötig sind und wo Erweiterungen sinnvoll sein könnten.

---

**[Recommendation API – erster Entwurf](https://github.com/moamarch/linux_memory_tearing/blob/main/architecture/minimum-recommendation-abi.md?utm_source=chatgpt.com)**

Minimale Schnittstelle für Speicherregionen, Prioritäten, Lebenszyklen und optionale semantische Hinweise.

---

**[PoC- und Benchmark-Plan](https://github.com/moamarch/linux_memory_tearing/blob/main/experiments/stock-ubuntu-recommendation-poc.md?utm_source=chatgpt.com)**

Konkreter A/B-Vergleich realer Anwendungen unter Ubuntu, zunächst mit Memcached.

---

**[Literatur- und OSS-Matrix](https://github.com/moamarch/linux_memory_tearing/blob/main/sources/application-aware-literature-matrix.csv?utm_source=chatgpt.com)**

23 Einträge zu wissenschaftlichen Arbeiten, Linux-APIs, bestehenden Projekten und Testanwendungen.

## Wichtigstes Ergebnis für unsere Entwicklung

Die Recherche stützt eine klare Priorisierung\:

**Zuerst eine offene Recommendation-API mit Userspace-Controller und bestehenden Linux-Mechanismen. Erst danach entscheiden wir anhand von Benchmarks, welche Kernel-Erweiterungen wirklich notwendig sind.**

Als erste Anwendung empfiehlt sich Memcached, weil sie bereits unterscheidbare Cache- und Speicherstrukturen besitzt und sich reproduzierbar testen lässt.

Die bisherige technische Tiering-Forschung bleibt im Repository erhalten. Sie wird jetzt aber als Ausführungsebene und Vergleichsbasis für unsere neue Hauptausrichtung behandelt.

Eine Einschränkung zur Dokumentation: Der Forschungsbericht im Repository ist eine ausführliche, strukturierte **Synthese**, kein wortgetreuer Export des ursprünglichen Deep-Research-Berichts. Ein realer PoC wurde noch nicht implementiert oder ausgeführt.

**Repository-Stand\:** 36 Dateien auf `main`\.

## Prompt:
8.12.2026, 21:42:37

Ich will, dass du die zwei Deep Research Berichte im Wordload als Markdowns auch ins Repo irgendwo reinlegst, den hier unten und den ersten auch.

## Response:
8.12.2026, 21:42:40 · gpt-6-thinking

Ich lege beide Deep-Research-Berichte zusätzlich **vollständig und im Originalwortlaut** als Markdown-Dateien ins Repo – getrennt von den bisherigen Zusammenfassungen. Ich suche dafür zuerst die Originalausgaben, damit nichts durch eine erneute Zusammenfassung verloren geht.

> **Used personal_context tool**
>
> 
>
> 26s nachgedacht

Ich habe die beiden bisherigen Forschungsdateien im Repository geprüft. Dabei gibt es einen wichtigen Unterschied zu deinem Auftrag\:

**Beide Dateien sind redaktionell aufbereitete Fassungen, nicht die vollständigen Originalberichte im Wortlaut.**

- [github.com](https://github.com/moamarch/linux_memory_tearing/blob/main/research/deep-research-2026-12-08.md?utm_source=chatgpt.com)
- [github.com](https://github.com/moamarch/linux_memory_tearing/blob/main/research/deep-research-application-recommendations-2026-12-08.md?utm_source=chatgpt.com)

Die ursprünglichen vollständigen Deep-Research-Ausgaben kann ich über die aktuell verfügbaren Zugriffe leider nicht abrufen. Ich möchte sie auch nicht aus den Zusammenfassungen rekonstruieren und fälschlich als Original ausgeben.

**Bitte exportiere die beiden Berichte als Markdown, PDF oder kopiere ihren vollständigen Text hierher.** Alternativ kannst du mir freigegebene Links zu den Berichten schicken.

Ich werde sie dann unverändert unter `research/original-reports/` ins GitHub-Repository übernehmen, einschließlich aller Quellenangaben, Tabellen und Literaturverzeichnisse.

Die bestehenden aufbereiteten Dokumente bleiben daneben erhalten. So haben wir sowohl die vollständigen Forschungsquellen als auch die daraus abgeleitete Projektdokumentation.

## Prompt:
8.12.2026, 21:48:55

Ich hab beide als md exportiert.

## Response:
8.12.2026, 21:49:00 · gpt-6-thinking

> **Listete exportierte Markdown-Dateien auf**
>
> 
>
> **Prüfen von Dateien und Bibliotheksinhalten**
>
>
> **Prüfte Dateien und Bibliotheksinhalte**
>
> 
>
> 15s nachgedacht

Perfekt. Lade bitte die **beiden Markdown-Dateien (.md)** hier im Chat hoch. Aktuell sehe ich die exportierten Originalberichte noch nicht als Anhänge.

Ich übernehme sie dann **vollständig und unverändert** in dein GitHub-Repository `moamarch/linux_memory_tearing` unter `research/original-reports/`\.

Die bisherigen Zusammenfassungen bleiben erhalten. Zusätzlich verlinke ich die Originalberichte im README, damit beide Fassungen leicht auffindbar sind.

## Prompt:
8.12.2026, 21:51:52

Was ich mich zu unserem api Satz jetzt noch frage: Wir haben doch darüber gesprochen, dass Anwendungen freiwillig diese API, diese Recommendation API implementieren können. Das ist aber tatsächlich schon eine relativ hohe Hürde. Wenn ich jetzt irgendeine Software hernehme und möchte, dass sie diese API benutzt, dann muss ich tatsächlich diese Software verändern und neu kompilieren. Und wenn dann die Upstream Community dem nicht zustimmt, dass ich das gerne haben möchte, dann kriege ich es in dieser Software nicht. Und die meisten werden sich nicht extra neue Software kompilieren. Finden wir noch irgendeinen Weg, dass man zum Beispiel die Standard API oder den Standardweg wie Inhalte an den Kernel und an den RAM weitergegeben werden, dass wir uns da reinsetzen und das abzweigen in unsere Recommendation API? Im Endeffekt muss ja jedes Datenpaket irgendwoher auch wissen, aus welcher Anwendung es kommt und aus welcher Funktion es zurückgegeben wird. Und da könnte diese Information könnte unsere Recommendation API auslesen und daraus dann die Recommendations erzeugen. Das heißt der gleiche Mechanismus, aber man kann das Ganze quasi aus der Software rausziehen, dass die Software den Katalog bereitstellen muss, was wie quasi eingestuft werden muss. Das brauche ich schon, oder? Das muss ich auch ggf per LLM aus dem Code erzeugen. Aber das muss nicht in der Software implementiert sein. Damit könnte sich das jeder selber nachbauen, wenn er nur Zugriff auf den Code hat, ohne das Upstream zwangsweise was ändern muss. Wenn Upstream was ändert, dann können sie diese feineren Mechanismen, die wir vorher besprochen haben, implementieren

## Response:
8.12.2026, 21:51:59 · gpt-6-thinking

Ja, das könnte die Integrationshürde erheblich senken. Ich würde dabei zwei Dinge trennen: **Woher stammt eine Speicherallokation?** Das lässt sich oft ohne Änderung der Anwendung beobachten. **Wie wichtig sind die Daten gerade?** Dafür brauchen wir zusätzlich eine Zuordnungsregel oder Laufzeitsignale. Ich prüfe die Linux-Andockpunkte für genau diese Kombination.

> **25 Websites durchsucht**
>
> 
>
> 13s nachgedacht

Ja. **Und ich glaube, damit haben wir gerade einen wesentlich interessanteren Architekturansatz gefunden\:** Wir könnten die Recommendation-API vollständig aus der Anwendung herauslösen und die semantischen Empfehlungen über einen externen Katalog zuordnen.

Damit wäre keine Änderung am Quellcode, keine Neukompilierung und keine Zustimmung der Upstream-Community erforderlich - jedenfalls für jene Anwendungen, bei denen wir genügend Informationen von außen beobachten können.

Es gibt dafür bereits konkrete Linux-Technologien. Allerdings müssen wir zwischen der **Herkunft einer Speicherallokation** und der **aktuellen Bedeutung ihrer Daten** unterscheiden.

## 1\. Deine Idee ist technisch durchaus umsetzbar

Mit eBPF und sogenannten *uprobes* können wir Funktionsaufrufe einer laufenden Anwendung beobachten. Über User-Space-Stack-Traces lässt sich häufig sogar nachvollziehen, welche Funktion eine Speicherallokation ausgelöst hat.

Das ist keine reine Theorie: Das existierende BCC-Werkzeug `memleak` verfolgt bereits `malloc`\-/`free`\-Aufrufe und ordnet sie ihren Stack-Traces zu. \[[bcc/man/man8/memleak.8 at master · iovisor/bcc](https://github.com/iovisor/bcc/blob/master/man/man8/memleak.8?utm_source=chatgpt.com); [Helper Function 'bpf\_get\_stackid'](https://docs.ebpf.io/linux/helper-function/bpf_get_stackid/?utm_source=chatgpt.com)\]

Unser Ansatz könnte also folgendermaßen aussehen\:

```svg
<svg viewBox="0 0 340 350" width="100%" xmlns="http://www.w3.org/2000/svg"><rect x="57" y="6" width="226" height="43" rx="8" fill="#64748b" fill-opacity=".12" stroke="#64748b" /><text x="170" y="24" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">Unveränderte Anwendung</text><text x="170" y="38" font-size="10" text-anchor="middle" fill="currentColor">malloc / mmap / interne Funktionen</text><path d="M170 49 V67" stroke="#64748b" stroke-width="1.5" /><path d="M166 62 L170 68 L174 62" fill="none" stroke="#64748b" /><rect x="57" y="70" width="226" height="43" rx="8" fill="#2563eb" fill-opacity=".12" stroke="#3b82f6" /><text x="170" y="88" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">eBPF / uprobes</text><text x="170" y="102" font-size="10" text-anchor="middle" fill="currentColor">PID · Call Stack · Pointer · Größe</text><path d="M170 113 V135" stroke="#64748b" stroke-width="1.5" /><rect x="5" y="137" width="150" height="68" rx="8" fill="#0d9488" fill-opacity=".11" stroke="#0d9488" /><text x="80" y="155" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">Recommendation-</text><text x="80" y="169" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">Katalog</text><text x="80" y="185" font-size="10" text-anchor="middle" fill="currentColor">Funktion → Priorität</text><text x="80" y="197" font-size="9" text-anchor="middle" fill="currentColor">manuell oder durch LLM</text><rect x="185" y="137" width="150" height="68" rx="8" fill="#64748b" fill-opacity=".1" stroke="#64748b" /><text x="260" y="155" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">Runtime-Signale</text><text x="260" y="174" font-size="10" text-anchor="middle" fill="currentColor">DAMON / PSI</text><text x="260" y="188" font-size="10" text-anchor="middle" fill="currentColor">Lifecycle-Events</text><path d="M170 121 H80 V137 M170 121 H260 V137" stroke="#64748b" stroke-width="1.5" fill="none" /><path d="M80 205 V222 H170 V240 M260 205 V222 H170" stroke="#64748b" stroke-width="1.5" fill="none" /><rect x="57" y="242" width="226" height="43" rx="8" fill="#0d9488" fill-opacity=".12" stroke="#0d9488" /><text x="170" y="259" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">Tiering-Controller</text><text x="170" y="273" font-size="10" text-anchor="middle" fill="currentColor">Semantik + Zustand + SLO</text><path d="M170 285 V302" stroke="#64748b" stroke-width="1.5" /><path d="M166 297 L170 303 L174 297" fill="none" stroke="#64748b" /><rect x="57" y="305" width="226" height="39" rx="8" fill="#64748b" fill-opacity=".12" stroke="#64748b" /><text x="170" y="323" font-size="12" font-weight="600" text-anchor="middle" fill="currentColor">Linux Memory Management</text><text x="170" y="336" font-size="10" text-anchor="middle" fill="currentColor">process_madvise / DAMOS / cgroup</text></svg>
```

**Der Recommendation-Katalog wäre dabei das Bindeglied zwischen Anwendungscode und externer Engine.**

## 2\. Wie dieser Katalog aussehen könnte

Stellen wir uns beispielsweise eine Dokumentenverarbeitungsanwendung vor.

Eine Offline-Analyse des Codes - durch einen Entwickler oder ein LLM - ermittelt folgende Zuordnungen\:

```yaml
application: document-service

rules:
  - function: "DocumentCache::allocate"
    priority: cold
    expected_lifetime: long

  - function: "DocumentProcessor::createBuffer"
    priority: critical
    expected_lifetime: short

  - function: "OcrWorker::allocateWorkspace"
    priority: background
    expected_lifetime: medium

lifecycle:
  - function: "DocumentProcessor::finish"
    action: lower_priority
```

Konzeptionelles Beispiel, keine bereits implementierte Syntax.

Unsere Engine lädt diesen Katalog.

Wenn nun `DocumentProcessor::createBuffer` Speicher reserviert, könnte ein uprobe den Funktionsaufruf erkennen. Ein weiterer Probe am Allocator erfasst den zurückgegebenen Pointer und die Speichergröße. Der Controller verknüpft die Informationen.

Wir haben jetzt\:

- Die Anwendung und ihren Prozess.
- Die funktionale Herkunft des Speichers.
- Den virtuellen Adressbereich, soweit erfassbar.
- Die zugeordnete Recommendation aus dem Katalog.

Damit könnten wir bestehende Linux-APIs verwenden, um bevorzugt bestimmte Bereiche zu reclaimen. `process_madvise()` erlaubt solche Hinweise sogar von einem externen, entsprechend berechtigten Prozess aus. \[[process\_madvise(2)](https://www.man7.org/linux/man-pages/man2/process_madvise.2.html?utm_source=chatgpt.com)\]

Und wenn die Software ihre Speicherbereiche später anders nutzt, können zusätzliche uprobes auf aussagekräftige Lifecycle-Funktionen reagieren.

## 3\. Allerdings gibt es einen entscheidenden Haken

Deine Vermutung, dass jedes Datenpaket seine Herkunft aus einer bestimmten Funktion kennen muss, stimmt nicht ganz.

Der Kernel weiß, welchem Prozess ein virtueller Speicherbereich gehört. Aber **eine Speicherseite enthält normalerweise keine dauerhafte Information darüber, welche C++-Funktion sie ursprünglich angefordert hat**\.

Die Herkunft kann zur Laufzeit bei einem Funktionsaufruf beobachtet werden. Sie wird aber nicht automatisch dauerhaft an den Speicherbereich angeheftet.

Und ein weiterer Punkt\:

Wenn `malloc()` 200 kleine Objekte in einer gemeinsamen 4-KiB-Seite unterbringt, könnten diese Objekte ganz unterschiedliche Empfehlungen besitzen.

Dann kann unser Controller nicht einfach einen einzelnen Bestandteil der Seite auslagern.

Das ist dieselbe *Hotness Fragmentation*, über die wir in der vorherigen Recherche gesprochen haben.

Daraus ergibt sich für mich eine Abstufung\:

| Integration | Änderung der Anwendung | Präzision |
|--------|--------|--------|
| eBPF + externer Katalog | Keine | Funktions- und Allocator-abhängig |
| `LD_PRELOAD` \+ Katalog | Keine Neukompilierung, aber Neustart unter Wrapper | Bessere Kontrolle über abfangbare Allocations |
| Bestehendes Plugin oder Runtime-Hook | Nur Plugin/Erweiterung | Oft bessere semantische Informationen |
| Native Recommendation-API | Quellcodeänderung | Gezielt |
| Spezielle Memory-Arenen | Tiefere Anpassung | Bessere Trennung auf Seitenebene |

Besonders interessant ist `LD_PRELOAD`\: Damit lassen sich bei dynamisch gelinkten Programmen Speicherfunktionen abfangen beziehungsweise Allocators austauschen. `jemalloc` und das frühere `libmemtier` nutzen entsprechende Mechanismen bereits. \[[Getting Started · jemalloc/jemalloc Wiki](https://github.com/jemalloc/jemalloc/wiki/getting-started?utm_source=chatgpt.com); [memkind/doc/libmemtier.7.md at master · memkind/memkind](https://github.com/memkind/memkind/blob/master/doc/libmemtier.7.md?utm_source=chatgpt.com)\]

Allerdings funktioniert das nicht uneingeschränkt bei statisch gelinkten Anwendungen, eigenen Allocators oder bestimmten Runtime-Umgebungen.

## 4\. Mein bevorzugter Ansatz wäre deshalb ein zweigeteiltes System

**A. Application Profiler &amp; Recommendation Catalog Builder**

Ein Werkzeug analysiert einmalig den Quellcode, gegebenenfalls zusammen mit Profiling-Daten, und erzeugt einen externen Katalog. Es identifiziert sinnvolle Funktionsgrenzen, Allokationsstellen, Datenklassen und Lifecycle-Ereignisse.

**B. Recommendation Runtime Adapter**

Ein separater Dienst lädt diesen Katalog, hängt sich über uprobes oder einen optionalen Allocator-Wrapper in die laufende Anwendung ein und liefert die abgeleiteten Empfehlungen an den eigentlichen Tiering-Controller.

Dadurch wäre die semantische API nicht mehr zwingend eine vom Programm verwendete Bibliothek. Sie wäre zunächst eine **standardisierte Kommunikationsschnittstelle zwischen Katalog, Adapter und Controller**\.

Die Softwareentwickler könnten später freiwillig native Hooks ergänzen, um die Präzision zu erhöhen.

Das würde einen wichtigen Vorteil schaffen: Ein Linux-Nutzer könnte die Integration einer Open-Source-Anwendung selbst entwickeln und als Katalog beziehungsweise Adapter veröffentlichen. Die übrigen Nutzer brauchen dann nur das passende Profil für ihre konkrete Anwendungsversion.

## 5\. Was ich als nächsten technischen Versuch machen würde

Ich würde zunächst überhaupt keine neue Recommendation-API in eine Anwendung einbauen.

Stattdessen würde ich mit einer unveränderten C/C++-Anwendung testen, ob wir mittels eBPF Folgendes zuverlässig erfassen können\:

1. Allokationsaufruf mit Call Stack.
2. Zurückgegebene Adresse und Größe.
3. Freigabe und Wiederverwendung des Speicherbereichs.
4. Zuordnung zu einer externen Recommendation-Klasse.
5. Überprüfung der tatsächlichen Seitennutzung mittels DAMON.

Erst danach würde ich in einer isolierten Testinstanz eine vorsichtige Reclaim-Steuerung zuschalten.

**Wenn das bereits gut funktioniert, hätten wir einen erheblich niedrigeren Einstiegspunkt als bisher gedacht.**

Die Architektur wäre dann nicht mehr nur *Application-Aware Memory Tiering*, sondern genauer\:

**Externally Instrumented, Application-Aware Memory Tiering.**

Dabei sehe ich die externe Katalog- und Adapterebene als neuen potenziellen Kern unseres Projekts. Die native Recommendation-API bleibt bestehen, wird aber zur optionalen, präziseren Erweiterung statt zur Voraussetzung.

Und genau diese Architektur würde ich jetzt vor der nächsten Implementierung priorisieren.

## Prompt:
8.12.2026, 21:59:33

@Deep Research 
Okay, dann mach noch eine Deep research zu dieser Idee. Bei dieser Deep Research geht es auch wieder darum, wer verfolgt solche Ansätze schon? Welche bestehenden Bausteine könnten wir wiederverwenden oder uns zumindest Mechanismen abschauen? Und ganz wichtig, was geht schon mit Linux Standardwerkzeugen und wo müssen wir wie tief in den Kernel oder sonst wohin reinentwickeln, um das möglichst gut umzusetzen?

## Response:
8.12.2026, 22:00:20 · gpt-6-2-instant

> **Untersuchte externe semantische Memory-Tiering-Mechanismen**
>
> 
>
> 53s nachgedacht

**Die dritte Deep Research wurde gestartet.** Unsere bisherigen Architekturüberlegungen und deine neuen Anforderungen sind vollständig in den Forschungsauftrag eingeflossen.

Den Forschungsplan und anschließend den vollständigen Bericht erhältst du direkt in Deep Research.

# Deep Research: Extern instrumentiertes, anwendungsbewusstes Recommendation Memory Tiering unter Linux

## Kurzfassung und Forschungsurteil

Die zentrale Hypothese dieser dritten Recherche lautet: **Semantische Speicherhinweise müssen nicht zwingend in der Zielanwendung implementiert sein.** Für einen relevanten Teil realer Linux-Anwendungen kann eine externe Schicht die Anwendung anhand einer versionsgebundenen Beschreibung beobachten, Speicherallokationen und Lifecycle-Ereignisse zuordnen und daraus dieselben unverbindlichen Recommendations erzeugen, die sonst eine native API liefern würde. Die Zielanwendung kann dabei unverändert bleiben. Linux besitzt dafür bereits überraschend viele Bausteine: uprobes/uretprobes und eBPF für die Beobachtung, Build-IDs und Debug-Informationen für die Versionsbindung, `process_madvise()` und DAMON/DAMOS für bestimmte Aktionen, cgroup v2 und MGLRU als systemweite Reclaim-Grundlage sowie PSI für Drucksignale. [^1]

Das Ergebnis ist allerdings **kein universeller transparenter Ersatz für native Anwendungshinweise**. Von außen lässt sich häufig feststellen, *wo* eine Allokation entstand und *wann* bestimmte Funktionen oder Phasen auftreten. Daraus lässt sich eine semantische Klasse ableiten. Von außen lässt sich aber nicht allgemein und verlustfrei erkennen, was der Inhalt jedes Objekts bedeutet, wann sich seine Bedeutung ohne beobachtbaren Funktionsübergang ändert oder wie mehrere semantisch unterschiedliche kleine Objekte innerhalb derselben 4-KiB-Seite getrennt behandelt werden sollten. OBASE bezeichnet genau dieses letztere Problem als *hotness fragmentation*: Allocator packen Objekte primär nach Größe, wodurch heiße und kalte Objekte auf denselben Seiten landen können. [^2]

Die Recherche findet **keine bestehende Arbeit, die exakt die gesamte vorgeschlagene Kombination** bereitstellt: Community-verteilbarer, versionsgebundener semantischer Katalog + externe Binary-Instrumentierung + Objekt/Region-Registry + standardisierte Recommendation-ABI + Kernel-Hotness/SLO-Feedback + vorhandene Linux-Aktuatoren + optionale höhere Integrationsstufen. Die einzelnen Bestandteile haben aber sehr starke Vorläufer. LLVM MemProf klassifiziert Heap-Allokationen anhand ihres vollständigen dynamischen Allokationskontexts; TCMalloc sammelt Lebensdauerprofile; BCC `memleak` korreliert Allokation, Pointer und Stack einer unveränderten Anwendung; Eden verwendet transparentes Tracing, um anschließend semantische Annotationen zu bestimmen; ExtMem ermöglicht anwendungsbewusstes Memory Management außerhalb der Anwendung; PageFlex delegiert Paging-Policy über eBPF; HeMem, TMO, DAMON und MGLRU zeigen verschiedene Formen transparenter Hotness- bzw. Drucksteuerung; OBASE und SOAR/ALTO zeigen wiederum, warum reine Seiten-Hotness nicht ausreicht. [^3]

**Das wichtigste technische Urteil ist deshalb:** Für einen ernsthaften ersten Prototyp ist kein eigener Kernel-Fork erforderlich. Der sinnvollste Einstieg ist ein Userspace-System auf Stock Ubuntu mit gezielten uprobes/uretprobes, einem streng deklarativen externen Katalog, einer Objekt-/Regionsregistry, DAMON beziehungsweise anderen Runtime-Signalen und `process_madvise()` für konservative einmalige Aktionen. Ein Neustart der Anwendung ist für diese erste Stufe nicht grundsätzlich erforderlich; beim Attach können jedoch bereits existierende Heap-Objekte normalerweise nicht vollständig rekonstruiert werden. Ein Wrapper-Neustart mit `LD_PRELOAD` eröffnet danach eine zweite, deutlich mächtigere Stufe, weil Allocation Interposition und sogar eine Neuordnung in getrennte Arenen möglich werden können. Erst wenn Messungen zeigen, dass fehlende persistente regionsbezogene Priorität oder fehlende Page-Purity den Nutzen begrenzen, lohnt sich eine kleine Kernel- oder Runtime-Erweiterung. [^1]

Damit verändert sich auch die Rolle der bisher diskutierten Recommendation-API. Sie sollte **nicht primär als Bibliothek betrachtet werden, die jede Anwendung einbauen muss**, sondern als gemeinsames semantisches ABI zwischen mehreren Informationsquellen und dem Controller:

```text
                         ┌──────────────────────────┐
                         │ Recommendation semantics │
                         │ critical / normal / cold │
                         │ reclaimable / soon-used  │
                         └─────────────┬────────────┘
                                       │
             ┌─────────────────────────┼─────────────────────────┐
             │                         │                         │
    Native application API    External catalogue adapter    Runtime/plugin
         optional               no source changes             optional
             │                         │                         │
             └─────────────────────────┼─────────────────────────┘
                                       ▼
                           Recommendation Controller
                           + confidence / lifetime
                           + DAMON / PSI / refaults
                           + workload SLO
                                       │
                                       ▼
                    Stock-Linux actuators where sufficient
                process_madvise / DAMOS / cgroup / NUMA etc.
```

Die native API wäre damit die **präziseste**, aber nicht mehr die **notwendige** Integrationsstufe.

### Forschungsurteil nach Integrationsstufe

| Stufe | Zielanwendung ändern? | Neustart? | Was realistisch erreichbar ist | Hauptgrenze |
|---|---:|---:|---|---|
| Externe uprobes + Katalog | Nein | Nein | Neue Allokationen, Call-Sites, ausgewählte Lifecycle-Ereignisse, semantische Ableitung | Bestehender Heap beim Attach; Objektmischung |
| Externe Instrumentierung ab Prozessstart | Nein | Ja | Vollständigeres Lifecycle-Tracking ab Start | weiterhin keine echte Semantik ohne Profil |
| `LD_PRELOAD` / Allocator-Wrapper | Nein | Ja | Interposition, Klassifikation, eventuell Arena-/Page-Separation | nicht universell; eigene/statische Allocator |
| Plugin / Runtime Adapter | Kein Core-Patch | meist Ja | reichere Semantik | anwendungsspezifische Schnittstelle |
| Native Recommendation API | Ja | Build nötig | explizite Semantik, niedriger Overhead | Upstream-/Build-Hürde |
| Compiler/Allocator-Arenen | Ja | Build nötig | hohe Page-Purity | höchste Integrationskosten |
| kleiner Kernel-Patch | Anwendung nein | Reboot/Kernel nötig | bessere Aktuation/Policy-Hooks | löst Semantik nicht |
| eigener Pager/Fork | Anwendung unterschiedlich | Ja | maximale Kontrolle | hoher Entwicklungs-/Betriebsaufwand |

Diese Abstufung entspricht auch den Grenzen vorhandener Forschung: ExtMem erreicht externe anwendungsbewusste Speicherverwaltung, benötigt für seine Architektur aber kleine Kerneländerungen und übernimmt wesentlich mehr Paging-Mechanik; PageFlex erweitert den Kernel um programmierbare Paging-Hooks; OBASE greift Compiler und Runtime an; Eden verlangt letztlich Annotationen; TMO bleibt transparent, kennt dafür aber keine Anwendungsemantik. [^4]

## Verwandte Arbeiten und tatsächliche Neuheitslücke

Die Related-Work-Landschaft lässt sich am besten danach sortieren, **welches fehlende Puzzleteil** eine Arbeit bereits löst. Keines der Systeme muss deshalb als direkter Konkurrent verstanden werden; mehrere sind eher Komponentenlieferanten oder Architekturvorbilder.

### Allocation Context und Objektlebensdauer

**LLVM MemProf/MemPGO** ist für diesen Ansatz besonders bedeutsam. MemProf ordnet Heap-Statistiken nicht nur einer statischen `malloc`-Zeile zu, sondern einem vollständigen dynamischen *allocation context*, also dem Call-Stack, der zur Allokation geführt hat. Das Profil enthält unter anderem Anzahl und Volumen von Allokationen, Lebensdauer, Zugriffsanzahl und Access-Density; MemPGO kann solche Informationen anschließend compilerseitig für Heap- und Datenlayout-Optimierungen verwenden. Die Ähnlichkeit mit unserem Katalog ist konzeptionell stark: **Ein Call-Kontext ist ein stabilerer semantischer Schlüssel als lediglich „malloc wurde aufgerufen“.** Der Unterschied besteht darin, dass MemProf Teil eines Profiling-/Recompile-Workflows ist, während unser Katalog dieselbe Art Identität zur Laufzeit auf einer bereits vorhandenen Binary verwenden soll. [^3]

**TCMalloc** zeigt, dass Lebensdauerprofile in Produktionsallocatoren praktikabel sind. Seine aktuelle Dokumentation beschreibt statistisches Allocation Sampling und ein Lifetime-Profil, das sowohl vollständig beobachtete als auch zum Ende der Messung noch lebende Objekte erfasst. Für gesampelte kleine Allokationen isoliert TCMalloc die Probe sogar auf eigene native Seiten und verwendet `MADV_NOHUGEPAGE`, wodurch deren Residency getrennt beobachtbarer wird. Das ist für unser Projekt doppelt interessant: Sampling reduziert Tracking-Kosten, und die Isolation zeigt empirisch, wie stark Page-Purity die Aussagekraft von Objektprofilen beeinflusst. [^5]

Die von TCMalloc zitierte Arbeit **Learning-based Memory Allocation for C++ Server Workloads** verfolgt ebenfalls den Gedanken, dass Aufrufkontexte Lebensdauerklassen vorhersagen können. Damit ist die Idee „Offline-Profiling klassifiziert zukünftige Allokationen nach Herkunft“ keineswegs neu. Neu wäre eher, diese Klassifikation als **externes, distributionsfähiges Recommendation-Profil** zu verwenden, das weder einen bestimmten Allocator noch einen Recompile voraussetzt.

**jemalloc** liefert wiederum die zwei Mechanismen, die für eine spätere Wrapper-Stufe besonders wertvoll sind: Heap-Profiling mit Backtraces sowie mehrere Arenen und explizite Arena-Auswahl beziehungsweise Extent Hooks. Das bedeutet nicht, dass ein unverändertes Programm automatisch semantische Arenen verwendet; ein Wrapper könnte aber beim Prozessstart Allokationskontexte klassifizieren und klassifizierte Objekte mittels jemalloc-APIs auf unterschiedliche Arenen lenken. Das wäre ein plausibler Weg, die rein externe Beobachtung später um Page-Purity zu erweitern. [^6]

### Externe Heap- und Binary-Instrumentierung

**BCC `memleak` ist der direkteste Beweis, dass der elementare Trackingpfad auf Stock Linux funktioniert.** Für einen einzelnen Prozess instrumentiert es die libc-Funktionen `malloc`, `calloc`, `realloc`, `posix_memalign`, `valloc`, `memalign`, `pvalloc`, `aligned_alloc` und `free`, führt Allokationen und Freigaben zusammen und speichert Call-Stacks. Das Tool kann an eine PID angehängt werden und besitzt eine Sampling-Option; seine eigene Dokumentation warnt vor erheblichem Overhead bei sehr hoher Allokationsrate. Genau deshalb sollte unser Runtime-Adapter nicht einfach permanent „alle mallocs mit vollständigem Stack“ verfolgen, sondern möglichst gezielt an semantisch relevante interne Funktionen beziehungsweise große Allokationen andocken. [^1]

**Heaptrack** zeigt denselben Informationspfad mit einem anderen Instrumentierungsmodell: Es zeichnet Allokationen mit Stack-Traces auf und kann sich auch an bereits laufende Prozesse anhängen. Das macht es besonders interessant als **Offline-Kataloggenerator oder Validierungswerkzeug**, weniger als dauerhafte Produktionskomponente. Der Attach-Modus hängt zudem von ptrace-Berechtigungen ab. [^7]

**DynamoRIO** und **Intel Pin** sind Alternativen, wenn eBPF/uprobe-Instrumentierung nicht genug Ausdruckskraft besitzt. DynamoRIO beschreibt sich als transparentes dynamisches Binärinstrumentierungsframework für unveränderte Anwendungen auf Stock-Betriebssystemen und unterstützt Linux-Attach mittels ptrace. Intel Pin kann ebenfalls an laufende Prozesse angehängt werden und Instrumentierung auf Instruktions-, Trace- oder Routineebene durchführen. Der Preis ist ein wesentlich stärkerer Eingriff in den Ausführungspfad als bei punktuellen uprobes. Für den produktiven Standardpfad wären sie daher eher Fallbacks für schwer instrumentierbare Anwendungen oder Offline-Profiling als erste Wahl. [^8]

Die wichtige Abgrenzung lautet: **Dynamic Binary Instrumentation kann mehr beobachten, aber sie erzeugt keine fehlende Semantik.** Wenn im Programm kein beobachtbarer Zustand existiert, aus dem „dieses Objekt wird in 50 ms kritisch“ ableitbar ist, hilft auch Instruktionsinstrumentierung nicht automatisch. Sie kann höchstens reichere Signale bereitstellen.

### Application-aware und externe Memory Manager

**ExtMem** ist einer der stärksten verwandten Ansätze. Es verlagert anwendungsbewusste Memory-Management-Policy in Userspace und kann damit Anwendungen verwalten, ohne deren Sourcecode zu ändern. Seine Architektur verwendet `userfaultfd` und übernimmt jedoch deutlich mehr Verantwortung für Fault Handling und Backing Storage als unser geplanter Controller; die Autoren mussten außerdem kleine Änderungen an Linux vornehmen. ExtMem beweist somit, dass „application-aware, aber außerhalb der Anwendung“ ein tragfähiges Forschungsmodell ist, ist aber kein fertiger Stock-Linux-Baustein für unser leichteres Recommendation-Modell. [^4]

**Eden** liegt semantisch näher an der nativen Integrationsstufe. Die Entwickler verwenden zunächst ein transparent über `LD_PRELOAD` arbeitendes Fault-Tracing-Werkzeug, um relevante Codepositionen zu finden; danach werden nur wenige Annotationen in den Anwendungscode eingefügt. Das ist fast genau der **Offline-Discovery-Teil** unseres geplanten Workflows. Der Unterschied ist, dass wir versuchen wollen, zumindest eine grobere Version dieser Annotationen über einen externen versionsgebundenen Katalog zu halten, statt die Binary neu zu bauen. [^9]

**AIFM** repräsentiert das andere Ende: eine eng mit der Anwendung integrierte Far-Memory-API. AIFM zeigt den Performancewert reichhaltiger Semantik, setzt aber wesentlich tiefere Anwendungsänderungen voraus. Für unser Projekt ist das ein oberes Referenzniveau dafür, was externe Instrumentierung vermutlich nie vollständig erreichen wird. [^10]

### Flexible und transparente Paging-Systeme

**PageFlex** delegiert Linux-Paging-Policy über eBPF an Userspace und stellt dafür Kernelzustand und Paging-Ereignisse bereit. Die Arbeit ist für unser Projekt ein sehr wichtiges Architekturvorbild: Der Kernel behält Mechanismen, während die Policy flexibler wird. PageFlex sollte jedoch nicht fälschlich als heute universell vorhandene Standard-eBPF-MM-API verstanden werden; die Arbeit bringt eigene Paging-Hooks beziehungsweise Forschungsmechanismen mit. Für unsere erste Stufe ist daher die Idee wiederverwendbar, nicht die Annahme, dass beliebige PageFlex-Hooks bereits auf jedem Ubuntu vorhanden sind. [^11]

**DAMON/DAMOS** ist dagegen realer Stock-Linux-Unterbau. DAMON überwacht Zugriffsverhalten auf Regionen, während DAMOS regelbasierte Aktionen wie `willneed`, `cold`, `pageout`, `lru_prio`, `lru_deprio` oder – je nach Operations Set – Migration anwenden kann. Die sysfs-Steuerung ist für privilegierte Userspace-Programme gedacht. Damit eignet sich DAMON sehr gut als **unabhängige Wahrheitsquelle für aktuelle Page-Hotness**, sollte aber nicht mit unserer semantischen Katalogebene vermischt werden. [^12]

**TMO** und ähnliche produktionsnahe transparente Systeme sind die entscheidende Baseline. Ihr Grundprinzip ist: Druck und Performance werden beobachtet, der Kernel reclaimt transparent, ohne dass die Anwendung ihre Daten klassifiziert. Unser System muss deshalb nicht beweisen, dass Semantik prinzipiell funktioniert, sondern dass **Semantik zusätzlich zu einer starken transparenten Baseline messbaren Nutzen bringt**. Ein Ergebnis „A3 ist nicht besser als A1“ wäre wissenschaftlich relevant und würde gegen die zusätzliche Integrationskomplexität sprechen.

**MGLRU** verbessert Linux-Reclaim durch Generationen, Access-Recency und Refault-Feedback. Das ist erneut kein Konkurrent zur semantischen Schicht, sondern der Kernelmechanismus, gegen den beziehungsweise auf dem diese Schicht laufen muss. Eine Recommendation „cold“ darf beispielsweise nicht blind stärker gewichtet werden als aktuelle gegenteilige Laufzeitdaten. [^13]

### Objekt- und Performance-Semantik jenseits von Hotness

**OBASE** ist wahrscheinlich das wichtigste Warnsignal für die externe Variante. Die Arbeit identifiziert Hotness Fragmentation als grundlegendes Problem: aktive Seiten können großteils aus kalten Bytes bestehen, weil heiße und kalte Objekte gemeinsam gepackt werden. OBASE löst dies mit einer Compiler-/Runtime-Schicht, die Objekte anders organisiert. Das bedeutet für unser Projekt: Selbst perfekte externe Klassifikation eines Objekts garantiert noch keine gute pagebasierte Aktuation. [^2]

**Tiered Memory Management Beyond Hotness (SOAR/ALTO)** stellt noch eine zweite Grundannahme infrage: häufige Nutzung ist nicht automatisch gleichbedeutend mit hohem Performancewert. Die Arbeit verwendet eine anwendungsorientiertere Leistungsmetrik und verbindet Profiling, Objektallokation und Page Migration. Für unsere Architektur folgt daraus, dass `observed_hotness` und `semantic_importance` getrennte Felder bleiben müssen. [^14]

**HeMem** verfolgt dagegen transparente Profilierung über Hardwareereignisse und eine Userspace-Policy für DRAM/NVM-Tiering. Es ist ein gutes Vorbild dafür, Zugriffsbeobachtung und Policy außerhalb der Anwendung zu halten, aber kein semantischer Katalogansatz. Hardware-Sampling über `perf mem`, Intel PEBS oder AMD IBS kann für unser System daher ein optionaler Evidenzkanal sein, nicht die primäre semantische Quelle.

### Related-Work-Matrix

| System/Mechanismus | Unveränderte Anwendung | Allocation-Kontext | explizite Semantik | Page-Hotness | externe Policy | Page-/Objekt-Reorganisation | direkte Wiederverwendung |
|---|---:|---:|---:|---:|---:|---:|---|
| BCC `memleak` | Ja | Ja | Nein | Nein | Nein | Nein | **hoch** für Tracking-Muster |
| heaptrack | Ja | Ja | Nein | Nein | Nein | Nein | hoch für Offline-Profiling |
| LLVM MemProf | Nein, Profilbuild | **Ja, tief** | abgeleitet | Ja/Profil | Compiler | Ja | konzeptionell/Formate |
| TCMalloc profiling | Allocator nötig | Ja | Lebensdauer | teilweise | Allocator | teilweise | konzeptionell |
| jemalloc | Wrapper/Link | Profil | Nein | indirekt | Allocator | **Arenen** | hoch für A4 |
| DAMON/DAMOS | Ja | Nein | Nein | **Ja** | Ja | Seitenebene | **hoch** |
| MGLRU | Ja | Nein | Nein | recency | Kernel | Seitenebene | Baseline |
| ExtMem | Ja | nicht Kernidee | App-spezifisch | Policyabhängig | **Ja** | Paging | Architekturvorbild |
| Eden | zunächst ja, final Annotationen | Fault-Sites | **Ja** | ja | Runtime | teilweise | Discovery-Vorbild |
| PageFlex | Ja | Nein | Policy | **Ja** | **Ja** | Seite | Kernel-Erweiterungsvorbild |
| OBASE | Nein | Objektbewusst | indirekt | ja | Runtime | **Ja** | Page-Purity-Vorbild |
| SOAR/ALTO | Integration nötig | Objekt/Profile | Performancewert | ja | ja | ja | Bewertungsmodell |
| vorgeschlagener Ansatz | **Ja** | **Ja** | externer Katalog | DAMON/perf | **Ja** | optional A4/A5 | Kombination |

Die Neuheitsbehauptung sollte deshalb bewusst eng formuliert werden: **Nicht** „erstes application-aware memory management“, **nicht** „erstes allocation-site-aware memory management“ und **nicht** „erstes transparentes Memory Tiering“. Die plausible Forschungslücke ist die Kombination einer **externen, versionsgebundenen semantischen Profil-/Katalogschicht mit unveränderter Binary**, aus der standardisierte Soft-Hints für einen Linux-Controller erzeugt werden, wobei native Hints dieselbe ABI später präziser bedienen können. Diese Recherche ist keine Patent- oder Freedom-to-Operate-Prüfung.

## Machbarkeit auf Stock Linux und die harte Grenze der Beobachtbarkeit

### Was der Kernel tatsächlich weiß

Linux kennt den Prozess, seine virtuellen Speicherbereiche, VMAs, Seitenzustände und verschiedene Access-/Reclaim-Signale. Der Kernel speichert aber **nicht allgemein an jeder Heap-Seite dauerhaft „diese Bytes wurden von Funktion X für Datenstruktur Y angefordert“**. Diese Beziehung muss beim Ereignis beobachtet oder aus einer Runtime rekonstruiert werden.

Für klassische dynamische C/C++-Allokationen ist der Grundmechanismus gut machbar:

```text
Thread enters allocation function
        │
        ├─ uprobe: capture requested size / semantic context / TID
        │
allocation executes
        │
        └─ uretprobe: capture returned pointer
                       │
                       ▼
          registry[pid, address] =
              {size, allocation_context, semantic_class, generation}
```

BCC `memleak` implementiert dieses Muster bereits für libc-Allocator: Argumente werden am Eintritt gespeichert, der Rückgabepointer beim Return erfasst, anschließend wird der Pointer mit Größe und Stack verknüpft; beim `free()` wird der Eintrag entfernt. [^1]

Targeted uprobes können noch besser sein als globales `malloc`-Tracing. Kernel-uprobes werden an einen Offset beziehungsweise ein Symbol in einem Userspace-ELF gebunden; libbpf unterstützt normale uprobes, uretprobes und Multi-Attach. Damit kann ein Katalog beispielsweise an `do_item_alloc_pull()` in Memcached hängen, anstatt Millionen generischer libc-Allokationen zu verfolgen. Das reduziert Events und erhöht gleichzeitig die semantische Aussagekraft. [^15]

### Welche Speicherarten wie gut erfassbar sind

| Speicherart | externe Zuordnung | Bewertung |
|---|---|---|
| `malloc/new/calloc/realloc/free` | gut, wenn relevante Allocator-Grenze sichtbar ist | beste Ausgangslage |
| große `mmap`/`munmap`-Regionen | sehr gut | besonders attraktiv für frühen PoC |
| interne Pool-/Slab-Allocator | gut, **wenn interne Funktionen probe-fähig sind** | targeted uprobes statt libc |
| statische/globale Daten | keine Allocation-Lifecycle-Events | über ELF-Segmente/Symbole, nicht Heap-Registry |
| Stack | thread-/framegebunden, flüchtig | für Tiering kaum sinnvoll |
| File-Page-Cache | nicht als Heap-Objekt der Anwendung modelliert | gesonderte File-/I/O-Semantik |
| POSIX/shared memory | Mapping beobachtbar; Ownership/Semantik komplex | COW/shared-policy nötig |
| GC-Heaps | native Allocation-Adressen oft nicht dauerhaft stabil | Runtime-Integration bevorzugt |
| JIT-Code/managed Runtimes | Symbole und Objekte können dynamisch entstehen/verschoben werden | externe generische Variante schwach |
| GPU-/device-managed memory | anderer Mechanismus | außerhalb des ersten Scopes |

Die externe Variante ist daher am stärksten für **native Anwendungen mit großen oder zumindest identifizierbaren Allokationsdomänen**, stabilen internen Funktionen und nichtbewegenden Objekten. Ein Java-, .NET- oder kompaktierender GC-Heap kann ein Objekt verschieben, ohne dass ein generischer libc-Probe diesen semantischen Übergang sinnvoll erfasst; dort wäre eine Runtime-Schnittstelle wahrscheinlich die bessere „optionale höhere Stufe“.

### Attach an bereits laufende Prozesse

Das Attach an einen laufenden Prozess ist technisch möglich. BCC und heaptrack unterstützen PID-basiertes Runtime-Attach; DynamoRIO und Pin ebenfalls. [^1]

Aber **Attach ist nicht gleich vollständige Rekonstruktion**. Ein uprobe sieht nur Ereignisse, die nach dem Attach stattfinden. Wenn ein 20-GB-Heap bereits existiert, weiß die Engine aus `/proc/<pid>/maps` zwar, welche virtuellen Bereiche gemappt sind, aber nicht generisch, aus welchen einzelnen Allokationen und semantischen Klassen sie bestehen. Deshalb sind zwei Modi nötig:

**Passive live attach:** Nur neue Allokationen und beobachtete Lifecycle-Transitions erhalten semantische Confidence. Vorbestehende Seiten bleiben `UNKNOWN` und dürfen nicht aggressiv aufgrund des Katalogs reclaimed werden.

**Restart-under-observation:** Anwendung bleibt binär unverändert, wird aber von Prozessstart an instrumentiert. Dadurch ist die Registry weit vollständiger. Für reproduzierbare A/B-Benchmarks sollte dies der bevorzugte A3-Modus sein, auch wenn „ohne Neustart“ technisch als schwächerer Betriebsmodus erhalten bleibt.

### Call-Stacks, Inlining und Binary-Versionierung

Ein Stack ist nicht automatisch gleich Source-Stack. Optimierung, Inlining, Tail Calls, fehlende Frame Pointer, LTO, Strippen von Symbolen und unterschiedliche Distribution-Builds verändern die beobachtbare Struktur. Deshalb darf ein Katalog nicht einfach „Memcached 1.6.x → Funktionsname“ enthalten.

Die robuste Identität sollte auf **ELF Build-ID + Binary/DSO + Offset beziehungsweise verifiziertem Symbol** basieren. Debug-Informationen können offline zur Source-Zuordnung dienen. `debuginfod` wurde genau für die Build-ID-basierte Beschaffung von ELF-, Debug- und Quelldaten geschaffen; Ubuntu stellt entsprechende Debug-Infrastruktur bereit. Ein semantisches Profil kann dadurch auf Source-Ebene relativ stabil bleiben, während eine separate *probe binding*-Datei die konkrete Distribution-Binary bindet. [^3]

Daraus folgt eine wichtige Formatentscheidung:

```text
semantic-profile.yaml
    "Query workspace is critical while query executes"

          │ compiled/bound offline

          ▼

probe-binding-ubuntu26.04-amd64-buildid-XYZ.yaml
    "function is image postgres + offset 0x..."
    "argument 0 = MemoryContext*"
```

Ein Profil darf nur aktiviert werden, wenn seine Binary-Identität passt. „Version 18“ allein reicht nicht; Distributionen patchen und kompilieren unterschiedlich.

### ASLR und Adressen

ASLR ist für uprobes lösbar, weil die Probe an Datei/Offset beziehungsweise Symbol gebunden wird und der Kernel die Laufzeitabbildung des jeweiligen Prozesses berücksichtigt. Problematischer sind dynamische beziehungsweise JIT-generierte Funktionen und nachträglich geladene DSOs. Der Adapter muss daher Prozess- und Mapping-Lifecycle beobachten und Bindings gegebenenfalls beim Laden neuer Libraries aktivieren.

Pointer-Reuse ist ein größeres Korrektheitsproblem. Ein Pointer `0x1234...` kann nach `free()` später einer anderen Allokation gehören. Registry-Einträge brauchen daher mindestens eine **Generation beziehungsweise Allocation-ID**, nicht nur `(pid,address)`. `realloc()` muss als eigener Übergang behandelt werden, weil Adresse und Größe gleich bleiben oder sich ändern können.

### Eventverlust und Reentrancy

Die Engine darf nie so tun, als sei ein lückenhafter Trace vollständig. Wenn Ringbuffer-Events verloren gehen oder ein Probe während starker Last ausgelassen wird, muss die betroffene Region auf `UNKNOWN` beziehungsweise geringe Confidence fallen. Das ist gerade bei aktiven Reclaim-Aktionen sicherheitskritisch.

Ein praktisches Design ist daher:

```text
confidence =
    binary_match
  × hook_coverage
  × lifecycle_completeness
  × event_stream_health
  × page_purity
  × profile_validation
```

Das ist ein vorgeschlagenes Projektmodell, kein Linux-Standard.

Für sehr hochfrequente Allokatoren empfiehlt sich entweder Sampling, targeted hooks oder Aggregation im BPF-Programm. BCC weist ausdrücklich darauf hin, dass vollständiges Allocation/Free-Tracing erheblichen Overhead verursachen kann; TCMalloc verwendet aus genau diesem generellen Kostenproblem statistisches Sampling. [^1]

### USDT als „kostenloser Glücksfall“

Anwendungen, die bereits USDT/SDT-Probes besitzen, sind besonders attraktiv. Solche statischen Probe Points werden in die Binary eingebettet und können in normaler Ausführung sehr leichtgewichtig sein; Tools können sie später aktivieren. Für unser Projekt sind sie ideal, weil die Anwendung nicht für uns geändert wurde, aber dennoch semantische Lifecycle-Punkte offenlegt.

Ein externer Katalog sollte daher in dieser Priorität matchen:

```text
bestehender USDT-Probe
    > stabiler interner Funktionshook
    > allocator wrapper / exported allocator function
    > call-stack signature
    > globale malloc sampling
    > DBI fallback
```

### `LD_PRELOAD` als Zwischenstufe

`LD_PRELOAD` erlaubt bei dynamisch gelinkten ELF-Programmen das Vorladen einer Shared Library und damit Symbolinterposition. Die glibc-Dokumentation weist zugleich darauf hin, dass ein unvollständiger Allocator-Ersatz problematisch sein kann; statisch gelinkte Binaries fallen aus diesem Modell heraus. [^16]

Für unser Projekt ist `LD_PRELOAD` deshalb nicht bloß eine andere Beobachtungsmethode. Es eröffnet eine neue Fähigkeit: **Allokationsentscheidungen vor der tatsächlichen Allokation beeinflussen.**

Ein Wrapper könnte beispielsweise:

```c
malloc(size)
  -> capture lightweight return-address/context
  -> catalogue classifier
  -> critical: mallocx(size, MALLOCX_ARENA(fast_arena))
  -> cold:     mallocx(size, MALLOCX_ARENA(cold_arena))
```

Die Idee ist technisch plausibel, aber nicht universell. Anwendungen mit eigenem Slab-Allocator, statischer Verlinkung, direktem `mmap`, custom `new`, Runtime-Heaps oder Annahmen über einen bestimmten Allocator können den Wrapper umgehen oder inkompatibel sein. Zudem verändert der Ersatz des Allocators selbst Performance und Speicherlayout; A4 muss daher als eigener experimenteller Arm gelten und darf nicht mit A3 vermischt werden.

### Hardware Sampling

`perf mem`, PEBS und IBS können Zugriffsadressen statistisch erfassen und ergänzen damit DAMON. Ihre Stärke ist geringe semantische Invasivität; ihre Schwäche ist Sampling. Sie können beweisen, dass Seiten oder Adressen tatsächlich genutzt werden, nicht *warum* sie genutzt werden. In einem späteren System könnten sie daher den Confidence-Wert eines Katalogeintrags erhöhen oder falsche/stale Hints erkennen, aber sie sollten nicht der alleinige Semantic Classifier sein.

### Privilegien und produktives Ubuntu

`process_madvise()` verwendet einen `pidfd`; für das Advisen eines anderen Prozesses verlangt Linux seit 5.12 einen ptrace-Zugriffscheck und zusätzlich `CAP_SYS_NICE`. Unterstützte Remote-Advice-Werte umfassen `MADV_COLD`, `MADV_PAGEOUT`, `MADV_WILLNEED` und `MADV_COLLAPSE`. Das ist eine relevante Sicherheitsgrenze: Der Recommendation-Daemon sollte nicht pauschal als unbeschränkter Root-Prozess entworfen werden, sondern nur die minimal nötigen Rechte erhalten. [^17]

Für eBPF hängen Rechte zusätzlich von Kernelkonfiguration, BPF-/Perf-Berechtigungen, `unprivileged_bpf_disabled`, ptrace/Yama, Secure-Boot-Lockdown und AppArmor ab. Ein seriöser Installer braucht daher einen **Feature Probe**, keinen Versionsvergleich allein.

Stand 8. Dezember 2026 führt Canonical für Ubuntu 24.04 LTS weiterhin den GA-Kernel 6.8 und für 24.04.5 HWE Kernel 7.0; Ubuntu 26.04 LTS verwendet ebenfalls einen 7.0-GA-Kernel. Diese Kernelstände sind ausreichend modern, um die hier betrachteten etablierten Mechanismen grundsätzlich zu untersuchen, aber die konkrete Ubuntu-Kernel-Config muss zur Laufzeit geprüft werden. [^18]

Ein Feature-Probe sollte mindestens prüfen:

```text
kernel + CONFIG_BPF / uprobes / BTF availability
DAMON sysfs availability
MGLRU runtime state
cgroup v2 memory controller
process_madvise syscall
pidfd support
ptrace/Yama restrictions
BPF/perf permissions
lockdown mode
target ELF build-id
probe symbol/offset validation
swap + zswap configuration
```

## Objekt-zu-Seite-Mapping und Aktuation

Hier liegt die schwierigste Grenze des gesamten Ansatzes. **Allocation-Semantik ist objekthaft; Linux-Reclaim ist weitgehend seitenhaft.**

Angenommen:

```text
4 KiB page
┌───────────────────────────────────────────────────┐
│ critical object │ cold object │ unknown │ cold   │
└───────────────────────────────────────────────────┘
```

Die Engine kann nicht guten Gewissens die Seite mit `MADV_PAGEOUT` behandeln, nur weil 70 % ihrer Bytes als kalt klassifiziert wurden. Ein Zugriff auf das kritische Objekt würde denselben Page Fault verursachen.

### Konservative Page-Aggregation

Für den ersten Prototyp sollte die Policy deshalb **absichtlich asymmetrisch** sein:

```text
wenn irgendein live CRITICAL-Objekt eine Seite überlappt:
    Seite nicht semantisch pageouten

sonst wenn unbekannte Bytes > threshold:
    keine aggressive semantische Aktion

sonst wenn alle bekannten live Objekte RECLAIMABLE/COLD:
    Kandidat für COLD/PAGEOUT

sonst:
    neutral
```

Dies ist ein vorgeschlagener Sicherheitsmechanismus, kein Kernelverhalten.

Zusätzlich sollte jede Seite eine *purity* und *coverage* erhalten:

```text
coverage =
    known_live_bytes / mapped_application_bytes

purity(class X) =
    known_bytes_of_X / known_live_bytes
```

Ein `COLD`-Hint darf beispielsweise erst bei hoher Coverage und hoher Cold-Purity aktiv werden. Diese Schwellen müssen experimentell bestimmt werden.

### Large Allocations zuerst

Diese Logik spricht klar dafür, den ersten PoC **nicht auf Millionen kleiner gemischter Objekte** zu optimieren. Große `mmap`-Regionen, große Workspace-Buffer, Memory Context Blocks oder Slab-Seiten sind besser, weil deren virtuelle Seiten einer semantischen Klasse wesentlich sauberer zugeordnet werden können.

Das erklärt auch, warum ein einfacher `malloc`-Interceptor zwar leicht zu demonstrieren ist, aber nicht unbedingt den besten wissenschaftlichen Test ergibt.

### THP

Transparent Huge Pages verschärfen das Problem: Ein 2-MiB-Folio kann noch viel mehr unterschiedliche Objektklassen enthalten. DAMOS besitzt in bestimmten Operations Sets Aktionen für `hugepage` und `nohugepage`, aber eine externe `process_madvise()`-Steuerung bietet nicht sämtliche `madvise()`-Operationen für fremde Prozesse. [^19]

Daraus folgt: THP darf im Experiment nicht einfach ignoriert werden. Man sollte A3 sowohl mit dem distroüblichen Zustand als auch – als kontrollierten Experimentfaktor – mit geeigneter THP-Konfiguration messen. Ein späterer `LD_PRELOAD`-Adapter könnte für eigene, sauber klassifizierte Mappings selbst `MADV_NOHUGEPAGE` verwenden; der rein externe Attach-Controller kann das nicht generell über `process_madvise()` erzwingen.

### Shared mappings und COW

Ein virtueller Adressbereich kann geteilt sein. Empfehlungen eines Prozesses dürfen daher nicht naiv als exklusive Ownership interpretiert werden. Für den ersten PoC sollte aktive semantische Aktuation auf private anonymous mappings beziehungsweise klar verstandene Mappingtypen beschränkt werden.

Bei COW kann sich die physische Seite nach einem Write ändern, während die virtuelle Region gleich bleibt. Das spricht zusätzlich dafür, die semantische Registry primär an **virtuelle Bereiche des Zielprozesses** zu binden und physische Seitendetails nur als vorübergehende Telemetrie zu behandeln.

### Stock-Aktuatoren

`process_madvise()` ist für unseren A3-Prototyp wahrscheinlich der sauberste externe Aktuator. Remote sind unter anderem `MADV_COLD`, `MADV_PAGEOUT` und `MADV_WILLNEED` vorgesehen. `MADV_PAGEOUT` versucht, die betreffende Seitengruppe zu reclaimen; `MADV_COLD` markiert sie als weniger aktiv; `MADV_WILLNEED` signalisiert erwartete Nutzung. Diese Aktionen sind **Advisory- beziehungsweise Reclaim-Aktionen, keine dauerhafte semantische Priorität**. [^17]

DAMOS kann dieselben Arten von Aktionen mit Access-Pattern-Regeln verbinden und besitzt zusätzlich unter bestimmten Operations Sets `lru_prio`/`lru_deprio`. DAMON sollte deshalb als zweiter Aktuator-/Policy-Pfad evaluiert werden, insbesondere wenn semantische Kandidaten anschließend gegen tatsächliche Access-Age gefiltert werden sollen. [^12]

cgroup v2 bietet mit `memory.low` und `memory.min` Schutz, mit `memory.high` Reclaim-/Throttle-Druck und mit `memory.reclaim` proaktiven Reclaim. Diese Mechanismen wirken jedoch auf eine cgroup, nicht auf unsere semantischen Objektklassen innerhalb eines Prozesses. Sie sind deshalb hervorragend für **Workload-/SLO-Regelung**, aber kein Ersatz für per-region Recommendations. [^20]

MGLRU wiederum bleibt Kernel-Reclaim-Grundlage. Es gruppiert Pages nach Access-Recency und verwendet Refault-Feedback. Das ist gerade für unser Konfliktmodell wertvoll: Ein semantisch als kalt angenommener Bereich, der tatsächlich häufig refaultet, muss automatisch an Vertrauen verlieren. [^13]

### Kein implizites `DISCARD`

Ein fundamentaler Sicherheitsvertrag sollte lauten:

> Ein extern abgeleiteter Hint darf niemals automatisch bedeuten, dass Daten logisch vernichtet werden dürfen.

`RECLAIMABLE` bedeutet: Das Betriebssystem darf den normalen, datenintegritätserhaltenden Reclaim-/Swap-Pfad bevorzugen. `DISCARDABLE` hingegen wäre ein expliziter semantischer Vertrag, dass der Inhalt rekonstruierbar oder entbehrlich ist. Dieser Vertrag sollte **nur über eine native API oder eine sehr spezifisch vertrauenswürdige Integration** entstehen, nicht durch LLM- oder externe Heuristik.

### Race zwischen Registry und Aktion

Ein Beispiel:

```text
t0: pointer P = cold allocation
t1: controller decides PAGEOUT(P, 64 KiB)
t2: application free(P)
t3: allocator reuses P for critical allocation
t4: stale PAGEOUT executes
```

Die Engine braucht deshalb einen zweiphasigen Aktuatorpfad:

```text
candidate generated
   ↓
revalidate allocation generation
   ↓
revalidate mapping
   ↓
revalidate current class/confidence
   ↓
apply process_madvise
   ↓
record exact return bytes / partial result
```

`process_madvise()` kann laut Dokumentation nur einen Teil der angeforderten Bytes erfolgreich behandeln; der Rückgabewert muss daher ausgewertet werden. [^21]

Ein pidfd verhindert PID-Reuse-Probleme auf Prozessebene, löst aber nicht Pointer-Reuse innerhalb desselben Prozesses.

### Was ein Kernel-Patch lösen würde – und was nicht

Ein kleiner Kernel-Patch wäre sinnvoll, **wenn** sich empirisch eine konkrete Aktuatorlücke zeigt, beispielsweise:

- persistente per-VMA/per-region relative Reclaim-Priorität statt wiederholter One-Shot-Advises;
- effizienter semantischer Tag-Import für definierte Regionen;
- sicherer Page-Priority-Hook für eine Userspace-Policy;
- bessere Statistiken darüber, ob semantisch markierte Seiten tatsächlich reclaimed/refaulted wurden.

Ein Kernel-Patch würde **nicht** lösen:

- Welche Datenstruktur eine Heap-Allokation semantisch darstellt;
- welcher Call-Kontext relevant ist;
- ob ein Objekt in der Zukunft latenzkritisch wird;
- ob zwei Objekte derselben Page unterschiedliche Wichtigkeit haben;
- welche Version eines Anwendungskatalogs zur Binary passt.

Das sind Anwendungs-/Runtimeprobleme.

PageFlex zeigt, wie weit Kernelprogrammierbarkeit gehen kann; ExtMem zeigt einen anderen Pfad über userfaultfd und kleine Kerneländerungen. Beide sind gute Referenzen für eine spätere A6-Stufe. Für A3 sollten wir sie bewusst nicht voraussetzen. [^11]

## Offenes Katalogformat, Offline-LLM-Workflow und Vertrauensmodell

Der Katalog sollte nicht einfach „eine Liste von eBPF-Programmen“ sein. Das wäre schwer überprüfbar und würde Community-Profile zu privilegiertem Code machen. Sinnvoller ist ein **kleines deklaratives Format**, das ein lokaler, vertrauenswürdiger Adapter in eine begrenzte Menge zulässiger Probe-Typen übersetzt.

### Trennung von Semantik und Binary Binding

Die wichtigste Formatentscheidung ist eine Zweiteilung.

**Stabiles semantisches Profil:**

```yaml
schema: "rec-tier-semantic/v1"

application:
  project: memcached
  semantic_version: "1.6.x"

classes:
  cache_item:
    recommendation: reclaimable
    persistence: soft
    confidence_base: 0.70

  active_item:
    recommendation: latency_sensitive
    persistence: phase
    confidence_base: 0.90

policies:
  - id: cache_items
    source_event: item_allocated
    class: cache_item

  - id: request_active
    source_event: item_acquired_for_request
    transition:
      from: cache_item
      to: active_item

  - id: request_done
    source_event: item_released
    transition:
      to: cache_item
```

**Versionsgebundenes Probe Binding:**

```yaml
schema: "rec-tier-binding/v1"

profile: memcached-semantic-v1

target:
  executable: /usr/bin/memcached
  elf_build_id: "REQUIRED_EXACT_BUILD_ID"
  architecture: x86_64

probes:
  - event: item_allocated
    type: uprobe_pair
    object: main
    symbol: do_item_alloc_pull
    entry:
      fields:
        requested_bytes:
          source: arg0
        slab_class:
          source: arg1
    return:
      region_base:
        source: retval
      region_length:
        source: entry.requested_bytes

  - event: item_released
    type: uprobe
    object: main
    symbol: item_free
    fields:
      region_base:
        source: arg0

runtime:
  lost_event_policy: degrade_confidence
  unmatched_region_policy: neutral
  attach_existing_heap: unknown
  max_events_per_second: 50000
  sampling:
    default: 1.0
```

Die Funktionsnamen `do_item_alloc_pull` und `item_free` sind im aktuellen offiziellen Memcached-Source tatsächlich vorhanden; ein Distribution-Binary kann sie jedoch strippen, inlinen oder anders verfügbar machen. Deshalb darf dieses Beispiel **nicht** ohne Build-ID-/Symbolprüfung eingesetzt werden. [^15]

Ein Release-Profile-Bundle könnte folgendermaßen aussehen:

```text
profiles/
  memcached/
    semantic-v1.yaml
    bindings/
      ubuntu-24.04-amd64-buildid-A.yaml
      ubuntu-26.04-amd64-buildid-B.yaml
      debian-13-amd64-buildid-C.yaml
    tests/
      allocation-basic.trace
      pointer-reuse.trace
      lost-events.trace
      symbol-drift.trace
```

### Match-Arten

Der deklarative Binder sollte zunächst nur eine kleine Whitelist unterstützen:

| Matcher | Stabilität | Kosten | Rolle |
|---|---:|---:|---|
| USDT probe name | hoch | niedrig | bevorzugt |
| ELF symbol + build-id | hoch innerhalb Build | niedrig | Standard |
| ELF offset + build-id | exakt, aber versionsgebunden | niedrig | stripped fallback |
| bounded call-stack signature | mittel | höher | Kontextdisambiguierung |
| argument/state matcher | mittel-hoch | niedrig | Lifecycle-Korrelation |
| instruction pattern | fragil | höher | letzter Fallback |
| arbitrary injected script | nicht akzeptieren | unklar | Sicherheitsrisiko |

### Lifecycle-State-Machine

Ein Katalog muss mehr können als „Allocation Site → Klasse“. Viele Daten ändern ihre Bedeutung.

Beispiel:

```yaml
states:
  - name: cached
    hint: reclaimable

  - name: in_request
    hint: critical
    ttl_ms: 5000

transitions:
  - event: lookup_hit
    object_key: arg0
    from: cached
    to: in_request

  - event: request_release
    object_key: arg0
    from: in_request
    to: cached

  - event: free
    object_key: arg0
    action: unregister
```

Der Adapter braucht dafür nicht unbedingt Dateninhalt. Ein Pointer, Handle, Context-ID oder eine stabile Objekt-ID als Funktionsargument kann genügen. **Profile sollten standardmäßig keine Nutzdaten lesen dürfen.**

### Sicherheitsmodell für Community-Kataloge

Ein externes Profil kann indirekt Performance und Verfügbarkeit eines Systems beeinflussen. Deshalb sollte es wie Policy-Code behandelt werden, obwohl es deklarativ ist.

Ein belastbares Modell wäre:

```text
Untrusted profile
      │
      ▼
schema validator
      │
      ├─ only allowlisted probe types
      ├─ only bounded scalar argument extraction
      ├─ no arbitrary memory reads
      ├─ no arbitrary BPF bytecode
      ├─ no shell commands
      ├─ no arbitrary kernel writes
      └─ hard overhead/action budgets
      │
      ▼
local binder
      │
      ├─ verifies build-id
      ├─ resolves symbols/offsets
      ├─ optionally verifies signature
      └─ compiles restricted probes
      │
      ▼
observe-only probation
      │
      ▼
controller
```

Signaturen können Herkunft und Integrität eines Profil-Bundles belegen, aber nicht dessen semantische Richtigkeit. Deshalb ist eine lokale Validierung und eine Observe-only-Phase wichtiger als bloßes Signieren.

### Native und extern abgeleitete Hints zusammenführen

Es sollte **genau eine Recommendation-Semantik**, aber mehrere Producer geben:

```text
producer priority / trust:

native explicit application hint
          ↓
trusted application plugin/runtime
          ↓
validated external exact-build profile
          ↓
profile inference / call-stack rule
          ↓
statistical/offline classifier
```

Bei Konflikten sollte die Policy konservativ sein. Für dieselbe Region könnte beispielsweise gelten:

```text
native critical + external cold
    => critical

external critical + DAMON cold
    => protect initially, decay by policy

external cold + repeated fast refaults
    => confidence(external cold) decreases

unknown + cold neighbor
    => neutral

native discardable
    => only producer allowed to authorize discard semantics
```

Damit bleibt das ABI zukunftsfähig: Ein Programm, das später native Hints implementiert, braucht keinen anderen Controller.

### Offline-LLM-Workflow

Das LLM gehört nur in die Entwicklung des Profils:

```text
Source tree + build metadata
        │
        ▼
static analysis
        │
        ├─ allocation sites
        ├─ ownership/lifetime clues
        ├─ existing caches/pools
        ├─ lifecycle functions
        └─ performance-critical paths
        │
        ▼
LLM proposes semantic model
        │
        ▼
human/review rules
        │
        ▼
profiling run
  heaptrack / BCC / perf / DAMON
        │
        ▼
source ↔ binary binding
        │
        ▼
observe-only trace validation
        │
        ▼
regression suite
        │
        ▼
publish catalogue bundle
```

LLVM MemProf ist für diesen Workflow ein besonders gutes Vorbild, weil es Allocation-Kontexte mit Lifetime-/Access-Statistiken verbindet. Heaptrack und BCC können dagegen auf bereits kompilierten Linux-Programmen Kandidaten sammeln. [^3]

Ein LLM sollte niemals allein entscheiden, dass ein Speicherbereich zerstörbar ist. Seine Aufgabe ist Kandidatengenerierung: „Diese Datenstruktur sieht wie ein Cache aus“, „diese Funktion markiert vermutlich Request-Ende“, „dieser Allocator hat wahrscheinlich diese Lifetime“. Anschließend müssen Trace und Tests bestätigen, dass die Beobachtung stimmt.

### Drift bei Softwareupdates

Ein Profil für Build-ID A darf bei Build-ID B standardmäßig **nicht** aktiviert werden.

Ein Update-Workflow sollte:

```text
new package detected
    ↓
new build-id differs
    ↓
semantic profile retained
probe binding invalid
    ↓
attempt source/symbol rebinding offline
    ↓
run recorded regression workload
    ↓
compare event graph and coverage
    ↓
manual/automated approval
```

Genau dieser Mechanismus macht das Konzept für Community-Nutzung realistisch: Ein einzelner Nutzer kann einen neuen Binding-Adapter für Ubuntu-Version X veröffentlichen, ohne dass Memcached, PostgreSQL oder RocksDB upstream etwas übernehmen müssen.

## Konkrete OSS-Testfälle und technisch nachvollziehbarer PoC

### Kandidatenauswahl

Für den ersten Test ist nicht die populärste Anwendung automatisch die beste. Entscheidend sind beobachtbare Allokationsgrenzen, reproduzierbare Workloads, große genug Speicherbereiche und eine Semantik, bei der wir erwartbare Unterschiede formulieren können.

| Anwendung | konkrete Ausgangsversion | externe Beobachtbarkeit | semantische Qualität | Page-Purity | PoC-Wert |
|---|---|---|---|---|---|
| Memcached | 1.6.x; Sourcefunktionen aktuell verifiziert | sehr gut über interne Slab-/Item-Funktionen | Cache/LRU klar | mittel | **sehr hoch** |
| PostgreSQL | PostgreSQL 18-Codebasis | MemoryContext-Funktionen sehr reich | Query-/Transaction-/Cache-Kontexte | mittel | **sehr hoch** |
| RocksDB | 11.13.x als aktueller 2026-Zweig | C++/Inlining schwieriger | CacheEntryRole bereits reich | mittel-hoch je Buffer | hoch |
| Valkey | aktueller 9.x-Zweig | eigene Allocator-Wrapper vorhanden | Daten-/Cachephasen interessant | eher gemischt | mittel-hoch |
| eigene synthetische C-Testapp | kontrolliert | perfekt | Ground Truth | kontrollierbar | Pflicht zur Validierung |

Für Memcached sind `do_item_alloc_pull(const size_t ntotal, const unsigned int id)` und `item_free(item *it)` im offiziellen Source vorhanden. Memcached verwaltet Item-Speicher in eigenen Slab-Klassen; deshalb wäre reines libc-`malloc`-Tracing sogar eine schlechte Wahl, weil relevante Item-Lifecycle-Informationen auf einer höheren internen Ebene existieren. [^15]

PostgreSQL ist architektonisch besonders spannend. Die aktuelle Codebasis besitzt mehrere MemoryContext-Allocatorfamilien; die Methodentabelle enthält unter anderem `AllocSetAlloc`, `AllocSetFree`, `AllocSetRealloc`, `AllocSetReset` und `AllocSetDelete`, daneben Generation-, Slab- und Bump-Kontexte. PostgreSQL besitzt zudem benannte globale beziehungsweise semantische Contexts wie `TopTransactionContext`, `CacheMemoryContext`, `MessageContext` und `PortalContext`. Das ist für eine externe State Machine wesentlich reichhaltiger als ein bloßer malloc-Stack. [^22]

RocksDB besitzt bereits explizite `CacheEntryRole`-Kategorien für unterschiedliche Cache-Inhalte. Die aktuelle Release-Seite führt im Dezember 2026 11.13.x-Releases; für einen Katalog müsste trotzdem ein ganz bestimmtes Paket plus Build-ID festgeschrieben werden. [^23]

### Erster Read-only-Prototyp: Memcached

Der erste Prototyp sollte **keinerlei Reclaim durchführen**. Ziel ist nur zu beweisen, dass wir intern verwaltete Memcached-Item-Allokationen und Freigaben einer unveränderten Binary mit vertretbarer Genauigkeit beobachten können.

Vorbedingung: Die konkret installierte Binary muss die Probe Points auflösbar machen. Deshalb zuerst:

```bash
MEMCACHED=/usr/bin/memcached

readelf -n "$MEMCACHED" | grep -A2 'Build ID'
nm -D "$MEMCACHED" | grep -E 'do_item_alloc_pull|item_free'
bpftrace -l "uprobe:$MEMCACHED:*item*"
```

Wenn die Distribution-Binary die Symbole nicht exportiert, wäre das **kein Scheitern des Ansatzes**. Dann wird anhand Build-ID und passender Debug-/Sourceinformationen ein Offset-Binding erzeugt. Ein Profil darf aber erst nach dieser Verifikation laufen.

Ein minimaler konzeptioneller bpftrace-Prototyp für eine Binary, bei der die Symbole tatsächlich probe-fähig sind:

```bpftrace
#!/usr/bin/env bpftrace

BEGIN
{
    printf("observe-only memcached allocation tracking\n");
}

uprobe:/usr/bin/memcached:do_item_alloc_pull
{
    @requested[tid] = arg0;
    @slab_class[tid] = arg1;
}

uretprobe:/usr/bin/memcached:do_item_alloc_pull
/@requested[tid] && retval != 0/
{
    printf("ALLOC pid=%d tid=%d ptr=%p bytes=%llu class=%llu\n",
           pid, tid, retval, @requested[tid], @slab_class[tid]);

    @live_size[retval] = @requested[tid];
    @live_class[retval] = @slab_class[tid];

    delete(@requested[tid]);
    delete(@slab_class[tid]);
}

uprobe:/usr/bin/memcached:item_free
{
    $p = arg0;

    printf("FREE pid=%d tid=%d ptr=%p size=%llu class=%llu\n",
           pid, tid, $p, @live_size[$p], @live_class[$p]);

    delete(@live_size[$p]);
    delete(@live_class[$p]);
}

END
{
    clear(@requested);
    clear(@slab_class);
    clear(@live_size);
    clear(@live_class);
}
```

Die Signatur von `do_item_alloc_pull` und `item_free` ist im offiziellen Source verifiziert. Was **nicht** verifiziert beziehungsweise ausgeführt wurde: ob `/usr/bin/memcached` auf einer konkreten Ubuntu-Installation diese Symbole direkt für bpftrace bereitstellt, welcher Build-ID dort installiert ist, wie hoch der Overhead dieses Skripts ist und ob sämtliche Item-Lifecycles im konkreten Build über genau diese Pfade laufen. Das muss der PoC messen. [^15]

Für einen echten libbpf-Prototyp wäre das Design besser:

```text
BPF side:
  map tid -> pending allocation
  map pointer -> {size, class, allocation_generation}
  ringbuf only for aggregate/state events
  per-CPU counters for lost/filtered events

userspace:
  build-id verifier
  catalogue loader
  symbol/offset binder
  registry mirror
  page aggregator
  confidence engine
```

Das reduziert die Datenmenge gegenüber „jede Allocation als printf“.

### Beispiel eines vollständiger gedachten Memcached-Katalogs

```yaml
schema: rec-tier/v1
profile_id: memcached-cache-items-v1

application:
  project: memcached
  supported_source_series: "1.6"
  mode: external
  data_reading: forbidden

binding:
  executable: /usr/bin/memcached
  architecture: x86_64
  elf_build_id: "<exact-build-id-required>"
  failure_policy: refuse

semantic_classes:
  item_storage:
    hint: reclaimable
    confidence: 0.65
    destructive: false

  item_in_active_request:
    hint: latency_sensitive
    confidence: 0.90
    destructive: false
    ttl_ms: 1000

events:
  item_alloc:
    probe:
      kind: uprobe_return_pair
      symbol: do_item_alloc_pull
    entry:
      requested_size: arg0
      slab_class: arg1
    return:
      object: retval
    creates_region:
      base: object
      length: requested_size
      class: item_storage

  item_free:
    probe:
      kind: uprobe
      symbol: item_free
    fields:
      object: arg0
    destroys_region:
      by: object

  item_lookup:
    probe:
      kind: uprobe
      symbol: item_get
    fields:
      # object is returned; binder must verify concrete ABI
      key_pointer: arg0
    action:
      observe_only: true

safety:
  attach_existing_allocations: unknown
  on_lost_events: freeze_active_actions
  unknown_page_bytes: protect
  allow_discard: false
  minimum_page_coverage: 0.95
  minimum_class_purity: 0.95

budget:
  max_probe_events_per_second: 100000
  max_cpu_percent: 2.0

validation:
  require_build_id: true
  require_symbols_or_verified_offsets: true
  probation_seconds: 300
  active_actions_default: false
```

`item_get` ist ebenfalls als öffentlich deklarierte Memcached-Funktion im aktuellen Source vorhanden; die konkrete Return-Correlation müsste jedoch vor Verwendung gegen den exakten Build geprüft werden. [^24]

Der Katalog zeigt zugleich, warum eine aktive erste Version **nicht** jeden Item-Chunk einzeln pageouten sollte: Memcached-Slab-Seiten enthalten viele Items. Der erste sinnvolle aktive Versuch sollte eher Slab-/Regionebene oder sehr hohe Page-Purity verwenden.

### PostgreSQL als semantisch interessanter zweiter PoC

PostgreSQL könnte zeigen, ob der externe Ansatz über reine Allocation Sites hinausgeht. Memory Contexts sind explizite Lebensdauerdomänen. Beispielsweise wird per-query Speicher über einen eigenen Context freigegeben; der Source enthält Reset-/Delete-Operationen und klar benannte Contexts. [^25]

Ein Katalog könnte deshalb nicht primär jede `palloc()`-Allocation bewerten, sondern:

```text
MemoryContext created
    ↓
classify context by creation call path/name/type
    ↓
track backing blocks of context
    ↓
query begins → context critical
query completes/reset → region becomes reclaimable or disappears
```

Das wäre wahrscheinlich effizienter als Millionen einzelner Objekt-Probes. Gleichzeitig zeigt es einen generellen Designgrundsatz:

> **Der beste externe Probe Point ist die höchste vorhandene interne Abstraktion, die noch eindeutig auf Speicherregionen abbildbar ist.**

### RocksDB

RocksDB ist als später Kandidat interessant, weil es selbst zwischen Cache-Rollen unterscheidet; beispielsweise dokumentiert die aktuelle Codebasis verschiedene Cache Entry Roles und Block-Cache-Prioritäten. [^26]

Damit könnte ein Profil vorhandene interne Semantik „anzapfen“, ohne dass RocksDB extra für unser System geändert wird. Der Nachteil ist C++-Optimierung: Templates, Inlining und unterschiedliche Builds machen Symbol-/Offset-Bindings fragiler. Gerade deshalb wäre RocksDB ein guter Test dafür, ob das Build-ID-/Binding-Konzept wirklich wartbar ist.

### Experimentdesign

Die Experimente sollten folgende Arme strikt trennen:

| Arm | Beschreibung |
|---|---|
| **A0** | Stock Linux, keine zusätzliche Tiering-Engine |
| **A1** | starke transparente Baseline: MGLRU/cgroup/PSI/zswap, DAMON/DAMOS wo passend |
| **A2** | externe Engine observe-only |
| **A3** | externer Katalog + unveränderte Binary + Stock-Linux-Aktuatoren |
| **A4** | `LD_PRELOAD`/Allocator-Wrapper + optionale Arena-Separation, kein App-Rebuild |
| **A5** | native API oder vorhandenes Plugin/Runtime-Hook |
| **A6** | kleinste begründete Kernel-Erweiterung |
| **A7** | nur als Forschungsreferenz: tief integrierter Compiler/Allocator-Ansatz |

A1 muss stark sein. MGLRU stellt eine moderne Reclaim-Baseline dar; DAMON kann Access-Age beobachten und DAMOS kann selektiv Aktionen anwenden; cgroup v2 besitzt proaktiven Reclaim und Schutzmechanismen. [^13]

Zu messen sind mindestens:

- tatsächlicher residenter DRAM-Verbrauch, getrennt von bloß virtueller Größe;
- Swap-/zswap-Belegung und NVMe-I/O;
- p50/p95/p99 beziehungsweise workloadgerechte Tail-Latenz;
- Throughput;
- CPU-Zeit des Controllers und BPF-/Probe-Overhead;
- Allocation-Tracking-Coverage;
- Eventverlust;
- semantische Hint-Precision und Recall gegen manuell/experimentell definierte Ground Truth;
- Page-Purity und Coverage;
- Refaults nach semantischem Reclaim;
- Stabilität über längere Läufe;
- Verhalten bei stale/falschen Profilen;
- Verhalten nach Binary-Update;
- Host-seitige RAM-Rückgabe in VM-Szenarien separat von Guest-RSS.

Der wichtigste Vergleich ist nicht „A3 spart RAM“. Er lautet:

> **Erreicht A3 bei gleichem p99-/Throughput-SLO weniger physischen DRAM als A1, und ist dieser Vorteil größer als Tracking-, Pflege- und Sicherheitskosten?**

Eine zweite zentrale Messung lautet:

> **Wie viel zusätzlicher Gewinn entsteht von A3 → A4 → A5?**

Damit lässt sich quantifizieren, was externe Instrumentierung kostet und was native Kooperation tatsächlich zusätzlich bringt.

Fehlerexperimente sind Pflicht. Beispielsweise sollte der Katalog absichtlich 1 %, 5 %, 10 % und 25 % seiner `COLD`-Klassifikationen falsch erhalten; Events werden kontrolliert verworfen; ein Profile Binding wird gegen einen ähnlichen, aber falschen Build getestet; Pointer-Reuse wird provoziert. Ein robustes System muss bei sinkender Confidence Richtung Stock-Verhalten degradieren, nicht Richtung aggressiverer Aktuation.

## Capability-Matrix, Entwicklungstiefe und priorisierte Roadmap

Die folgende Matrix fasst zusammen, **wie tief wir für welche Fähigkeit tatsächlich in den Stack eingreifen müssen**.

| Fähigkeit | Stock Attach, kein Neustart | Stock + Neustart/Wrapper | Plugin/native API | kleiner Kernel-Patch | großer Fork |
|---|---|---|---|---|---|
| PID/App identifizieren | **voll** | voll | voll | unnötig | unnötig |
| zukünftige libc-Allokationen erfassen | **voll/gut** | voll | voll | unnötig | unnötig |
| interne App-Allocator erfassen | gut, bei Probe Point | gut | **sehr gut** | unnötig | unnötig |
| Rückgabepointer + Größe korrelieren | **gut** | gut | sehr gut | unnötig | unnötig |
| Call-Kontext erfassen | gut bis sampling | gut | sehr gut | unnötig | unnötig |
| vor Attach vorhandene Objekte rekonstruieren | **schwach** | ab Start vollständig(er) | ab Start vollständig(er) | Kernel hilft nur begrenzt | möglich mit Spezialruntime |
| Lifecycle-Phasen erkennen | profilabhängig | profilabhängig | **sehr gut** | Kernel löst Semantik nicht | Speziallösung |
| Quellcode ↔ Binary binden | Build-ID/Debug-Workflow | gleich | einfacher | irrelevant | irrelevant |
| Objekt → virtuelle Seite | **gut**, wenn Größe bekannt | gut | sehr gut | etwas effizienter möglich | voll kontrollierbar |
| gemischte Objekte trennen | **nein** | teilweise mit Allocator/Arenen | **gut** | Kernel allein nein | möglich |
| aktuelle Page-Hotness | DAMON/perf | gleich | gleich | erweiterbar | voll |
| einmalig COLD/PAGEOUT/WILLNEED | **ja** | ja | ja | unnötig | ja |
| persistente feingranulare semantische Schutzpriorität | **Lücke** | Lücke | App kann teilweise kompensieren | **guter Kandidat** | ja |
| Prozess-/cgroup-SLO-Regelung | **ja** | ja | ja | unnötig | ja |
| Page-Purity erzwingen | nein | **teilweise** | **gut** | begrenzt | ja |
| `DISCARDABLE` sicher ableiten | **nein** | nein | **explizit möglich** | Kernel löst Semantik nicht | möglich |
| Rollback auf Stock | **sehr einfach** | einfach | appabhängig | Reboot nötig | schwer |

### Was wir nicht selbst bauen sollten

Die minimale wiederverwendbare Toolchain sollte aus bestehenden Komponenten zusammengesetzt werden:

```text
libbpf / BPF CO-RE
    → Probe runtime

ELF build-id + DWARF/debuginfod
    → binary binding

DAMON/DAMOS + PSI + cgroup v2
    → observed memory state and pressure

pidfd + process_madvise
    → conservative stock actuation

optional perf mem / hardware sampling
    → additional validation

jemalloc or dedicated wrapper only in A4
    → page-purity experiment

existing workload tools
    → benchmark generation
```

BCC eignet sich hervorragend als Referenz und Prototypquelle, aber für einen produktionsnäheren Adapter wäre libbpf/CO-RE voraussichtlich die sauberere Runtime-Basis. BCC selbst dokumentiert bereits genau das Allocation/Free-Korrelationsmuster, das wir brauchen. [^1]

### Was wir tatsächlich neu bauen müssten

Der projektspezifische Kern wäre überraschend klein, aber konzeptionell neu:

```text
rec-catalog
    declarative semantic profile schema

rec-bind
    exact binary/build-id/probe resolver

rec-probe
    restricted libbpf runtime adapter

rec-registry
    process/object/region/lifecycle registry

rec-page
    conservative object→page aggregation

rec-abi
    common normalized Recommendation messages

rec-controller
    semantics + DAMON/PSI/refault/SLO policy

rec-actuator
    process_madvise / DAMOS / cgroup backends

rec-validate
    trace replay + profile regression tests
```

Der Controller sollte nicht wissen müssen, ob ein Hint aus einer nativen API, einem USDT-Probe oder einem externen Katalog stammt; er bekommt zusätzlich lediglich Provenance und Confidence.

### Priorisierte Roadmap

**Phase A – beweisen, dass externe Semantik zuverlässig entsteht.** Noch kein Reclaim. Implementiert werden Build-ID-Prüfung, Katalogparser, libbpf-Probes, Allocation-/Free-Registry, Lost-Event-Zähler und Trace-Export. Memcached plus eine synthetische Ground-Truth-Anwendung reichen zunächst. BCC `memleak` dient als Referenz für die Tracking-Logik. [^1]

**Phase B – Semantik gegen Realität prüfen.** DAMON und gegebenenfalls perf-Sampling werden parallel verwendet. Nun wird gemessen, ob als „cold/reclaimable“ klassifizierte Regionen tatsächlich die erwarteten Access- und Lifetime-Muster besitzen. Noch immer keine aggressive Aktuation. DAMON bietet genau hierfür Access-Count/Age und Regionsstatistiken. [^12]

**Phase C – konservatives A3 auf Stock Ubuntu.** Nur Regionen mit hoher Coverage, hoher Purity und gesundem Eventstream dürfen `MADV_COLD` beziehungsweise später `MADV_PAGEOUT` erhalten. Kritische Hints werden zunächst als Ausschlussfilter verwendet, nicht als Versuch, Kernelseiten dauerhaft zu pinnen. `process_madvise()` ist hierfür auf Standard-Linux vorhanden, unterliegt aber den beschriebenen Berechtigungen. [^17]

**Phase D – mehrere reale Anwendungen und Update-Drift.** PostgreSQL ist als zweiter Kandidat besonders wertvoll, weil seine MemoryContext-Struktur eine deutlich andere semantische Form als Memcached bietet. RocksDB testet danach C++-/Inlining-/Build-Komplexität. [^22]

**Phase E – A4 Allocator Separation.** Nur wenn A3 nachweisbar an schlechter Page-Purity scheitert, wird ein Wrapper-Neustart untersucht. Ziel ist nicht „jemalloc überall ersetzen“, sondern ein kontrollierter Versuch: Können dieselben externen Klassen ohne Source-Rebuild in getrennte Arenen oder große getrennte Mappings gelenkt werden, und wie viel zusätzliche DRAM-Ersparnis entsteht? jemalloc stellt die nötigen Arena-/Profiling-Bausteine bereit; TCMalloc illustriert zusätzlich den Nutzen pageisolierter Samples. [^16]

**Phase F – native API als obere Referenz.** Erst danach wird dieselbe Anwendung mit nativen Hints beziehungsweise Plugin instrumentiert. Damit erhalten wir endlich die wissenschaftlich entscheidende Kurve: transparent → extern inferiert → Wrapper → explizit nativ.

**Phase G – Kerneländerung nur bei gemessener Lücke.** Falls beispielsweise A3/A5 ständig dieselben Regionen mit One-Shot-Advises behandeln müssen und dies nachweisbar ineffizient ist, wäre eine persistente, sichere per-region Priority ein konkreter Kernel-Forschungsgegenstand. PageFlex und ExtMem liefern dafür Architekturvorbilder. Ohne eine gemessene Lücke wäre ein Kernelpatch voreilig. [^11]

### Entscheidungsregeln für die Entwicklungstiefe

Die Grenze kann damit sehr konkret gezogen werden:

**Bei Stock Linux bleiben**, wenn externe Klassifikation eine ausreichend hohe Coverage erreicht, Page-Purity für die relevanten großen Regionen gut ist und `MADV_COLD/PAGEOUT` plus DAMOS den SLO-Vorteil liefern.

**Zum Wrapper wechseln**, wenn die Semantik korrekt ist, aber unterschiedliche Objektklassen regelmäßig dieselben Seiten teilen und die Zielanwendung mit kontrollierter Allocator-Interposition kompatibel ist.

**Zum Plugin/native API wechseln**, wenn wichtige Phasen von außen grundsätzlich nicht beobachtbar sind, Objektidentitäten durch die Runtime verändert werden oder die externe Klassifikation zu häufig mehrdeutig ist.

**Einen kleinen Kernelpatch entwickeln**, wenn Semantik und Mapping bereits gut sind, aber eine eindeutig messbare Linux-Aktuatorlücke verbleibt – beispielsweise fehlende persistente feingranulare Priorität.

**Keinen großen Kernel-/Pager-Fork bauen**, solange nicht A0–A6 zeigen, dass der zusätzliche Nutzen die Komplexität rechtfertigt. ExtMem demonstriert, dass ein externer Pager machbar ist; gerade deshalb ist es sinnvoll, zunächst zu messen, wie weit die deutlich leichtere Recommendation-Schicht kommt. [^4]

### Gesamtfazit

Die externe Variante ist technisch **deutlich realistischer**, als die intuitive Vorstellung „die Anwendung müsste die API selbst implementieren“ vermuten lässt. Linux kann nicht nachträglich die Semantik jedes Heap-Objekts erraten, aber es stellt bereits nahezu alle Mechanismen bereit, die notwendig sind, um eine **von der Community gepflegte semantische Zuordnung** an unveränderte Binaries zu binden und daraus vorsichtige Empfehlungen zu erzeugen.

Der entscheidende Architekturwechsel lautet daher:

```text
alte Vorstellung:
Application → Recommendation API → Controller

erweiterte Vorstellung:
                    ┌─ native API
                    ├─ plugin/runtime
Application meaning ├─ external catalogue + probes
                    └─ offline profiler/LLM
                            │
                            ▼
                  common Recommendation ABI
                            │
                            ▼
              kernel-observed reality + SLO
                            │
                            ▼
                      controller
```

Damit entsteht ein sinnvoller Einführungsweg für einen offenen Standard. Ein Memcached-, PostgreSQL- oder RocksDB-Nutzer müsste nicht darauf warten, dass Upstream unsere Schnittstelle akzeptiert. Eine Community könnte zunächst ein Profil für eine konkrete Binary-Version veröffentlichen. Wenn dieser externe Adapter einen messbaren Nutzen beweist, kann Upstream später mit einem Plugin oder wenigen nativen Hints bessere Coverage, niedrigeren Overhead und höhere Page-Purity liefern. Die native Integration würde damit **Optimierung statt Eintrittskarte**.

Die wichtigste offene Forschungsfrage ist nicht mehr, ob man eine unveränderte Anwendung überhaupt beobachten kann; vorhandene Linux- und Profilingwerkzeuge zeigen klar, dass dies für viele native Workloads möglich ist. [^1] Die entscheidenden Fragen sind nun, **wie viel Semantik mit ausreichender Zuverlässigkeit extern rekonstruierbar ist, wie stark Objektmischung diesen Vorteil auf Seitenebene zerstört und ob der zusätzliche semantische Informationskanal gegenüber einer starken transparenten Linux-Baseline bei gleichem SLO tatsächlich mehr physischen DRAM freisetzt**. OBASE, SOAR/ALTO, DAMON und MGLRU zeigen jeweils einzelne Seiten genau dieses Problems; der vorgeschlagene externe Katalogansatz verbindet sie in einer Form, die sich auf einem gewöhnlichen Ubuntu zunächst ohne eigenen Kernel experimentell überprüfen lässt. [^2]

---

## References

[^1]: [bcc/man/man8/memleak.8 at master · iovisor/bcc · GitHub](https://github.com/iovisor/bcc/blob/master/man/man8/memleak.8)

[^2]: [{OBASE}: {Object-Based} {Address-Space} Engineering to Improve Memory Tiering](https://www.usenix.org/conference/osdi26/presentation/banakar)

[^3]: [MemPGO: Profile-Guided Memory Optimization for LLVM - LLVM](https://llvm.org/docs/MemPGO.html)

[^4]: [{ExtMem}: Enabling {Application-Aware} Virtual Memory Management for {Data-Intensive} Applications](https://www.usenix.org/conference/atc24/presentation/jalalian)

[^5]: [tcmalloc/docs/sampling.md at master · google/tcmalloc · GitHub](https://github.com/google/tcmalloc/blob/master/docs/sampling.md)

[^6]: [jemalloc](https://jemalloc.net/)

[^7]: [GitHub - KDE/heaptrack: A heap memory profiler for Linux · GitHub](https://github.com/kde/heaptrack)

[^8]: [Home](https://dynamorio.org/)

[^9]: [Eden: {Developer-Friendly} {Application-Integrated} Far Memory](https://www.usenix.org/conference/nsdi25/presentation/yelam)

[^10]: [NSDI '25 Technical Sessions | USENIX](https://www.usenix.org/conference/nsdi25/technical-sessions)

[^11]: [{PageFlex}: Flexible and Efficient User-space Delegation of Linux Paging Policies with {eBPF}](https://www.usenix.org/conference/atc25/presentation/yelam)

[^12]: [Detailed Usages — The Linux Kernel documentation](https://docs.kernel.org/admin-guide/mm/damon/usage.html)

[^13]: [Multi-Gen LRU — The Linux Kernel documentation](https://docs.kernel.org/mm/multigen_lru.html)

[^14]: [Tiered Memory Management Beyond Hotness](https://www.usenix.org/conference/osdi25/presentation/liu)

[^15]: [memcached/items.h at master · memcached/memcached · GitHub](https://github.com/memcached/memcached/blob/master/items.h)

[^16]: [JEMALLOC](https://jemalloc.net/jemalloc.3.html)

[^17]: [GNU/Linux Programmer's Manual](https://www.kernel.org/pub/linux/docs/man-pages/book/man-pages-6.12.pdf#page=663)

[^18]: [Ubuntu kernel lifecycle and enablement stack | Ubuntu](https://ubuntu.com/kernel/lifecycle)

[^19]: [Detailed Usages — The Linux Kernel documentation](https://www.kernel.org/doc/html/v6.4/admin-guide/mm/damon/usage.html)

[^20]: [Control Group v2 — The Linux Kernel documentation](https://www.kernel.org/doc/html/latest/admin-guide/cgroup-v2.html?highlight=memory.low)

[^21]: [GNU/Linux Programmer's Manual](https://www.kernel.org/pub/linux/docs/man-pages/book/man-pages-6.15.pdf#page=663)

[^22]: [postgres/src/backend/utils/mmgr/mcxt.c at master · postgres/postgres · GitHub](https://github.com/postgres/postgres/blob/master/src/backend/utils/mmgr/mcxt.c)

[^23]: [Releases · meta/rocksdb · GitHub](https://github.com/meta/rocksdb/releases)

[^24]: [memcached/memcached.h at master · memcached/memcached · GitHub](https://github.com/memcached/memcached/blob/master/memcached.h)

[^25]: [postgres/src/backend/executor/execUtils.c at master · postgres/postgres · GitHub](https://github.com/postgres/postgres/blob/master/src/backend/executor/execUtils.c)

[^26]: [rocksdb/include/rocksdb/cache.h at main · facebook/rocksdb · GitHub](https://github.com/facebook/rocksdb/blob/main/include/rocksdb/cache.h)

## Prompt:
8.12.2026, 22:06:20

Während die Deep Research läuft, vielleicht noch eine Frage zu der Öffentlichkeit oder der Lizenzierung meiner Arbeit hier. Ich sehe das Ganze irgendwie dreispaltig. Auf der einen Seite hilft es mir persönlich, wenn mein Proxmox mit wenig RAM viel schafft. Ich sehe es als Beitrag zur Menschheit, wenn das wirklich funktionieren würde, dass quasi alle Systeme mit weniger RAM auskommen, also quasi effizienter arbeiten könnten. Und ich würde mich natürlich auch freuen, wenn ich vielleicht auch ein kleines bisschen Geld mit irgendwelchen Lizenzierungen oder so verdienen könnte, ohne dass ich jetzt eine Firma gründen möchte oder das zu meinem Hauptberuf wird. Was würdest du mir empfehlen? Wie soll ich mit dieser Arbeit und den Ergebnissen daraus am besten umgehen?

## Response:
8.12.2026, 22:06:23 · gpt-6-thinking

Ich würde dafür ein Modell wählen, bei dem der technische Kern offen bleibt, du aber kommerzielle Nutzungsmöglichkeiten nicht vorschnell verschenkst. Ich prüfe dazu insbesondere die Unterschiede zwischen Open-Source-Lizenz, Dual Licensing und bezahlten Zusatzleistungen sowie die österreichischen Rahmenbedingungen für gelegentliche Einnahmen.

> **17 Websites durchsucht**
>
> 
>
> **Ermittelte Arbeitgeber-IP und überprüfte den Repository-Lizenzstatus**
>
> 
>
> **11 Websites durchsucht**
>
> 
>
> 19s nachgedacht

Ich würde dein Projekt von Anfang an als **offenes Forschungs- und Open-Source-Projekt mit optionaler kommerzieller Lizenzierung** aufbauen.

Das passt zu deinen drei Zielen\:

1. **Eigennutzen\:** Du entwickelst eine Lösung, die deinen Proxmox-Server effizienter macht.
2. **Allgemeiner Nutzen\:** Andere können die Technologie kostenlos einsetzen, überprüfen und weiterentwickeln.
3. **Persönliche Einnahmen\:** Unternehmen könnten später für besondere Nutzungsrechte, geprüfte Integrationen oder technische Unterstützung bezahlen.

Der entscheidende Punkt ist: **Du musst dich nicht zwischen Open Source und Geldverdienen entscheiden.** Du solltest aber früh festlegen, welche Rechte du an der Software behalten möchtest.

Ich würde außerdem zwischen dem eigentlichen Recommendation-Tiering-Verfahren, der offenen API und den konkreten Integrationen unterscheiden. Diese Teile müssen nicht zwingend dieselbe Lizenz haben.

## 1\. Welche Lizenz passt zu welchem Teil?

Ich würde das Projekt in drei technisch und lizenzrechtlich getrennte Bausteine aufteilen.

**Offene Recommendation-API und SDK**

Meine Präferenz: Apache 2.0

Die API soll möglichst überall integriert werden können: in Linux-Werkzeugen, Datenbanken, proprietärer Unternehmenssoftware und kommerziellen Anwendungen. Eine freizügige Lizenz mit Patentregelungen reduziert hier die Hürden.

---

**Tiering-Engine und Controller**

Meine Präferenz: GPLv3, mit Option auf kommerzielle Zweitlizenz

Der Kern bleibt quelloffen. Unternehmen, die ihn in eigene proprietäre, weitergegebene Produkte integrieren möchten und dafür eine andere Lizenz benötigen, könnten bei dir eine kommerzielle Lizenz erwerben.

Für einen späteren zentralen Serverdienst wäre auch AGPLv3 überlegenswert. Bei einer lokal eingesetzten Linux-Engine ist deren zusätzlicher Nutzen allerdings begrenzt.

---

**Recommendation-Kataloge und Integrationen**

Meine Präferenz: Apache 2.0 für Community-Kataloge

Jeder kann ein Profil für Memcached, PostgreSQL oder andere Anwendungen entwickeln und veröffentlichen. Kommerziell anbieten könntest du später besonders gut getestete, gepflegte Integrationen, Zertifizierungen oder spezielle Supportleistungen.

Der wichtige Unterschied: GPL erlaubt ausdrücklich kommerzielle Nutzung. **Ein Unternehmen muss also nicht automatisch bezahlen, nur weil es deine Engine produktiv einsetzt.** Eine Zweitlizenz wird interessant, wenn es Rechte benötigt, die die GPL nicht gewährt. \[[Frequently Asked Questions about the GNU Licenses - GNU Project](https://www.gnu.org/licenses/gpl-faq.html?utm_source=chatgpt.com); [GNU Affero General Public License v3.0](https://choosealicense.com/licenses/agpl-3.0/?utm_source=chatgpt.com); [The Open Source Definition](https://opensource.org/osd?utm_source=chatgpt.com)\]

Auch über Dual Licensing würde ich daher nicht mit großen Umsätzen rechnen, sondern es als mögliche spätere Einnahmequelle betrachten.

## 2\. Wo könnten realistisch Einnahmen entstehen?

| Modell | Aufwand für dich | Einschätzung |
|--------|--------|--------|
| GitHub Sponsors / Spenden | Sehr gering | Gut für kleinere freiwillige Beiträge |
| Kommerzielle Zweitlizenz | Gering pro Abschluss, aber Vertragsaufwand | Interessant, wenn Unternehmen entsprechende Rechte brauchen |
| Bezahlte Integrationsprofile | Mittel | Passend zu unserer Katalog-Architektur |
| Einmalige Beratung oder Integration | Mittel bis hoch | Wahrscheinlich leichter zu verkaufen, aber zeitintensiv |
| Enterprise-Support / SLA | Hoch | Würde ich für dich zunächst vermeiden |

Für deine Situation sehe ich **freiwillige Unterstützung und gelegentliche kommerzielle Lizenzvereinbarungen** als attraktiv. Ein dauerhaftes Supportgeschäft würde genau jene laufenden Verpflichtungen erzeugen, die du eigentlich vermeiden möchtest.

## 3\. Zwei rechtliche Punkte würde ich vor der Lizenzvergabe klären

**Erstens: Deine Rechte gegenüber deinem Arbeitgeber.** Du entwickelst beruflich ebenfalls IT- und KI-Lösungen. In Österreich sieht § 40b Urheberrechtsgesetz für Software, die im Rahmen dienstlicher Pflichten geschaffen wird, grundsätzlich umfassende Nutzungsrechte des Arbeitgebers vor. Für dein privates HomeServer-Projekt bedeutet das nicht automatisch ein Problem. Ich würde aber Arbeitsvertrag, Tätigkeitsbereich und eine möglichst klare Trennung von privaten und beruflichen Ressourcen prüfen. \[[RIS - Urheberrechtsgesetz § 40b](https://www.ris.bka.gv.at/NormDokument.wxe?Abfrage=Bundesnormen&FassungVom=2026-08-08&Gesetzesnummer=10001848&Paragraf=40b&utm_source=chatgpt.com); [Zulässigkeit einer Nebenbeschäftigung](https://www.oesterreich.gv.at/de/themen/arbeit_beruf_und_pension/berufsleben/5/Seite.2070050?utm_source=chatgpt.com)\]

**Zweitens: Patente und bereits veröffentlichte Forschung.** Falls du später eine besonders neuartige technische Methode entwickelst, kann eine Veröffentlichung die europäische Patentfähigkeit beeinträchtigen. Weil dein Repository bereits öffentlich ist, wäre bei ernsthaftem Patentinteresse eine frühe Prüfung wichtig. Ich würde allerdings nicht von Beginn an Geld in Patentanmeldungen investieren. \[[Patentability of digital inventions](https://www.epo.org/en/news-events/in-focus/digital-innovations/patentability-digital-inventions?utm_source=chatgpt.com); [Article 54](https://www.epo.org/en/legal/epc/2020/a54.html?utm_source=chatgpt.com)\]

Dazu kommt: Wenn später andere Entwickler Code beitragen, brauchst du für eine kommerzielle Zweitlizenz ausreichende Rechte an deren Beiträgen. Dafür gibt es Contributor License Agreements (CLA) oder vergleichbare Regelungen. Ohne solche Vorsorge lässt sich das spätere Lizenzmodell schwieriger umsetzen. \[[Contributor's Frequently Asked Questions (FAQ) guide — Free Software Foundation](https://www.fsf.org/licensing/contributor-faq?utm_source=chatgpt.com)\]

## 4\. Was bedeutet das für dein bestehendes GitHub-Repository?

Ich habe [dein aktuelles Repository](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com) überprüft: Es ist öffentlich, hat aber derzeit **keine hinterlegte Open-Source-Lizenz**\.

Das ist vorerst kein Nachteil für dich. Öffentlich auf GitHub bedeutet nicht automatisch, dass andere deinen Code beliebig verändern oder kommerziell weiterverwenden dürfen. Ohne ausdrückliche Lizenz bleiben grundsätzlich die urheberrechtlichen Nutzungsbeschränkungen bestehen. \[[Licensing a repository](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository?ref=arabroot.io&utm_source=chatgpt.com)\]

Ich würde deshalb jetzt noch keine pauschale Lizenz über das gesamte Repository legen. Die Forschungsberichte können öffentlich bleiben; sobald wir tatsächlich Software entwickeln, wählen wir gezielt Lizenzen für API, Engine und Integrationen.

## 5\. Auch in Österreich musst du nicht sofort eine Firma gründen

Zum Forschen, Entwickeln und kostenlosen Veröffentlichen brauchst du grundsätzlich keine eigene Gesellschaft.

Wenn Einnahmen entstehen, können Einkommensteuer, Sozialversicherung, die Einordnung als selbstständige Tätigkeit und gegebenenfalls eine Gewerbeberechtigung relevant werden. Die österreichische Kleinunternehmerregelung hat 2026 eine Umsatzgrenze von 55.000 Euro; sie betrifft jedoch die Umsatzsteuer und ist keine allgemeine Steuer- oder Gewerbebefreiung. \[[Kleinunternehmerregelung (Umsatzsteuer)](https://www.wko.at/steuern/kleinunternehmerregelung-umsatzsteuer?utm_source=chatgpt.com); [Im Nebenberuf Unternehmer – FAQ](https://www.wko.at/steuern/im-nebenberuf-unternehmer-faq?utm_source=chatgpt.com); [Tätigkeiten, die nicht unter die Gewerbeordnung fallen](https://www.wko.at/gewerberecht/taetigkeiten-ausserhalb-gewerbeordnung?utm_source=chatgpt.com)\]

Bei gelegentlichen Lizenzgebühren ist die rechtliche Einordnung anders zu prüfen als bei fortlaufender Softwareentwicklung oder Beratung. Das würde ich erst vor der ersten konkreten kommerziellen Vereinbarung mit einem österreichischen Steuerberater beziehungsweise der WKO klären.

## Meine Empfehlung für die nächsten Monate

Ich würde **nicht zuerst ein Geschäftsmodell entwickeln**, sondern ein technisch überzeugendes Open-Source-Projekt mit klar erkennbarer Urheberschaft.

Dazu gehören ein guter Projektname, die Dokumentation deiner ursprünglichen Architekturideen, nachvollziehbare Git-Commits, öffentlich reproduzierbare Benchmarks und ein funktionierender PoC. Die Hauptfrage ist zunächst, ob wir bei gleicher Anwendungsleistung tatsächlich messbar RAM sparen.

Sobald das nachweislich gelingt, hast du etwas viel Wertvolleres als eine bloße Idee: eine überprüfbare Technologie, die andere einsetzen möchten.

Und ich würde bewusst vermeiden, früh wirtschaftliche Verpflichtungen einzugehen. Du könntest später beispielsweise einmal jährlich eine kommerzielle Lizenz vergeben und trotzdem den Großteil deiner Arbeit frei verfügbar halten.

**Ein letzter strategischer Gedanke\:** Dein wertvollster Beitrag könnte gar nicht der Tiering-Algorithmus sein, sondern der offene Standard für semantische Speicherempfehlungen samt externem Katalogformat. Wenn sich dieses Format durchsetzt, kann auch eine kostenlose API für dich langfristig erheblich wertvoll sein - durch Bekanntheit, Kooperationen und kommerzielle Möglichkeiten rundherum.

Das würde ich als langfristiges Ziel verfolgen: **offener Standard, offene Referenzimplementierung, freiwillige Monetarisierung - ohne daraus einen zweiten Vollzeitjob zu machen.**

## Prompt:
8.12.2026, 22:15:01

"dein wertvollster Beitrag könnte gar nicht der Tiering-Algorithmus sein, sondern der offene Standard für semantische Speicherempfehlungen samt externem Katalogformat. "
Genau so sehe ich das auch. 
Stellen wir uns mal vor das klappt hervorragend und etabliert sich zu einem Linux-standard. 
Was könnte das finanziell bedeuten?

## Response:
8.12.2026, 22:15:05 · gpt-6-thinking

Ich würde dafür zwischen drei Dingen unterscheiden: dem wirtschaftlichen Wert eines verbreiteten Standards, dem Geld, das beim Projekt ankommt, und dem Einkommen, das tatsächlich bei dir persönlich landen könnte. Diese Größen können sehr weit auseinanderliegen. Ich prüfe dazu ein paar reale Open-Source-Finanzierungsmodelle und leite daraus Größenordnungen ab.

> **14 Websites durchsucht**
>
> 
>
> 7s nachgedacht

## 1\. Was wäre ein erfolgreicher Linux-Standard finanziell wert?

Nehmen wir ein wirklich optimistisches Szenario an: Deine Recommendation-Schnittstelle wird von Linux-Distributionen, Datenbanken, Cloud-Anbietern und großen Softwareprojekten übernommen. Vielleicht spart die Technologie weltweit Hunderttausende Server mit ein oder reduziert zumindest ihren RAM-Bedarf.

Dann könnte der **gesamtwirtschaftliche Nutzen jährlich Millionen bis Milliarden Euro** betragen - je nach Verbreitung und tatsächlichem Einsparungseffekt. Das ist eine hypothetische Größenordnung, keine Prognose für unser Projekt.

Dabei gilt allerdings\:

**Ein Standard kann Milliarden wert sein und seinem Erfinder trotzdem keinen einzigen Euro einbringen.**

Ein anschauliches Beispiel ist curl\. Die Software ist weltweit enorm verbreitet. Ihr Initiator Daniel Stenberg hat über viele Jahre finanzielle Unterstützung und kommerzielle Aufträge aufgebaut. Dennoch wurde daraus nicht automatisch ein Lizenzgeschäft mit jedem Nutzer. \[[Maintainer spotlight: Daniel Stenberg](https://blog.github.com/open-source/maintainers/maintainer-spotlight-daniel-stenberg/?utm_source=chatgpt.com); [curl reaches 100K raised](https://daniel.haxx.se/blog/2021/07/06/curl-reaches-100k-raised/?utm_source=chatgpt.com)\]

Auch bei unserer API würde es nicht funktionieren, irgendwann von jedem Linux-Nutzer zehn Cent zu verlangen. Ein offener, breit akzeptierter Standard sollte gerade ohne solche Lizenzhürden nutzbar sein. Bei Standardisierungsorganisationen sind royalty-free-Regelungen deshalb häufig wichtig. \[[Licenses and Availability of Standards](https://bestpractices.linuxfoundation.org/standards/licenses.html?utm_source=chatgpt.com); [The State of Open Standards: Standardization and Patents in Organizations](https://www.linuxfoundation.org/research/state-of-open-standards-2024?utm_source=chatgpt.com)\]

## 2\. Was könnte persönlich bei dir ankommen?

Unter der ausdrücklichen Annahme, dass die Technologie erfolgreich ist und du weiterhin nur begrenzt Zeit investieren möchtest, würde ich mit folgenden **illustrativen Jahresbudgets** rechnen.

MÖGLICHE PERSÖNLICHE EINNAHMEN PRO JAHR

**Verbreiteter Standard ohne Monetarisierung**

## 0 €

Viele Nutzer, aber keine zahlenden Förderer oder Kunden.

---

**Nebenprojekt mit Sponsoren**

## 2-15 Tsd. €

Private Spenden und kleinere Firmensponsoren.

---

**Etabliertes Infrastrukturprojekt**

## 20-80 Tsd. €

Mehrere Unternehmenssponsoren, gelegentliche Lizenz- oder Entwicklungsaufträge.

---

**Strategisch wichtiges Standardprojekt**

## 100-250 Tsd. €+

Größere Industriepartnerschaften oder mehrjährige Finanzierung. Dafür ist normalerweise eine organisatorische Struktur nötig.

Gedankliche Szenarien, keine statistisch abgeleiteten Einkommensprognosen. Bruttobeträge vor Steuern, Kosten und gegebenenfalls Weitergabe von Projektmitteln. Die Balken dienen nur dem Größenvergleich.

Ich halte selbst bei einem sehr erfolgreichen Standard **0 € persönliche Einnahmen für ein mögliches Ergebnis**\. Entscheidend ist, ob du eine Finanzierung aufbaust, nicht allein die technische Verbreitung.

## 3\. Ein Finanzierungsmodell, das ich für dich besonders interessant finde

Stell dir vor, unsere Schnittstelle ist etabliert und größere Unternehmen wie Cloud-Anbieter, Datenbankhersteller oder Speicheranbieter nutzen sie.

Du könntest ein kleines *Corporate Sponsorship Program* anbieten, ohne kommerzielle Nutzungsrechte an der offenen API einzuschränken.

## Sponsoring-Szenario berechnen

Unternehmenssponsoren

> **Schieberegler**
>
> Aktueller Wert nicht verfügbar.
>
> **Wertebereich:** 0 bis 20
>
> **Schrittgröße:** 1

Jahresbeitrag pro Sponsor **€**

> **Schieberegler**
>
> Aktueller Wert nicht verfügbar.
>
> **Wertebereich:** 1000 bis 20000
>
> **Schrittgröße:** 1000

Projektkosten und Rücklagen **%**

> **Schieberegler**
>
> Aktueller Wert nicht verfügbar.
>
> **Wertebereich:** 0 bis 50
>
> **Schrittgröße:** 5

---

Jährliche Sponsorbeiträge

# €

Nach Projektkosten

# €

Beispielrechnung, kein garantierter Sponsorenertrag. Der Restbetrag ist nicht automatisch persönliches Netto-Einkommen; Steuern, Abgaben, Plattformgebühren und die Rechtsform sind gesondert zu berücksichtigen.

So etwas wäre durchaus mit einem Nebenprojekt vereinbar. GitHub Sponsors unterstützt beispielsweise monatliche oder einmalige Beiträge auch durch Organisationen. \[[About GitHub Sponsors](https://docs.github.com/en/sponsors/getting-started-with-github-sponsors/about-github-sponsors?utm_source=chatgpt.com)\]

Warum sollten Unternehmen freiwillig zahlen, obwohl der Standard gratis ist? Weil sie Interesse daran haben, dass Fehler behoben werden, die Weiterentwicklung gesichert ist und die Technik langfristig funktioniert.

Genau das ist ein etabliertes Open-Source-Finanzierungsmodell. Die Linux Foundation dokumentiert neben Mitgliedsbeiträgen und Spenden ausdrücklich projektbezogene Finanzierung und Sponsoring. \[[Participating in Open Source Communities](https://www.linuxfoundation.org/resources/open-source-guides/participating-in-open-source-communities?utm_source=chatgpt.com); [The Linux Foundation’s revenue is derived from four main sources: Memberships and Donations, Project Support, Training and Certifications, and Event Registration and Sponsorship.](https://www.linuxfoundation.org/hubfs/Publications/2025%20Linux%20Foundation%20Annual%20Report_121825a_lr.pdf?utm_source=chatgpt.com#page=58)\]

## 4\. Wo ich das größte langfristige Potenzial sehe

Es gibt noch eine andere interessante Möglichkeit: **Du wirst nicht nur der Erfinder der Schnittstelle, sondern auch ihr anerkannter technischer Maintainer.**

Wenn die Schnittstelle irgendwann Bestandteil des Linux-Ökosystems wird, könnten sich für dich ergeben\:

- Ein Unternehmen finanziert dir beispielsweise einen festen Entwicklungstag im Monat.
- Eine Stiftung bezahlt die Wartung der Spezifikation und Referenzimplementierung.
- Mehrere Unternehmen schließen sich zu einem kleinen Industriekonsortium zusammen.
- Hersteller lassen Integrationen oder neue Features gezielt entwickeln.

Wichtig ist die Trennung von **Projektbudget und persönlichem Einkommen**\. Wenn beispielsweise eine Stiftung 200.000 € zur Weiterentwicklung bereitstellt, kann das auch die Finanzierung mehrerer Entwickler, Infrastruktur, Audits und Veranstaltungen bedeuten - nicht 200.000 € für dich.

Gerade bei einem offenen Standard ist das oft der passendere Weg als Nutzungsgebühren.

## 5\. Und was wäre im absoluten Idealfall?

Wenn tatsächlich eine wesentliche neue Ebene des Linux-Memory-Managements aus deinem Projekt hervorgeht, dann wäre auch eine **sechsstellige persönliche Jahresvergütung** denkbar.

Dafür müsste deine Rolle aber wirtschaftlich abgesichert sein, beispielsweise durch einen Industrievertrag, mehrere größere Sponsoren oder die finanzierte Leitung eines eigenständigen Open-Source-Projekts. Das wäre ein ungewöhnlich erfolgreiches Ergebnis und vermutlich kaum noch ein völlig passives Nebenprojekt.

**Meine Zielgröße an deiner Stelle wäre zunächst deutlich bescheidener: 10.000-30.000 € jährlich bei überschaubarem Aufwand.** Nicht weil der Standard nicht mehr wert sein könnte, sondern weil du damit alle drei Ziele verbinden könntest: Eigennutzen, gesellschaftlichen Beitrag und ein spürbares zusätzliches Einkommen.

Und vielleicht der wichtigste Punkt: **Wenn die Technologie wirklich zu einem Linux-Standard wird, wäre ihre Anerkennung als dein ursprünglicher Beitrag vermutlich deutlich leichter zu erreichen als eine dauerhafte Lizenzgebühr pro Nutzer.** Deshalb würde ich jetzt vor allem auf saubere öffentliche Dokumentation, eine klare Projektidentität und nachvollziehbare technische Urheberschaft achten.

## Prompt:
8.12.2026, 22:22:12

Pkay, du meintest wir sollten einen soluden namen nutzen. 
Wie wäre es mit RAMcommendation. Oder mach selber ein paar Vorschläge.

## Response:
8.12.2026, 22:22:30 · gpt-6-thinking

> **12 Websites durchsucht**
>
> 
>
> 19s nachgedacht

**RAMcommendation gefällt mir tatsächlich ziemlich gut.** Der Name ist einprägsam, hat einen technischen Bezug und bringt den entscheidenden Begriff *Recommendation* direkt mit.

Ich sehe allerdings einen strategischen Punkt: Wir entwickeln möglicherweise nicht nur eine RAM-Optimierung, sondern einen **offenen Standard für semantische Speicherempfehlungen**\. Der könnte später auch CXL, persistenten Speicher oder andere Speicherklassen abdecken.

Deshalb würde ich zwischen dem **Namen des Standards** und dem **Namen der konkreten Linux-Engine** unterscheiden.

Für den Standard würde ich einen Namen bevorzugen, der auch in einem Satz wie „PostgreSQL supports …“ oder „Linux implements …“ natürlich klingt.

## Meine Namensfavoriten

## 1\. MemAdvise

*Memory Advice*

Technisch, kurz, gut verständlich. Passt perfekt zur Idee, Anwendungen eine Empfehlung statt eines Befehls abgeben zu lassen.

Nachteil: nahe am bestehenden Linux-Systemaufruf `madvise()` und deshalb nur bedingt unterscheidungskräftig.

---

## 2\. RAMcommendation

*RAM + Recommendation*

Dein Vorschlag. Originell, merkbar, sympathisch und als Projektname besonders gut. Ich würde ihn für das Gesamtprojekt oder die konkrete Engine verwenden.

Nachteil: relativ lang, typografisch etwas sperrig und auf RAM fokussiert.

---

## 3\. MemSense

*Semantic Memory Awareness*

Kurz, professionell und weitgehend hardwareunabhängig. Würde sowohl die externe Katalogerzeugung als auch die Runtime abdecken.

Nachteil: beschreibt eher das Erkennen der Speichereigenschaften als die Recommendation-Schnittstelle.

---

## 4\. MemIntent

*Memory Intent Interface*

Ein präziser Name für einen Standard. Die Anwendung kommuniziert nicht, **wo** Speicher liegen soll, sondern **welche Bedeutung** beziehungsweise gewünschte Eigenschaften er hat.

Für mich fachlich der stärkste alternative Name.

---

## 5\. MemGuide

*Application-Guided Memory Management*

Einfach auszusprechen, leicht verständlich und gut für ein Community-Projekt. Auch als Kommandozeilenwerkzeug brauchbar: `memguide attach`, `memguide profile`\.

## Was ich wählen würde

MEIN FAVORISIERTES NAMENSSYSTEM

# RAMcommendation

Das öffentliche Gesamtprojekt

---

## MemIntent API

Die offene, standardisierte Schnittstelle für semantische Speicherempfehlungen.

---

## RAMcommendation Engine

Der Linux-Controller samt externem Katalogsystem und eBPF-Adaptern.

Ich würde allerdings nicht vorschnell drei unterschiedliche Marken etablieren. Für den Anfang ist **RAMcommendation** als einheitlicher Projektname vollkommen ausreichend; `memintent` könnte später der Name des Protokolls werden.

Ein kurzer Webcheck ergab eine ältere humorvolle Verwendung von „RAMcommendation“ in einem Hardwareforum, aber keine offensichtlich gleichnamige etablierte Softwarelösung. Dagegen ist **MemRec** bereits der Name eines 2026 veröffentlichten KI-Recommendation-Frameworks und wäre deshalb keine gute Wahl. \[[Question - RAMcommendation (I'll see myself out)](https://forums.tomshardware.com/threads/ramcommendation-ill-see-myself-out.3806004/?utm_source=chatgpt.com); [MemRec: Collaborative Memory-Augmented Agentic Recommender System](https://aclanthology.org/2026.acl-long.2061/?utm_source=chatgpt.com)\] Das ersetzt noch keine Marken-, Domain- und GitHub-Namensprüfung.

**Eine Frage hätte ich zur Positionierung\:** Soll der Name bewusst etwas originell und einprägsam sein, wie *RAMcommendation*, oder eher wie ein nüchterner Linux-Standard klingen, wie *MemIntent*? Beide Richtungen können funktionieren, sprechen aber etwas unterschiedliche Zielgruppen an.

## Prompt:
8.12.2026, 22:24:47

Wie wäre es kürzer: RAMcomm

## Response:
8.12.2026, 22:24:52 · gpt-6-thinking

> **13 Websites durchsucht**
>
> 
>
> 5s nachgedacht

**RAMcomm gefällt mir sogar besser als RAMcommendation.** Kürzer, prägnanter und deutlich besser als Projektname für ein Linux-Werkzeug geeignet.

# RAMcomm

RAM Recommendations

Application-Aware Memory Management for Linux

Der Name hat einige Vorteile\:

- **Nur 7 Zeichen\:** Gut für GitHub, Paketnamen und CLI-Befehle wie `ramcomm attach`\.
- **Doppeldeutigkeit\:** „RAM Recommendation“ und „RAM Communication“ passen beide zu unserer Architektur.
- **Erweiterbar\:** `ramcomm-agent`, `ramcomm-profiler`, `ramcomm-catalog` und `libramcomm`\.
- **Professionell\:** Klingt eher nach einem Infrastrukturprojekt als nach einem Wortspiel.

### Ein kleiner Haken

Ich habe den Namen kurz recherchiert. Es gibt bereits eine Software namens **RAM-COMM** von Axel Technology für Werbeverwaltung im Rundfunk. \[[Third party products \> RamComm integration \> Introduction](https://netia.com/wp-content/uploads/documentations/EN/Admin/introductionrcus.htm?utm_source=chatgpt.com); [RAM Comm-TV: TV Advertising Management](https://www.axeltechnology.com/ram-comm-tv-tv-traffic-business-software/?utm_source=chatgpt.com)\]

Das ist zwar ein völlig anderer Softwarebereich, aber die Bezeichnung ist somit nicht einzigartig. Auch eine ältere, inzwischen aufgegebene US-Markenanmeldung für RAMCOMM existiert. \[[RAMCOMM Trademark - Serial Number 78220499](https://furm.com/trademarks/ramcomm-78220499?utm_source=chatgpt.com)\]

Das ist noch kein Ausschlussgrund, aber vor einer offiziellen Veröffentlichung würde ich eine gründlichere Markenprüfung machen.

**Mein Vorschlag\:** Wir verwenden vorläufig **RAMcomm** als Arbeitstitel und behalten für die Schnittstelle die Bezeichnung *RAMcomm Recommendation API*\.

Ein möglicher Leitsatz wäre\:

*RAMcomm - Let applications tell Linux what memory matters.*

Das bringt unsere Kernidee ziemlich genau auf den Punkt.

## Prompt:
8.12.2026, 22:28:37

Und mit nur einem m, also RAMcom

## Response:
8.12.2026, 22:28:41 · gpt-6-thinking

> **19 Websites durchsucht**
>
> 
>
> 6s nachgedacht

# RAMcom

Memory Recommendations for Linux

Smarter memory. Less RAM.

**RAMcom gefällt mir vom Klang und Schriftbild noch besser als RAMcomm.** Sechs Zeichen, leicht zu merken und ideal für Bezeichnungen wie `ramcom-agent`, `ramcom-api` und `ramcom-catalog`\.

Allerdings hat die kürzere Variante einen Nachteil: **RAMcom ist bereits mehrfach vergeben**, unter anderem an Unternehmen in der Kommunikations- und Elektronikbranche sowie an einen IT-Händler in der Slowakei. \[[Home](https://www.ramcom.co.il/?utm_source=chatgpt.com); [RAMcom s.r.o.](https://sk.linkedin.com/company/ramcom-s-r-o?utm_source=chatgpt.com); [Commercial Audio Visual Company \| National Systems Integration](https://ramcom.ca/?utm_source=chatgpt.com)\]

| Kriterium | RAMcomm | RAMcom |
|--------|--------|--------|
| Kürze | Gut | Sehr gut |
| Technische Aussage | Recommendation + Communication | RAM + Communication |
| Einprägsamkeit | Gut | Sehr gut |
| Eigenständigkeit | Eingeschränkt | Eingeschränkt |

**Mein Favorit ist inzwischen RAMcom**, allerdings vorläufig nur als Projektname. Bevor du daraus eine langfristige Open-Source-Marke machst, würde ich noch die Namensrechte und GitHub-/Domain-Verfügbarkeit gezielt prüfen.

Eine schöne technische Auflösung wäre übrigens\:

**RAMcom - Resource-Aware Memory Communication**

Das lässt die Tür für zukünftige Speichertechnologien offen und passt hervorragend zu unserer Idee eines Kommunikationsstandards zwischen Anwendungen und Memory-Management.

## Prompt:
8.12.2026, 22:50:26

MemCom, FlexMem, MemPol (Memory-Policy), RAM-Sem (Semantics), TieRAM (Tiering), MemProf (profiling)

## Response:
8.12.2026, 22:50:30 · gpt-6-thinking

Die sechs Namen haben unterschiedliche Stärken: Einige passen besser zu einem offenen Standard, andere eher zur Engine oder zum Profiler. Ich prüfe kurz, welche bereits im Software- und Speicherbereich verwendet werden – das ist für ein langfristiges Linux-Projekt wichtiger als nur der Klang.

> **29 Websites durchsucht**
>
> 
>
> 12s nachgedacht

Von deinen sechs Vorschlägen sehe ich **RAM-Sem und TieRAM vorne**\. Beide sind kurz, technisch verständlich und haben eine relativ klare Bedeutung.

Die Recherche zeigt aber auch: Drei der anderen Namen sind bereits auffällig nahe an etablierten Projekten aus genau unserem Fachgebiet.

| Name | Fachliche Passung | Bestehende Verwendung | Mein Urteil |
|--------|--------|--------|--------|
| **MemCom** | Sehr gut für API und Kommunikation | Bereits als Softwareprodukt „MemCom“ verwendet \[[MemCom and MemCom Pro Data Manager](https://www.smr.ch/products/memcom/?utm_source=chatgpt.com)\] | Eher vermeiden |
| **FlexMem** | Gut für eine flexible Tiering-Engine | Bereits ein Memory-Tiering-Forschungssystem der USENIX ATC 2024 \[[{FlexMem}: Adaptive Page Profiling and Migration for Tiered Memory](https://www.usenix.org/conference/atc24/presentation/xu-dong?utm_source=chatgpt.com)\] | Ausscheiden |
| **MemPol** | Gut für Policy-Controller | Bereits mehrere Forschungsarbeiten zur Speicherbandbreitenregulierung \[[MemPol: polling-based microsecond-scale per-core memory bandwidth regulation](https://link.springer.com/article/10.1007/s11241-024-09422-8?utm_source=chatgpt.com); [MemPol: Policing Core Memory Bandwidth from Outside of the Cores \| IEEE Conference Publication](https://ieeexplore.ieee.org/abstract/document/10155717?utm_source=chatgpt.com)\] | Ausscheiden |
| **RAM-Sem** | Sehr gut für semantische Empfehlungen | Keine offensichtliche Kollision in der bisherigen Suche | Starker Kandidat |
| **TieRAM** | Sehr gut für Tiering | Keine offensichtliche Kollision in der bisherigen Suche | Starker Kandidat |
| **MemProf** | Gut für Profiler/Kataloggenerator | Bereits etablierter LLVM-Memory-Profiler \[[MemPGO: Profile-Guided Memory Optimization for LLVM](https://www.llvm.org/docs/MemPGO.html?utm_source=chatgpt.com)\] | Ausscheiden |

## Meine beiden Favoriten im direkten Vergleich

# RAM-Sem

RAM Semantics

---

Beschreibt den eigentlichen Innovationskern: die Bedeutung von Speicher für Anwendungen.

# TieRAM

Tiering + RAM

---

Beschreibt das konkrete Ergebnis: intelligentes RAM-Tiering.

**Ich würde RAM-Sem als Standardnamen und TieRAM als möglichen Namen der Engine bevorzugen.** Damit könnte die semantische Schnittstelle langfristig unabhängig vom konkreten Speicherverfahren bestehen.

Ein Nachteil von RAM-Sem: Ohne Bindestrich wird daraus „RAMSEM“. Diese Schreibweise hat bereits andere Verwendungen, darunter einen älteren OS/2-Begriff für Semaphoren und ein bestehendes Unternehmen außerhalb der IT. \[[SG24-4640-00](https://bitsavers.org/pdf/ibm/pc/os2/OS2_3.x/SG24-4640_OS2_Debugging_Handbook_Vol_1_Basic_Skills_and_Diagnostic_Techniques_Feb96.pdf?utm_source=chatgpt.com#page=152); [Ramsem](https://ramsem.com/?utm_source=chatgpt.com)\] Das ist nicht automatisch ein rechtliches Hindernis, aber für Markenbildung und Suchbarkeit relevant.

**Wenn du nur einen einzigen Namen für alles willst, würde ich momentan TieRAM wählen.** Er ist eigenständiger als die übrigen Vorschläge, klingt wie ein Linux-Infrastrukturprojekt und lässt sich gut in Produktkomponenten aufteilen: `tieram`, `tieram-agent`, `tieram-catalog`\.

Allerdings ist auch das noch keine vollständige Marken-, Domain- oder GitHub-Verfügbarkeitsprüfung.

## Prompt:
8.12.2026, 22:54:55

Übernimm daie Ergebnisse der dritten deepresearche und die Namens- sowie kommerzialisierungs-Überlegungen ins repo.

## Response:
8.12.2026, 22:55:00 · gpt-6-thinking

Ich übernehme die dritte Recherche als eigenständiges Dokument und ergänze die strategischen Überlegungen zu Projektname, offener API, Lizenzierung und möglicher Finanzierung. Dabei halte ich die Namenswahl ausdrücklich noch offen und ändere die Lizenz des öffentlichen Repositories nicht ungefragt.

> **Aktualisierte Dokumentation, Backlog und Forschungsinhalte im GitHub-Repository**
>
> 
>
> 2m 11s nachgedacht

Die Ergebnisse der dritten Deep Research sind jetzt im Repository dokumentiert\:

[Deep Research III - Externally Instrumented Recommendation Memory Tiering](https://github.com/moamarch/linux_memory_tearing/blob/main/research/deep-research-externally-instrumented-2026-12-08.md)

Die neue Datei enthält die Architektur mit externem Recommendation-Katalog, verwandte Forschungsarbeiten, die Grenzen von Stock Linux, eine technische Machbarkeitsmatrix und den geplanten PoC mit Memcached, PostgreSQL und RocksDB.

**Zur Herkunft\:** Das ist eine ausführliche redaktionelle Übernahme der Forschungsergebnisse, kein wortgetreuer Export des Deep-Research-Originalberichts.

Ich ergänze jetzt noch die Namens- und Kommerzialisierungsstrategie sowie die Verweise in der Projektdokumentation.

**Erledigt. Alles ist auf GitHub im Branch `main` committed und anschließend überprüft.**

**3 neue Markdown-Dateien**

**README und BACKLOG aktualisiert**

**Alle 5 Dateien auf GitHub verifiziert**

## Neue Dokumente

**[Deep Research III - Externe Recommendation-Kataloge](https://github.com/moamarch/linux_memory_tearing/blob/main/research/deep-research-externally-instrumented-2026-12-08.md)**

Forschungsbefunde zu eBPF, uprobes, bestehenden Projekten, Linux-Standardfunktionen, Kernel-Grenzen, Katalogformat und PoC-Roadmap.

---

**[Projektname und Positionierung](https://github.com/moamarch/linux_memory_tearing/blob/main/strategy/project-naming.md?utm_source=chatgpt.com)**

Alle diskutierten Namen einschließlich RAMcom, RAM-Sem und TieRAM, Vor- und Nachteile sowie offene Entscheidungen.

---

**[Open Source und Kommerzialisierung](https://github.com/moamarch/linux_memory_tearing/blob/main/strategy/open-source-and-commercialization.md?utm_source=chatgpt.com)**

Die drei Projektziele, mögliche Lizenzmodelle, Sponsoring, kommerzielle Nutzung, geistiges Eigentum und organisatorische Fragen.

Außerdem habe ich die Architekturprioritäten im [github.com](https://github.com/moamarch/linux_memory_tearing/blob/main/BACKLOG.md?utm_source=chatgpt.com) angepasst: **Zuerst externe Instrumentierung unveränderter Anwendungen, danach optional native API-Integration und erst bei nachgewiesenem Bedarf Kernel-Erweiterungen.**

Die Namenswahl und Lizenzierung bleiben bewusst offen. Auch der bestehende Repository-Name wurde nicht verändert.

## Prompt:
8.12.2026, 23:00:26

Unsere konversation geht ja schon länger und hat so ganz anders gestartet. Sollten wir diese vorüberlegungen, welche uns hier her gebracht haben auch ins repo nehmen? Ich denke ja.

## Response:
8.12.2026, 23:00:33 · gpt-6-thinking

Ja. Gerade bei einem Forschungsprojekt ist die Entstehung der Fragestellung wertvoll: Sie erklärt, warum wir bestimmte Ansätze verworfen oder weiterentwickelt haben. Ich würde daraus keine bloße Gesprächszusammenfassung machen, sondern eine nachvollziehbare **Entscheidungs- und Ideengeschichte** mit Ausgangshypothesen, Wendepunkten und offenen Fragen – und sie mit den bestehenden Forschungsdokumenten verlinken.

> **Wird abgerufen**
>
>
> **Rekonstruierte Memory-Tiering-Idee und ordnete Hardware-Hypothesen**
>
> 
>
> 1m 11s nachgedacht

Ja - und ich habe die Entstehungsgeschichte bereits als eigenständiges Dokument ins Repository übernommen\:

**[github.com](https://github.com/moamarch/linux_memory_tearing/blob/main/history/idea-evolution.md?utm_source=chatgpt.com)**

Das Dokument zeichnet die Entwicklung nach: von MRAM und CXL über Software-Tiering auf Standardhardware, die Grenzen reiner Hotness-Analyse und die freiwillige Recommendation-API bis zum externen semantischen Katalog.

Mir war wichtig, dabei nicht nur unsere heutigen Ideen festzuhalten, sondern auch **warum sich die Richtung jeweils geändert hat**\. Die ursprünglichen Hypothesen und offenen Fragen bleiben erkennbar. Es ist eine rekonstruierte Entscheidungsgeschichte, kein wortgetreues Chatprotokoll.

Zusätzlich ist die Entstehungsgeschichte jetzt direkt im [github.com](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com) verlinkt. Beide Änderungen sind auf GitHub committed und überprüft.

Das Dokument erfüllt damit auch einen langfristigen Zweck: Wenn später andere Entwickler dazukommen, können sie nachvollziehen, **welches Problem wir ursprünglich lösen wollten, weshalb wir bestimmte Entscheidungen getroffen haben und welche Annahmen noch überprüft werden müssen**\.

Für die weitere Entwicklung würde ich dieses Prinzip beibehalten: Neue grundlegende Architekturentscheidungen dokumentieren wir künftig mit ihrer Begründung und den verworfenen Alternativen.

## Prompt:
9.12.2026, 06:23:12

Weil wer ursprünglich über diese Ganzen ausgeklügelten Hardwareschichten gesprochen haben. Im Endeffekt ist mein System, das wir da gerade entwickeln mit dieser Recommendation API vollkommen unabhängig vom Hardware-System dahinter und auch ein Hardware-System mit mehreren Layern würde davon profitieren. Der einzige Unterschied ist, dass die CPU über mein Recommendation-System direkt in den richtigen speicher Layer reinschieben.  könnte

## Response:
9.12.2026, 06:23:21 · gpt-6-thinking

> **3 Websites durchsucht**
>
> 
>
> 13s nachgedacht

Genau. **Und damit schließt sich der Kreis zu unserer ursprünglichen MRAM-/CXL-Idee.**

Was zunächst wie zwei unterschiedliche Forschungsrichtungen aussah, ist eigentlich eine saubere Trennung zwischen **Speichersemantik** und **Speicherhardware**\.

Unsere Recommendation-API müsste gar nicht wissen, ob das System über 32 GB DRAM, mehrere NUMA-Knoten, CXL-Speicher, MRAM oder NVMe-Swap verfügt.

Sie würde lediglich beschreiben\:

- Wie wichtig sind diese Daten für die Anwendungsleistung?
- Wie wahrscheinlich ist ein baldiger Zugriff?
- Wie empfindlich sind die Daten gegenüber zusätzlicher Zugriffslatenz?
- Wie lange werden sie voraussichtlich benötigt?
- Sind sie leicht rekonstruierbar?

**Was daraus folgt, entscheidet eine separate Placement-Engine anhand der tatsächlich vorhandenen Speicherhierarchie.**

Das macht den Ansatz deutlich allgemeiner als einen reinen Linux-Swap-Optimierer.

Es gibt allerdings eine wichtige technische Korrektur an deiner Vorstellung: Die CPU würde die Daten normalerweise nicht selbst aufgrund unserer API unmittelbar in die richtige Speicherschicht verschieben. Unsere Empfehlungen würden von einer Policy- beziehungsweise Placement-Komponente interpretiert. Diese nutzt dann Betriebssystem- und gegebenenfalls Hardwaremechanismen für Platzierung oder Migration.

## So könnte das mit mehreren Speicherschichten aussehen

**Anwendung / externer Katalog**

Semantik · Lebensdauer · Latenzanforderung · Nutzungshinweise

**Offene Recommendation API**

Einheitliche, hardwareunabhängige Empfehlungen

**Placement-/Tiering-Engine**

Kapazität · reale Zugriffskosten · SLO · Speicherdruck

Konzeptionelle Architektur: Die unteren Schichten sind unterschiedliche Backends, keine automatisch gleichartig adressierbaren Speicherstufen.

Entscheidend ist der Unterschied zwischen zwei technischen Fällen\:

**1\. Direkt CPU-adressierbarer Speicher, beispielsweise DRAM und entsprechend eingebundenes CXL-RAM**

Linux kann Seiten bereits beim ersten physischen Zuordnen auf geeigneten NUMA-Knoten platzieren und unter bestimmten Bedingungen zwischen Knoten migrieren. Dafür existieren unter anderem `mbind()`, NUMA-Memory-Policies und Page-Migration. \[[NUMA Memory Policy](https://docs.kernel.org/admin-guide/mm/numa_memory_policy.html?utm_source=chatgpt.com); [Page migration](https://docs.kernel.org/mm/page_migration.html?utm_source=chatgpt.com); [mbind(2)](https://www.man7.org/linux/man-pages/man2/mbind.2.html?utm_source=chatgpt.com)\]

Hier kommt deine Vorstellung einer **frühzeitigen Platzierung im richtigen Layer** besonders gut zum Tragen. Idealerweise sparen wir uns spätere, teure Migrationen.

**2\. Nicht direkt als normaler RAM adressierbarer Speicher, beispielsweise NVMe-Swap**

Hier geht es um Reclaim, Komprimierung, Auslagerung und Page-Faults. Die CPU kann nicht einfach einen normalen Load auf eine ausgelagerte SSD-Seite ausführen. Das Betriebssystem muss sie gegebenenfalls zurückholen.

Unsere Empfehlung kann auch hier helfen, aber über andere Mechanismen.

## Eine interessante Konsequenz für die API

Ich würde die API deshalb bewusst **nicht** so gestalten\:

```c
recommend_memory_tier(ptr, CXL_MEMORY);
```

Sondern eher\:

```c
recommend_memory(ptr, {
    .latency_class = LATENCY_SENSITIVE,
    .expected_reuse = SOON,
    .lifetime = TEMPORARY
});
```

Dann könnte dieselbe Empfehlung auf deinem heutigen Proxmox-Rechner etwas anderes auslösen als auf einem Server mit 256 GB DRAM und 1 TB CXL-Speicher.

Das wäre eine sehr wichtige Architekturentscheidung: **Die Anwendung beschreibt ihre Anforderungen, aber nicht die Speichertechnologie.**

Und wir könnten sogar noch weiterdenken: Die Recommendation-Schnittstelle wäre zunächst die gemeinsame Sprache. Unterschiedliche Engines könnten konkurrierende Implementierungen dieser Sprache anbieten.

Das wäre für mich tatsächlich die stärkste langfristige Vision des Projekts - und ein schöner Rückbezug auf die ursprüngliche Idee mit den ausgeklügelten Hardware-Schichten.

**Ich würde dieses Prinzip ausdrücklich als grundlegende Architekturentscheidung in unserer Projektdokumentation festhalten\:** *Semantic Recommendations are hardware-agnostic; placement and migration are backend responsibilities.*

## Prompt:
9.12.2026, 06:27:30

Unsere Empfehlung kann auch hier helfen, aber über andere Mechanismen.
Ja, so meinte ich das. Wenn die Empfehlung überall verwenbar mitgeschickt wird, kann was auch immer sie nutzen und funktionierr besser als mit reinen Algorithmen.

## Response:
9.12.2026, 06:27:33 · gpt-6-thinking

Genau. **Die Recommendation ist eine zusätzliche Informationsebene, die unabhängig vom eigentlichen Speichermanagement existiert.**

Das ist der entscheidende Unterschied zu klassischen Memory-Tiering-Ansätzen.

Heute versucht das Betriebssystem aus beobachtbarem Verhalten abzuleiten, welche Speicherseiten wichtig sind. Unsere Schnittstelle würde eine weitere Informationsquelle bereitstellen: **Was weiß die Anwendung selbst über die Bedeutung ihrer Daten?**

Diese Information könnte anschließend von ganz unterschiedlichen Systemen genutzt werden\:

- **Linux-Reclaim\:** Welche Seiten sollten bevorzugt im RAM bleiben?
- **NUMA/CXL-Tiering\:** Wo sollten Daten möglichst schon bei der Allokation platziert werden?
- **zswap/NVMe\:** Welche Bereiche eignen sich eher zur Auslagerung?
- **Hypervisor\:** Welche Speicherbereiche sind für die Leistung einer VM besonders wichtig?
- **Zukünftige Speicherarchitekturen\:** Welche Entscheidungen lassen sich aus semantischen Anforderungen ableiten?

Damit hätten wir drei voneinander unabhängige Ebenen\:

**Anwendung oder externer Katalog → semantische Recommendation → beliebige Consumer/Placement-Engine.**

Wichtig ist mir nur eine Einschränkung: Die Empfehlung macht einen Algorithmus nicht automatisch besser. Sie liefert zusätzliche, möglicherweise wertvolle Informationen, die der Consumer mit seinen eigenen Messwerten abgleichen muss. Falsche oder veraltete Empfehlungen dürfen das System nicht verschlechtern.

Eine weitere spannende Konsequenz ergibt sich daraus: Wir sollten die Recommendation **nicht zwingend als Attribut jedes einzelnen Speicherzugriffs transportieren**\. Effizienter wäre eine Registrierung beziehungsweise Aktualisierung von Empfehlungen für Objekte, Regionen oder Lebenszyklen. Verschiedene Consumer können diese Informationen dann bei Bedarf verwenden.

Das führt zu einer sehr klaren Projektvision\:

> **Ein offener Standard, mit dem Anwendungen die Bedeutung ihrer Speicherinhalte beschreiben können – unabhängig davon, welche Hardware, welches Betriebssystem oder welcher Algorithmus diese Informationen nutzt.**

Damit wird unser bisheriger Linux-Tiering-Controller eigentlich nur noch die **erste Referenzimplementierung eines möglichen allgemeinen Memory-Semantics-Standards**\.

Und das würde ich auch so als langfristiges Ziel im Repository formulieren.

## Prompt:
9.12.2026, 06:29:37

"Effizienter wäre eine Registrierung beziehungsweise Aktualisierung von Empfehlungen für Objekte, Regionen oder Lebenszyklen. "
Klingt wie Kafka für Speicherbewegungen.

## Response:
9.12.2026, 06:29:39 · gpt-6-thinking

Ja\! **Kafka ist tatsächlich eine sehr passende Analogie - allerdings eher für Speichersemantik als für Speicherbewegungen.**

Wir könnten unsere Recommendation-API als eine Art **Event-Bus für Memory-Semantics** betrachten.

Die Anwendung beziehungsweise unser externer Katalog veröffentlicht Ereignisse\:

```text
ALLOCATED       Region 4711 → LATENCY_CRITICAL
STATE_CHANGED   Region 4711 → RECLAIM_PREFERRED
WILL_NEED       Region 4711 → in 500 ms
RELEASED        Region 4711
```

Verschiedene Consumer können diese Informationen unabhängig voneinander nutzen.

**Producer**

Native API · eBPF-Adapter · Runtime · Katalog

**Memory Semantics Bus**

Region-ID · Empfehlung · TTL · Confidence · Version

Linux Reclaim

NUMA / CXL

zswap / NVMe

Hypervisor

Das Interessante daran: **Die Producer müssen nicht wissen, welche Consumer existieren.** Und die Consumer müssen nicht wissen, ob ein Hinweis aus nativem Anwendungscode, einem eBPF-Adapter oder einem durch LLM-Analyse erzeugten Katalog stammt.

Allerdings würde ich *nicht Kafka selbst* einsetzen. Ein zentraler Broker, Netzwerkprotokolle, persistentes Event-Log und Kafka-typische Zustellgarantien wären für diesen Anwendungsfall meistens zu schwergewichtig.

Stattdessen könnte die Architektur aus zwei Elementen bestehen\:

1. **Ein kompakter lokaler Event-Stream** für Änderungen, etwa über Shared Memory oder Ringbuffer.
2. **Eine aktuelle State-Registry**, die jederzeit beantwortet: Welche Empfehlung gilt momentan für diesen Speicherbereich?

Der zweite Punkt ist wichtig. Ein Consumer, der später startet, darf nicht darauf angewiesen sein, sämtliche vergangenen Ereignisse nachzulesen. Er braucht einen konsistenten aktuellen Zustand. Außerdem müssen veraltete Regionen und Pointer-Wiederverwendung sicher erkannt werden.

Und einen entscheidenden Unterschied zu Kafka gibt es noch: **Wir übertragen keine Speicherinhalte, sondern ausschließlich Metadaten über ihre Bedeutung.** Die tatsächliche Speicherbewegung bleibt Aufgabe des jeweiligen Consumers.

Ich finde diese Architektur sogar für die Standardisierung interessant. Wir müssten nicht von Anfang an eine umfassende Memory-Tiering-API spezifizieren, sondern könnten zunächst einen kleinen, hardwareunabhängigen **Memory Semantics Event Protocol** definieren.

Darauf könnten sich später verschiedenste Memory-Manager aufsetzen.

**Das ist möglicherweise die eleganteste Abstraktion, die wir bisher für das Projekt gefunden haben: nicht ein neuer Speicheralgorithmus, sondern eine gemeinsame Sprache zwischen Anwendungen und Speicherverwaltung.**

## Prompt:
9.12.2026, 06:46:42

Gut, dann nimm diese letzten Gedanken auch alle noch ins Repo mit auf. Mir gefällt die Richtung auch immer besser.

## Response:
9.12.2026, 06:46:46 · gpt-6-thinking

Ich übernehme die neue Richtung als grundlegende Architekturentscheidung: **hardwareunabhängige Speichersemantik als gemeinsame Informationsebene**, mit einem schlanken Event-Stream und einer aktuellen State-Registry. Ich ergänze außerdem die Entstehungsgeschichte und verlinke die Architektur im README und Backlog.

> **Prüfte Integrationsanforderungen, aktualisierte Dokumentation und verifizierte Tool-Verfügbarkeit**
>
> 
>
> 1m 15s nachgedacht

**Erledigt. Die jüngsten Architekturüberlegungen sind jetzt im GitHub-Repository dokumentiert, committed und überprüft.**

## Neues Architekturkonzept

**[Memory Semantics Plane – Architekturentwurf](https://github.com/moamarch/linux_memory_tearing/blob/main/architecture/memory-semantics-plane.md?utm_source=chatgpt.com)**

Ein ausführliches neues Dokument mit dem hardwareunabhängigen Recommendation-Modell, Producer-/Consumer-Architektur, Event-Stream, State-Registry, Beispielschema und technischen Grenzen.

Die zentrale Architektur sieht jetzt so aus\:

**Anwendungen und externe Kataloge**

Liefern semantische Empfehlungen

**Memory Semantics Plane**

Events · State-Registry · Recommendation-API

Linux / NVMe

NUMA / CXL

Hypervisor

Künftige Hardware

## Bestehende Dokumentation ergänzt

- [github.com](https://github.com/moamarch/linux_memory_tearing/blob/main/history/idea-evolution.md?utm_source=chatgpt.com)\: Der Kreis von MRAM/CXL zurück zur hardwareunabhängigen Semantik ist als neuer Wendepunkt dokumentiert.
- [github.com](https://github.com/moamarch/linux_memory_tearing?utm_source=chatgpt.com)\: Die langfristige Projektvision ist jetzt ausdrücklich beschrieben.
- [github.com](https://github.com/moamarch/linux_memory_tearing/blob/main/BACKLOG.md?utm_source=chatgpt.com)\: Neue Entwicklungsaufgaben für Event-Protokoll, State-Registry, Consumer und Sicherheitsmodell.

Besonders wichtig finde ich diese nun festgehaltene Architekturregel\:

> **Semantic Recommendations are hardware-agnostic; placement and migration are consumer/backend responsibilities.**

Damit wird unser Linux-Tiering-Controller zur ersten möglichen Referenzimplementierung. Der langfristige Kern des Projekts ist dagegen die **offene, wiederverwendbare Beschreibung der Bedeutung von Speicherinhalten**\.

Das ist eine deutlich breitere Forschungsrichtung als unser ursprüngliches Ziel, einfach mehr aus dem RAM deines Proxmox-Servers herauszuholen.

## Prompt:
9.12.2026, 06:51:22

Als Namen könnten wir statt ramsem auch MemSem nehmen, da es ja nicht nur für ram sondern generelle speichernutzung brauchbar ist.

## Response:
9.12.2026, 06:51:25 · gpt-6-thinking

> **14 Websites durchsucht**
>
> 
>
> 4s nachgedacht

**MemSem gefällt mir konzeptionell besser als RAM-Sem.** Es passt deutlich genauer zu der Richtung, die unser Projekt inzwischen genommen hat.

# MemSem

Memory Semantics

Making memory semantics available to every memory manager.

Der entscheidende Vorteil: **MemSem beschreibt die Informationsebene, nicht die Hardware oder einen bestimmten Algorithmus.**

- **RAM-Sem** klingt nach einer Schnittstelle speziell für Arbeitsspeicher.
- **TieRAM** klingt nach einer konkreten Memory-Tiering-Engine.
- **MemSem** passt zur API, zu den externen Katalogen und zum Memory Semantics Bus gleichermaßen.

Ich könnte mir deshalb folgende Struktur vorstellen\:

| Bestandteil | Name |
|--------|--------|
| Gesamtprojekt und offener Standard | **MemSem** |
| Semantische Schnittstelle | MemSem API |
| Event-Stream und State-Registry | MemSem Runtime |
| Externe Anwendungskataloge | MemSem Catalog |
| Linux-Referenzimplementierung | MemSem Linux oder TieRAM |

### Ein Haken bei der Namensprüfung

Bei meiner Recherche habe ich bereits ein Open-Source-Projekt namens [memsem](https://github.com/WindSeries83/memsem?utm_source=chatgpt.com) gefunden. Es handelt sich um einen semantischen Speicher für KI-Agenten, also einen anderen technischen Bereich. Der Name wird auch als npm-Paket verwendet. \[[memsem](https://neoneye.github.io/agent-memory-atlas/systems/memsem/?utm_source=chatgpt.com); [memsem: MCP semantic memory server for AI agents](https://bestmcp.it/knowledge-memory/memsem/?utm_source=chatgpt.com); [memsem — MIT License (npm)](https://licensie.com/npm/packages/memsem?utm_source=chatgpt.com)\]

Das bedeutet nicht automatisch, dass wir MemSem nicht verwenden dürfen. Es ist aber eine relevante Kollision, besonders bei Suchmaschinen, GitHub und Paketnamen. Eine Markenprüfung steht noch aus.

**Meine Einschätzung\:** Von der Bedeutung her ist MemSem derzeit mein Favorit. Als endgültigen Projektnamen würde ich ihn erst nach einer gründlicheren Kollisionsprüfung festlegen.

Gerade der Begriff **Memory Semantics** trifft inzwischen ziemlich präzise, was wir eigentlich standardisieren wollen.

## Prompt:
9.12.2026, 06:54:24

SeMeO semantic memory optimization

## Response:
9.12.2026, 06:54:27 · gpt-6-thinking

> **10 Websites durchsucht**
>
> 
>
> Ein paar Sekunden nachgedacht

**SeMeO - Semantic Memory Optimization** gefällt mir bisher am besten als Name für das Gesamtprojekt.

# SeMeO

Semantic Memory Optimization

Describe memory semantics. Optimize memory everywhere.

Der Name hat gegenüber unseren bisherigen Kandidaten einige Vorteile\:

- **Nur fünf Zeichen\:** Kurz und gut als Projektname, GitHub-Repository oder CLI (`semeo`\).
- **Hardwareunabhängig\:** Kein RAM, DRAM, CXL oder Tiering im Namen.
- **Passende Bedeutung\:** Er verbindet unsere offene Semantik mit dem Ziel, Speichernutzung zu optimieren.
- **Erweiterbar\:** `semeo-api`, `semeo-catalog`, `semeo-agent`, `semeo-linux`\.

### Eine Unterscheidung würde ich beibehalten

**SeMeO** wäre das Gesamtprojekt, während wir die offene Schnittstelle beispielsweise **SeMeO Memory Semantics Protocol** nennen könnten.

Damit bleibt klar: Das Protokoll stellt Informationen bereit. Die Optimierung übernehmen unterschiedliche Consumer.

### Namensverfügbarkeit

Bei einer ersten Websuche habe ich kein etabliertes Linux-Memory-Projekt mit genau diesem Namen gefunden.

Allerdings existiert bereits eine Softwareplattform namens **SEMEO**, die KI zur semantischen Analyse verwendet. Außerdem wird SEMEO von weiteren Unternehmen verwendet. \[[Termeni și condiții](https://semeo.ro/app/termeni-conditii/?utm_source=chatgpt.com); [Intervention](https://www.semeo.fr/en/intervention/?utm_source=chatgpt.com)\]

Das ist wegen der Nähe zu Software und semantischer Analyse eine ernstzunehmende Namenskollision, die wir vor einer endgültigen Entscheidung prüfen sollten. Die Schreibweise *SeMeO* allein schafft keine rechtliche Unterscheidung.

**Mein Zwischenfazit\:** Fachlich und sprachlich ist SeMeO mein bisheriger Favorit. Als Marke müssen wir ihn noch absichern.



---
Powered by [ChatGPT Exporter](https://www.chatgptexporter.com)