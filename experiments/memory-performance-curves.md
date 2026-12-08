# Memory Performance Curves (MDK-inspirierte Auswertung)

## Grundidee
Nicht „x % besser“ bei einer beliebigen RAM-Konfiguration berichten, sondern die ganze Kurve: **realisierter DRAM-Verbrauch gegen p99-/Throughput-Verschlechterung**. Daraus SLA-konforme Minimalbudgets ermitteln.

## Formale Größen
- `M0`: Baseline-RAM unter ausreichender Versorgung und gleicher Workload.
- `M`: zugewiesener bzw. tatsächlich residenter Speicher; **Definition pro Grafik eindeutig**.
- `R = 1 - M/M0`: relatives Savings; negative Werte sind zulässig.
- `L = p99(M)/p99(M0) - 1`: relative Tail-Latency-Verschlechterung.
- `T = throughput(M)/throughput(M0)`: relative Durchsatzquote.
- `S_max = max R` unter `L <= L_budget`, `T >= T_min`, no OOM und SSD-Write-Budget.

Die Kurve für **Guest resident RAM** darf nicht mit Host-QEMU-PSS oder für andere VMs verfügbarem RAM vermischt werden. In Phase 2 eigene Kurve **Host allocatable RAM** führen.

## Diagramme
1. p99(M) vs. Guest effective DRAM, mit Fehlerbalken.
2. Throughput(M) vs. DRAM.
3. PSI und `workingset_refault_*` über DRAM-Budget.
4. SSD-Write-Bytes pro eingespartem GiB.
5. CPU-Zeit (Agent + kswapd) pro eingespartem GiB.
6. Phase 2: reale Host-QEMU-PSS-Reduktion gegen VM2-Zusatzkapazität.

## Datenqualität
- Konfidenzintervalle für Mittelwerte und p99 aus mehreren unabhängigen Runs, ausreichende Anzahl unabhängiger Requests und Workload-Phasen.
- Nicht nur „best run“ veröffentlichen; Rohdaten, Script-Version und Ausreißerregeln mitführen.
- SLO-Budgets **vorher** fixieren; keine adaptive Wahl nach Resultaten.
- Kurven bei Crash, OOM, extremer Kernel-Stallzeit als **gescheitert** markieren, nicht aus Diagrammen entfernen.

Primärquelle: [MDK — Rethinking the Data Center Memory Reclamation Problem (OSDI 2026)](https://www.usenix.org/conference/osdi26/presentation/patel). Alle Formeln/Plotvorschläge hier sind eigene Ableitung.
