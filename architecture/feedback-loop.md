# SLA- und PSI-geregelter Feedback Loop

## Ziel
Gesucht ist das minimale DRAM-Budget, bei dem `throughput >= target`, `p99 <= target`, keine OOMs und eine SSD-Write-Grenze eingehalten werden. Das ist eine MDK-inspirierte **Memory Performance Curve** und ausdrücklich **keine reine Refault-Optimierung**.

## Beobachter
- Anwendungs-Telemetrie: QPS/TPS, p50/p95/p99, Fehlerquote, SLO-Violations
- Guest: PSI memory some/full, io PSI, `memory.current`, `memory.swap.current`, `memory.stat`, Refaults, Major Faults
- Aktuator: DAMOS-Statistiken/Quota-Ziel, `memory.high`, gemessene reclaimed Bytes
- System: CPU-Overhead Agent/kswapd, NVMe Writes und Latenz, Host Memory Pressure

## Regler (Skizze, noch keine Implementierung)
1. Baseline bei großzügigem RAM aufnehmen, Datenqualität und Sample-Zahl prüfen.
2. Anwendungs-SLO und Sicherheitsband festlegen (z. B. p99 höchstens +5 %, Durchsatz mindestens 97 %).
3. Für festes Zeitfenster langsam Reclaim-Quota erhöhen oder RAM-Budget senken.
4. Bei PSI-Anstieg, Refault-Spike, p99-Verletzung oder SSD-Write-Grenze schnell zurückregeln.
5. Hysterese, Cooldown, Anti-Windup und Minimum-Observation-Window einsetzen.
6. Automatisch letzte bekannte stabile Konfiguration wiederherstellen, sobald SLO oder Telemetrie fehlen.

## Fehlerfälle
- Applikationsmetriken fehlen → keine aggressiveren Reclaims.
- Swap-Backend blockiert oder Host-PSI steigt → Reclaim sofort stoppen.
- Entgegenlaufender zweiter Regler aktiv → Experiment als ungültig markieren.
- Kein weiterer DRAM-Gewinn trotz mehr Reclaim → Hotness-Fragmentation / Reclaim-Grenze vermuten, nicht erzwingen.

## Mögliche Controller-Abstufungen
A. Fester `memory.high`-Wert → B. PSI-basierte Schrittregelung → C. DAMOS Quota-PSI → D. App-p99-/Throughput-Multisignal-Quota → E. adaptive Coldness/Prefetch-Policy.

## Robustheit
Fail-open: keine harte `memory.max`-Reduktion ohne separaten Versuchsplan; Eingriffe als kontrollierte Transaktion mit Rollback. Bei Abbruch DAMOS-Schemes stoppen, `memory.high` auf vorherigen Wert oder `max` setzen, weiteren Reclaim stoppen; Linux-Standard-MM bleibt aktiv.

Quellen: [TMO](https://www.cs.cmu.edu/~dskarlat/publications/tmo_asplos22.pdf), [MDK](https://www.usenix.org/conference/osdi26/presentation/patel), [cgroups v2](https://docs.kernel.org/admin-guide/cgroup-v2.html), [DAMON](https://kernel.org/doc/html/v6.19/mm/damon/design.html).
