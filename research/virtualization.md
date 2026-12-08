# Guest-/Host-Virtualisierung und echte RAM-Einsparung

## Ebenen unterscheiden

1. **Guest-Anwendungs-RSS / Working Set:** resident vom Guest aus gesehen.
2. **Guest `memory.current` / Swap:** Accounting, mit Page Cache und Kompression.
3. **Host-QEMU RSS/PSS / private anonymous:** Host-sichtbarer Footprint, beeinflusst durch KSM und Backing.
4. **Tatsächlich frei verfügbare Host-RAM-Kapazität:** für weitere Workloads nutzbar, nicht lediglich verschobene ZFS-ARC-/Swap-Belegung.

## Vorhandene Mechanismen

- **virtio-balloon:** Hypervisor kann Guest-Pages zurückfordern; Guest wählt indirekt geeignete Pages. [QEMU Stats](https://www.qemu.org/docs/master/interop/virtio-balloon-stats.html)
- **Free Page Reporting:** Guest berichtet freie Pages an Host; kann deren physisches Backing decommitten. [Kernel](https://docs.kernel.org/mm/free_page_reporting.html)
- **virtio-mem:** feingranulares virtuelles Memory Hot/Unplug. Verfügbarkeit im konkreten Proxmox-Stack **vor Test prüfen**. [VEE 2021](https://conf.researchr.org/details/vee-2021/vee-2021-papers/4/virtio-mem-Paravirtualized-Memory-Hot-Un-Plug)
- **HyperAlloc:** Page-Allocator-Sharing mit Hypervisor als Forschungssystem, **nicht** Stock-Proxmox. [EuroSys 2025](https://www.sra.uni-hannover.de/Publications/2025/hyperalloc-eurosys25/)
- **KSM:** Speicher-Deduplikation als separater Faktor; keine Doppelerfassung von Einsparungen.

## Reihenfolge

Guest Reclaim → tatsächlich freie Guest-Pages → Balloon-/Memory-Unplug → Host decommittet Pages → zweite VM kann sie verwenden. Parallel: p99 beider VMs beobachten, Doppel-Paging vermeiden und Notfall-Puffer freihalten.

## Evaluierung
[Host-Return-Testplan](../experiments/host-return.md) – Guest-only-Tests vor Mehr-VM-Konsolidierung. Ein einzelner QEMU-RSS-Rückgang ohne belastbaren Nachweis zusätzlicher Host-Kapazität genügt nicht.
