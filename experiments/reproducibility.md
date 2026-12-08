# Reproduzierbarkeit, Protokoll und Sicherheit

## Vor jedem Run
Kernel `uname -a`, Guest-/Host-Memory-Konfiguration, MGLRU/THP, cgroup2-Statistiken, DAMON-Fähigkeiten, zswap Compressor/Pool, Swap-Devices, swappiness, page-cluster, vCPU-Pinning, QEMU/Proxmox-Version, Storage-/ZFS-ARC-Settings, Workloadrevision, Seeds, Cache-Warmup, Runs/Timeouts, Monitoring-Revision protokollieren.

## Jeder Run
- Eindeutige Run-ID + Git-Commit der Testsoftware
- Start-/Endzeit und Lastprofil
- Original-Konfiguration und Änderungen
- Rohdaten TPS/QPS, p50/95/99/999 und Errors
- PSI memory/IO, `memory.stat`, `memory.current`, Swap, Refaults, CPU, Block-IO, zswap
- Host-QEMU RSS/PSS, Host PSI, Swap, ARC und Device-I/O
- Failure-/Rollback-Ereignisse

## Design
- Mindestens drei unabhängige Wiederholungen als **Mindestbeginn**, mehr wenn Streuung hoch.
- Reihenfolge randomisieren; Warmup und Steady State getrennt auswerten.
- Alle Optionen gegen denselben festen Workload-Satz/Seed-Bestand, zusätzlich Holdout-Workloads.
- Batchweise Änderung der RAM-Limits, keine gleichzeitige Veränderung weiterer Variablen.
- Keine raw Benchmark-Datasets committen; nur reproduzierbare Generatoren, schematisierte CSV und aggregierte Ergebnisse.

## Sicherheitsgrenzen
- Keine echten Host-/Produktionsdaten, Credentials, IPs oder persönlichen Pfade ins öffentliche Repo.
- Policy zunächst nur in Test-Guest. Der produktive Proxmox-Host darf nicht als Reclaim-Testobjekt verwendet werden.
- OOM-Watchdog / Systemd-Restart / Service-Aufrechterhaltung separat testen.
- Rollback: Aktuator stoppen, DAMOS deaktivieren, memory.high auf Vorgängerwert, keine weiteren Reclaim-Writes, zswap/Swap nicht abrupt unmounten.

## Ergebnisreport
Konfiguration, SLO, Arbeitslast, Ergebnisverteilung/CI, RAM/CPU/SSD-Bilanz, Host-Nettoergebnis, Abweichungen und vollständige negativergebnisse.
