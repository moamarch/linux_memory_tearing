# Proxmox-VM-Versuchsplan

## Phase 1 – isolierte Guest-Tests
- Aktueller Linux-Kernel in einer Debian/Ubuntu-VM.
- Feste vCPU-Anzahl, festes RAM-Limit, Ballooning vorerst deaktiviert.
- Eigene virtuelle NVMe-Testdisk für Swap, keine produktiven ZFS-Datasets als Benchmark-Ziel.
- Host-PSI und ZFS-ARC überwachen: Host-Caching kann Ergebnisse verfälschen.
- Reproduzierbare zufällige Zugriffsmuster: uniform, 80/20, 95/5, wechselnde Hotspots.
- Zusätzlich mindestens ein realer Workload (z. B. PostgreSQL oder RocksDB).

## Versuchsreihen
A. RAM ausreichend, ohne Swap (Referenz)
B. RAM reduziert, Linux-Standard
C. RAM reduziert, zswap und MGLRU
D. RAM reduziert, DAMON-/PSI-gesteuertes Reclaim
E. Adaptive kombinierte Policy

## Qualitätsregeln
- Warmup und definierte Laufzeit; mehrere unabhängige Wiederholungen.
- Kernel, Host-Last, Konfiguration, Ressourcenbudget und Rohdaten speichern.
- p99 und Throughput statt ausschließlich Mittelwert betrachten.
- Bei OOM, Swap-Thrashing, extremem PSI oder Host-Memory-Druck Test abbrechen.

## Phase 2
Erst bei positiver Phase 1: zweite VM und Host-seitiges Ballooning/Budgeting untersuchen.