# Open-Source-Projekte und Werkzeuge

| Projekt | URL | Nutzen |
| --- | --- | --- |
| DAMO | https://github.com/damonitor/damo | DAMON-Steuerung und Analyse |
| Senpai | https://github.com/facebookincubator/senpai | PSI-orientiertes Memory Reclaim |
| vmtouch | https://github.com/hoytech/vmtouch | File-Page-Cache inspizieren, vorladen und verdrängen |
| Linux kernel | https://github.com/torvalds/linux | DAMON, MGLRU, zswap, cgroup-Kernelfunktionen |
| QEMU | https://www.qemu.org/docs/master/system/devices/cxl.html | CXL-Geräte emulieren, spätere Teststufe |

## Einordnung
- **DAMO + Senpai** sind die wichtigsten Ausgangspunkte für einen Userspace-Policy-Agenten.
- **vmtouch** betrifft primär dateibasierte Pages, nicht anonymen Heap.
- **zswap, MGLRU und cgroups v2** sind Kernelfunktionen, keine zusätzlichen Cache-Daemons.
- Für Proxmox muss Guest-Memory-Effizienz getrennt von physisch wiederverfügbarem Host-RAM betrachtet werden.

## Prüffragen
Version/Kernelkompatibilität, Wartungszustand, Lizenz, erforderliche Privilegien, Schnittstellen-Stabilität, Ressourcenoverhead und Messbarkeit.
---

## Neue Open-Source- und Artifact-Kandidaten (08.12.2026)

| Projekt | URL | Status für unseren PoC |
| --- | --- | --- |
| OBASE | https://github.com/WiscADSL/obase | P1: Hotness-Fragmentation/Allocator, App-Eingriffe |
| Chrono | https://github.com/SJTU-DDST/chrono-project | P1 konzeptionell, eigener Kernel-Fork |
| SOAR/ALTO | https://github.com/MoatLab/SoarAlto | P1: Kritikalitätsmodell, Forschungssystem |
| HeMem | https://github.com/cuhk-mass/hemem | P2: Hardware-Sampling/Optane |
| MEMTIS | https://github.com/cosmoss-jigu/memtis | P2: Seitenklassifikation, Kerneländerungen |
| Eden | https://github.com/eden-farmem/eden | P2: App-Hints, RDMA/Userfaultfd |
| AIFM | https://github.com/AIFM-sys/AIFM | Kontrast: weniger transparent, App-integrativ |
| Fastswap | https://github.com/clusterfarmem/fastswap | P3: RDMA-/Legacy-Kernel |
| HyperAlloc | https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/ | P2: Host/Guest-Forschung |

[Vollständige strukturierte Matrix](../sources/projects.csv) enthält getrennte Felder für Lizenz-/Reife-Prüfstatus, Hardware und Kernelabhängigkeit. **Nicht verifizierte Lizenz oder Wartung ist explizit als unverified / not checked markiert.** Vor Codeübernahme Lizenz und tatsächliches Repository prüfen.

Beachte: Der OBASE-Code ist öffentlich, seine objektbasierte Optimierung setzt aber **nicht** das Ziel der rein transparenten Standard-Linux-Policy ohne Anwendungsänderung um. Seine wesentliche Rolle für uns ist die wissenschaftliche Reclaim-Obergrenze.
