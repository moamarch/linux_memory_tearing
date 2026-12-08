# Messmetriken und Akzeptanzkriterien

| Metrik | Zweck |
| --- | --- |
| Throughput/TPS | Nutzerseitige Leistung |
| p50/p95/p99 | Latenzrisiko |
| PSI some/full | Zeitverlust durch Speicherdruck |
| workingset_refault | Kalte Daten unerwartet wieder heiß |
| swap in/out, major faults | Paging-Kosten |
| CPU user/system | Agent-/Kernel-Overhead |
| NVMe IOPS, Write-Bytes, Latenz | Kosten, Auslastung, Verschleiß |
| Physical RAM allocated/reclaimed | Host-seitige wirtschaftliche Einsparung |

## Beispiel-SLA (Hypothese)
>=95 % Baseline-Durchsatz, <=110 % Baseline-p99, keine OOMs, begrenzter Swap-Write-Overhead.

**Keine behaupteten Messergebnisse:** Schwellenwerte müssen zum Workload passen; nach Möglichkeit Konfidenzintervalle über Wiederholungen auswerten.