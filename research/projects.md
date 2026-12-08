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