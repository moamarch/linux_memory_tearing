# Forschungs-Backlog

## P0 – Grundlagen
- [ ] Kernel/Host/Guest-Inventar erfassen
- [ ] Baseline-Workload definieren und gegen bestehendes Linux messen
- [ ] PSI, cgroup v2, MGLRU, DAMON, zswap-Versionen prüfen
- [ ] NVMe- und Host-Cache-Verfälschungen kontrollieren

## P1 – Vergleich
- [ ] Senpai/PSI-Policy verstehen und replizieren
- [ ] DAMO/DAMOS-Policies isoliert testen
- [ ] Workloads: uniforme, Zipf-verteilte und wechselnde Hotspots
- [ ] Gästeseitige Durchsatz-, p99-, Swap- und CPU-Kosten messen

## P2 – Eigene Steuerung
- [ ] SLA-gesteuerte Regelung mit Cooldowns und Rollback
- [ ] Prefetch- und Page-Cache-Optimierungen getrennt untersuchen
- [ ] Benchmarks reproduzierbar automatisieren

## P3 – Host/Virtualisierung
- [ ] Proxmox Ballooning und Host-RAM-Rückgewinnung evaluieren
- [ ] Mehr-VM-Fairness und Konkurrenzlast
- [ ] Kostenmodell: €/GB, Energie, SSD-Verschleiß
- [ ] CXL als optionale spätere Speicherstufe