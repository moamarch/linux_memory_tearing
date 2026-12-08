# Guest-/Host-Control Plane – Phase 2

**Nicht** Teil des Phase-1-Guest-PoC.

## Orchestrierung

```text
App SLO + PSI + Refaults (Guest)
            |
            v
Guest policy: safe reclaim, make pages free
            |
            v
Free Page Reporting / Balloon / virtio-mem
            |
            v
Host: verify QEMU RSS/PSS, host PSI, swap, ZFS ARC
            |
            v
Host scheduler: reassign budget to another VM
```

Der Host darf nicht einfach RAM abziehen, ohne dass der Guest einen stabilen Working-Set-Zustand erreicht. Umgekehrt bedeutet Guest Swap keine physische Host-Rückgabe. Backpressure des Host Controllers verhindert Doppel-Paging und SLO-Ping-Pong.

## Host-Schutz
- Maximal erlaubtes Overcommit, pro-VM Minimum, Wiederanstieg-Reserve und Cooldown
- Keine Expansion, wenn Host-Swap/PSI/ZFS ARC die echte Kapazität kaschieren
- Zwei-VM-Szenario mit phasenverschobenen Hotsets als notwendiger Nachweis
- Agent-Failure: VM bleibt lauffähig, Guest-Kernel reclaimt weiterhin normal, Host gibt ausreichend RAM zurück

## Technische Fragen vor Umsetzung
- Welche Proxmox-Version / QEMU-Maschinenversion? Welche virtio-mem-Unterstützung ist tatsächlich exponiert?
- Free Page Reporting vs. Balloon: wer liefert welche Metrik und welcher Mechanismus decommittet wirklich?
- Wie wird RAM auf Host-Seite gemessen: QEMU RSS/PSS/Private Dirty; was leisten KSM und ZFS ARC?
- Workloadprofile und Datenlokalität vorgehaltener Nextcloud-/Immich-ähnlicher Dienste nur anonymisiert und **nicht** auf Produktionshost testen.

Quellen: [Free Page Reporting](https://docs.kernel.org/mm/free_page_reporting.html), [virtio-mem](https://conf.researchr.org/details/vee-2021/vee-2021-papers/4/virtio-mem-Paravirtualized-Memory-Hot-Un-Plug), [HyperAlloc](https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/).
