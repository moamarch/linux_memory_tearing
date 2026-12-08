# Aktuatorenvergleich und Abhängigkeitsgrenzen

| Aktuator | Was steuerbar ist | Eingriff | Phase | Grenze |
| --- | --- | --- | --- | --- |
| `memory.high` | Speicherdruck/Budget einer cgroup | Privilegierter Write im Guest | P0 | Nicht gleich physischer Host-RAM |
| `memory.reclaim` | Reclaim-Menge pro cgroup | Write im Guest | P0 | Selektiert Pages primär Kernel-seitig |
| DAMOS `PAGEOUT` | Cold-region-aware Reclaim | DAMON sysfs + Kernel-Funktionen | P0 | Supported Targets/Actions und Kernel-Version prüfen |
| DAMOS quota goals | dynamische Reclaim-Quota | DAMON sysfs | P0/P1 | Neue Goals nicht auf jedem Kernel verfügbar |
| DAMOS `WILLNEED` | Präventive Page-Hints | DAMON | P1 | Nicht allgemeines anonymes Prefetch-Orakel |
| `process_madvise` | Advice auf anderen Prozess | pidfd/ptrace und passende Rechte | P2 | VMA-Lebenszyklus, THP, Mapping-Invalidierung |
| eBPF | zusätzliche Telemetrie/Policy | Kernel-BPF-Unterstützung | P2/P3 | Kein fertiger Upstream-Per-Page-Policy-Stack |
| virtio-balloon / FPR | Guest-Free-Memory zu Host | Guest-Driver/QEMU | P2 | Freie Pages ≠ ungefragt „assigned RAM“ |
| virtio-mem | memory hot-(un)plug | Guest/QEMU/Proxmox | P2 | Proxmox-Exposition und Migration prüfen |
| zswap | Swap-Kompressionscache | Kernel-Parameter | P0 | belegt RAM und CPU; nicht dynamisch willkürlich toggeln |

## Auswahlheuristik
1. Erst cgroup-Reclaim, dann DAMOS-Selektivität.
2. `process_madvise` nur bei verifiziertem Nutzen des adressgenauen Eingriffs.
3. eBPF im ersten PoC maximal als Messkanal.
4. Kein `userfaultfd` zur synchronsicheren Fault-Abwicklung im ersten Prototyp.
5. Niemals mehrere konkurrierende Regler unkontrolliert auf dieselbe cgroup.

## API-Verifikation
Eine Dokumentationsseite der Kernel-Version 6.19 beschreibt keine Garantie, dass der konkrete Guest-Kernel DAMOS quota goal userspace feedback bereits unterstützt. Vor Experimenten `/sys/kernel/mm/damon/admin`, Kernelkonfiguration und DAMO-Version **read-only** inventarisieren.

Quellen: [DAMON Design](https://kernel.org/doc/html/v6.19/mm/damon/design.html), [DAMON_RECLAIM](https://www.kernel.org/doc/html/latest/admin-guide/mm/damon/reclaim.html), [cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html), [PageFlex](https://www.usenix.org/conference/atc25/presentation/yelam).
