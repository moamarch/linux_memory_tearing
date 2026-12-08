# Deep-Research-Auftrag: Stock-Ubuntu, eBPF und optionales Memory-Tiering-Add-on

**Stand:** 2026-12-08. **Status:** priorisierte Forschungsfragen und Zielkriterien, **keine** bereits erfolgte Detailstudie oder Implementierung.

## Vorrangiges Entwicklungsziel

**Auf unverändertem, produktionsüblichem Ubuntu mit regulärem Distribution-Kernel** eine reale Anwendung wahlweise mit und ohne das neue Application-Aware-Memory-Tiering betreiben und reproduzierbar denselben Workload vergleichen.

Präferenzreihenfolge:
1. **Nur Add-on/Agent installieren**, keine Anwendung und keinen Kernel modifizieren.
2. Falls nötig: freiwilliges Plugin über vorhandene Extension Points der Anwendung/Runtime.
3. Falls nötig: minimaler, portabler Recommendation-SDK-/Allocator-Wrapper.
4. Optional: einmalig per LLM vorgeschlagene, von Entwicklern geprüfte Code-Instrumentierung.
5. Forschungs-Kernel-Patch und aufwendige Anwendungs-Forks ausdrücklich **nicht** für den ersten Proof of Concept.

Die Anforderung **„normales Ubuntu“** bedeutet: keine Custom-Kernelkompilierung, keine produktiven Systemreclaim-Experimente, keine globalen Kernel-Tuning-Eingriffe und keine Spezialhardware. eBPF darf als installierbares Add-on mit den **tatsächlich verfügbaren** Tracing-/Hook-Typen und mit klar dokumentierten Rechten genutzt werden. Ein BPF-Programm allein muss nicht alle Speicherentscheidungen ausführen; ein kleiner Userspace-Controller darf dafür reguläre Linux-APIs bedienen.

## Forschungsfragen zu bestehenden Linux-Andockstellen

| Kanal | Zu recherchieren | Was explizit nicht angenommen werden darf |
| --- | --- | --- |
| eBPF Tracepoints, uprobes/uretprobes, BPF CO-RE | Stock-Ubuntu-Kernel-Kompatibilität, BTF, libbpf, bpftrace/BCC, uprobes auf malloc/mmap/custom allocators, Mapping nach PID/cgroup, Container/Namespaces | eBPF erkennt keine Daten-Semantik allein, nicht jede Kernel-MM-Entscheidung ist per BPF überschreibbar |
| eBPF Maps, Ringbuf, user-space IPC | Wie Application-Hints und Eventing effizient per Shared Memory/Unix Socket/BPF Map verbunden werden | keine vorausgesetzte universelle semantische Hint-ABI |
| DAMON/DAMOS sysfs, DAMON_RECLAIM | Per-Process-/Address-Region Monitoring, PAGEOUT, Quota und Ziele, Privilegien; welche Ubuntu-Kernel bieten was? | DAMON-Features und Quota-Goals nicht in jedem Kernel |
| cgroup v2 | memory.high, memory.reclaim, memory.pressure, memory.stat, memory.events, systemd slices/scopes; pro Anwendung isolierte Steuerung | memcg-Reclaim sagt nichts über die Bedeutung einzelner Heapobjekte |
| madvise/process_madvise/pidfd | MADV_COLD, MADV_PAGEOUT, MADV_WILLNEED, Permissions, Adressbereich-Lifetime, PTRACE + CAP_SYS_NICE, Page-Granularität | keine absolute Residency-Garantie und kein beliebiges Auslesen fremder Prozesse |
| memkind/libnuma/jemalloc/tcmalloc/GLib/GCC allocator hooks | Per-Arena-Hints, interposable allocation, Runtime-Extension Points | universelle Semantik aller Anwendungen |
| LD_PRELOAD, audit, USDT, uprobe-based overlays | Nichtinvasive Wrapper/Attach-Pfade für echte OSS-Apps, Sicherheits-/Stabilitätsgrenzen | bei statischen Binaries/Custom Allocators nicht automatisch nutzbar |
| BPF-MM-Policy-Patches | Upstream-Status Ende 2026 von BPF struct_ops/cgroup reclaim, ggf. Linux-Versionen | RFC-Features dürfen **nicht** als stock upstream vorausgesetzt werden |

## Phase A – rein lesend auf normalem Ubuntu

