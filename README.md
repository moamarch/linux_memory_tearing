# Linux Memory Efficiency & Software Tiering Research

**Ziel:** Mehr nutzbare Serverleistung pro Euro aus vorhandener x86-Hardware erzielen – ohne CXL, Spezial-Controller oder Kernel-Fork.

## Forschungsfrage
Wie viel physischer DRAM lässt sich bei einem definierten Anwendungs-SLA durch adaptive Kombination vorhandener Linux-Mechanismen einsparen? Gemessen werden Durchsatz, p95/p99, PSI-Stalls, CPU-Overhead und SSD-Write-Amplification.

## Bestehende Bausteine
- **PSI / cgroups v2**: Speicherdruck und container-/prozessbezogene Budgets
- **MGLRU**: generationenbasierte Seitenauswahl
- **DAMON / DAMOS**: Zugriffsbeobachtung und gezieltes Reclaim
- **zswap / zram**: komprimierter RAM vor bzw. statt SSD-Swap
- **NVMe Swap**: persistentes Backing für kalte anonyme Seiten
- **Proxmox / KVM Ballooning**: später Rückgabe physischer RAM-Kapazität an den Host

## Vorgehen
1. Unveränderten Linux-Standard messen (Baseline).
2. Einzelne vorhandene Mechanismen isoliert evaluieren.
3. Adaptiven Userspace-Policy-Agenten implementieren und auf Stabilität testen.
4. Unterschiedliche Zugriffsmuster, Working Sets und wechselnde Hotspots benchmarken.
5. Erst danach Host-seitiges VM-Memory-Budgeting erforschen.

## Dokumente
- [Forschungsarbeiten](research/papers.md)
- [Open-Source-Projekte](research/projects.md)
- [Linux-Mechanismen](research/kernel-primitives.md)
- [Policy-Architektur](architecture/policy-controller.md)
- [Proxmox-Testplan](experiments/proxmox-vm-plan.md)
- [Messgrößen](experiments/metrics.md)
- [Backlog](BACKLOG.md)

## Wichtige Abgrenzung
Innerhalb einer VM ausgelagerte Speicherseiten bedeuten **nicht automatisch**, dass Host-RAM für andere VMs verfügbar wird. Guest-seitiges Reclaim und Host-seitige Speicherzuteilung sind getrennt zu messen.

## Sicherheit
Öffentliches Forschungsrepo: keine Zugangsdaten, IP-Konfigurationen, persönlichen Daten oder internen Benchmarks einchecken. Speicherdruck-Experimente ausschließlich in isolierten VMs.

Stand: 2026-12-08. Quellen und Resultate sind von eigenen Hypothesen zu trennen.