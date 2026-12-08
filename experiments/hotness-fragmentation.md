# Microbenchmark: Hotness Fragmentation

## Fragestellung
Warum kann der Kernel einen theoretisch großen Cold-Object-Bestand nicht reclaimen?

## Vier Varianten mit identischem Arbeitsumfang
1. Hot Objects kompakt in möglichst wenigen Pages.
2. Hot Objects zufällig zwischen Cold Objects verstreut.
3. Hot/Cold-Objekte mit gleicher Gesamtgröße, aber unterschiedlichen Objektgrößen.
4. Kontrollversuch THP on/off (falls passend), sonst Page-Größe fixieren.

## Definitionen
- Gesamtzahl Objekte und Bytes, Hot-Object-Anteil, Objektgröße, Hotset-Zugriffshäufigkeit, Allokator, Seed, Kompressibilität.
- Objekt-Hotness unabhängig von Page-Hotness modellieren.
- Gleicher Workload, gleiche Requestfolge, gleiche Reclaim-Rate, gleicher DRAM-Druck.
- Bei jedem Reclaim-Schritt: netto reduzierte Resident Pages, Refaults, p99, PSI und Swap-IO protokollieren.

## Erwartbares Negativmuster
Verstreutes Hotset: je tiefer reclaimt wird, desto stärker steigen Refaults/p99, ohne dass Netto-Resident-Speicher entsprechend sinkt. **Eine erwartete Möglichkeit, keine eigene Messung**.

Quellen: [OBASE](https://www.usenix.org/conference/osdi26/presentation/banakar), [Hotness Fragmentation Study](https://arxiv.org/abs/2612.02176).
