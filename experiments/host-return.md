# Phase 2: Physische Host-RAM-Rückgabe nachweisen

## Voraussetzung
Phase-1-Guest-Test zeigt positive Memory Performance Curves bei definiertem SLO, SSD-Write-Budget und stabiler Langzeitlast.

## Aufbau
- Zwei isolierte VMs, phasenverschobene Working Sets; kein produktiver Proxmox-Host als direktes Versuchsziel.
- Guest Reclaim und Guest Free-Page-Zustand erfassen.
- Varianten: kein Ballooning (negative control), virtio-balloon, Free Page Reporting und ggf. virtio-mem, wenn unterstützt.
- Host-PSS/RSS/private memory pro QEMU, Host-PSI/Swap, ZFS ARC und SSD-IO messen.
- Kontrolltest: Zweite VM erhält wiedergewonnene Kapazität und erreicht ihre SLOs.

## Erfolgsdefinition
„Guest X spart 3 GiB“ genügt nicht. Erforderlich ist Nachweis, dass **Host Y real zusätzliche 3 GiB (oder gemessener Netto-Betrag) ohne SLO-Verletzung nutzen konnte**, einschließlich Host-Kernel-/Cache-/Virtualisierungsoverhead.

## Failure Cases
Ballooning zu aggressiv; Double Paging Guest+Host; FPR meldet nur temporär freie Pages; Host ARC kaschiert Swap-I/O; KSM-Ersparnis fälschlich als eigener Agent-Erfolg; schnelle Hotset-Phase benötigt sofortige Wiederexpansion.

Quellen: [Free Page Reporting](https://docs.kernel.org/mm/free_page_reporting.html), [virtio-mem](https://conf.researchr.org/details/vee-2021/vee-2021-papers/4/virtio-mem-Paravirtualized-Memory-Hot-Un-Plug), [HyperAlloc](https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/).