- Kernel-/Feature-Erkennung: `uname`, `/sys/kernel/btf/vmlinux`, `bpftool feature probe`, `/sys/kernel/mm/damon/admin`, cgroup v2 und BPF tracing/uprobes; Privilegien dokumentieren.
- Prozess-/cgroup-Beobachtung mit bpftrace oder libbpf CO-RE, ohne Memory-Reclaim.
- Eine reale Anwendung mit bekannten reproducible Workloads auswählen; Monitoring-Attach/Detach und Betrieb ohne Agent erproben.
- CPU-/RAM-Overhead der Observability-Schicht und Upgrades zwischen Ubuntu-LTS-Kerneln messen.

## Phase B – sichere isolierte Funktionsversuche

**Keine Tests mit aggressivem Reclaim auf einem produktiven Host oder auf produktiven Dienstprozessen.** Eine Test-VM oder strikt isolierter Testprozess mit dedicated cgroup, hartem Ressourcenbudget, Monitoring und Rollback ist erforderlich.

- Zwei identische Instanzen derselben OSS-App, gleiche Revision, gleiche Daten und gleiche Workload-Seeds, getrennte cgroups und möglichst isolierte CPU-/I/O-Ressourcen.
- Variante A: unveränderte App/normaler Linux-Stack.
- Variante B: identische App + optionales Observability-/Recommendation-Add-on + Userspace Controller mit vorhandenen Kernel-Aktuatoren.
- Variante C: falls möglich per Plugin/Allocator-Wrapper hinzugefügte **echte semantische App-Hints** ohne Kernpatch.
- Variante D: erst danach minimale LLM-generierte SDK-Instrumentierung (reviewed); statische Analyse allein kann semantische Laufzeitinformationen nicht herbeizaubern.
- Prüfen, wie viel zusätzlicher Wert **ohne** Codeänderung wirklich möglich ist und wann native Hints notwendig werden.

## Abnahmekriterien für einen realistischen PoC

- Installation auf Stock Ubuntu ohne neuen Kernel und ohne spezielle Hardware.
- Agent problemlos an-/abschaltbar; App läuft ohne Agent unverändert.
- Klare Dokumentation benötigter Privilegien (CAP_BPF, CAP_PERFMON, CAP_SYS_NICE etc. je API/Kernel), keine pauschale Behauptung „läuft unprivilegiert“.
- Kein synchroner LLM-/Netzwerk-Aufruf im Allocation-/Request-Hotpath.
- p99-/Durchsatz-SLO, RAM-Metriken, PSI, Refaults, Swap-I/O, CPU-Overhead und SSD-Write-Volume unter gleichen Workloads.
- Abbruch bei Stall-/SLO-/IO-Anomalien, Rückkehr zur Stock-Konfiguration ohne Neustart der Anwendung, soweit technisch möglich.
- Klare Trennung: reine eBPF-Profiling-Information vs. echte semantische Empfehlungen; echtes Guest- oder Host-RAM-Saving nachweisen, nicht nur niedrigere RSS in einer Ansicht.

## Zu prüfende belastbare Primärquellen

- Linux [libbpf CO-RE](https://www.kernel.org/doc/html/v6.15/bpf/libbpf/libbpf_overview.html)
- Linux [DAMON sysfs und PAGEOUT](https://www.kernel.org/doc/html/v6.6/admin-guide/mm/damon/usage.html)
- [process_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html)
- Linux [cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html)
- [BPF struct_ops dynamic memory protection / reclaim RFC v7 (2026)](https://mail-archive.com/linux-kernel%40vger.kernel.org/msg2632773.html) — **RFC, Upstream-Status gesondert überprüfen**
- Ubuntu [bpftrace Manual](https://manpages.ubuntu.com/manpages/noble/man8/bpftrace.8.html)

## Gewünschtes Deep-Research-Ergebnis

Eine **Version-für-Version Machbarkeitsmatrix für Ubuntu LTS (inklusive verfügbarer HWE-Kernel)** mit: Hook/API, Kernel-Minimum, Capability, Paket/Library, App-Patch nötig?, Kernel-Patch nötig?, Semantik sichtbar?, Datenbereich kontrollierbar?, Overhead, Einschränkungen, Priorität. Dazu 3–5 echte unveränderte OSS-Anwendungen für einen PoC (z. B. Cache, Datenbank, Web-Service, Memory-intensive Processing) mit konkret funktionierenden Andockpunkten und reproduzierbaren Workloads; keine bloß theoretische Liste. Bevorzugte Architektur nach empirischer Prüfung und ein sofort ausführbarer, reversibler Stock-Ubuntu-Testplan.

**Bezug:** [Application Recommendation API](../architecture/application-recommendation-interface.md), [Application-Aware Vision](application-aware-direction.md), [Hint-Evaluation](../experiments/application-hints-evaluation.md).
