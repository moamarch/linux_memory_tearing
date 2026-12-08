# Adaptive Memory Policy Controller (Entwurf)

## Designprinzipien
- Userspace-first, Linux-Standardschnittstellen, keine neuen Kernel-Patches als Startbedingung.
- Sicherheit: nur cgroup-/VM-spezifische Eingriffe, nie ungeprüft auf dem produktiven Host.
- Adaptive Steuerung **nach Anwendungssignal**, nicht nur nach belegtem RAM.

## Inputs
PSI some/full, throughput/latency SLA, memory.current, workingset_refault, pgscan/pgsteal, swap IO, CPU-Steal, NVMe-Latenzen.

## Outputs
memory.high / memory.reclaim, DAMOS-Reclaim-Policies, zswap-Konfiguration (nicht ständig toggeln), Ballooning in gesonderter Host-Phase.

## Policy-Skizze
1. Auf definiertem Benchmark das Ausgangsniveau und SLA erfassen.
2. RAM-Budget vorsichtig reduzieren; Cooldown pro Änderung.
3. Bei hoher PSI, Refaults oder schlechter p99 umgehend zurückregeln.
4. Workload-Wechsel erkennen und Migration/Prefetch-Option evaluieren.
5. Resultate als Zeitreihe und Konfigurations-Snapshot archivieren.

## Grenzen
Prefetch von anonymem Prozessspeicher ist nicht mit vmtouch allein möglich; Swap-In und Fault-Verhalten erfordern eigene Betrachtung. Konkurrenz mehrerer Tenants kann globale Performance verschlechtern.