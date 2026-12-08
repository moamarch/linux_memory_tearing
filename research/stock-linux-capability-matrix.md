# Stock Linux: Feature-/Capability-Matrix

**Stand:** Deep Research 08.12.2026; Architektur-/Recherchebewertung. **Keine Features auf der Zielmaschine gemessen.** Kernel-Version allein beweist weder Config- noch Berechtigungsfreigabe. Quellen unter der Matrix.

| Funktion | Ubuntu 24.04 GA (6.8) | Ubuntu 24.04.5 HWE / Ubuntu 26.04 (7.0) | Kernelpatch? | Bedeutung |
| --- | --- | --- | --- | --- |
| cgroups v2 memory Controller | grundsätzlich vorhanden | grundsätzlich vorhanden | nein | pro Service Memory Budget, `high/low/min/reclaim` |
| PSI `/proc/pressure/memory` / cgroup | vorhanden | vorhanden | nein | Stall-Feedback |
| `madvise(MADV_COLD/PAGEOUT)` | vorhanden | vorhanden | nein | regionale negative Reclaim-Priorisierung |
| `process_madvise` + `pidfd_open` | vorhanden | vorhanden | nein | Fremdprozess-Advice; PID-, Capability- und ptrace-Checks |
| eBPF uprobes/uretprobes | bei Config und Berechtigung | bei Config und Berechtigung | nein | externe Prozessinstrumentierung |
| USDT Attach | bei Config, verfügbarer Probe und libbpf | entsprechend | nein | freiwillige appseitige Probe-Integration |
| BTF/CO-RE/libbpf | meist verfügbar; runtime prüfen | meist verfügbar; runtime prüfen | nein | BPF Portabilität |
| DAMON/DAMOS sysfs | config- und featureabhängig | config- und featureabhängig | nein, sofern im Kernel aktiviert | Monitoring und Operation Schemes |
| MGLRU | config-/runtimeabhängig | config-/runtimeabhängig | nein | transparente Reclaim-Baseline |
| zswap | config-/runtimeabhängig | config-/runtimeabhängig | nein | Kompression vor Swap-Device |
| `posix_fadvise` | vorhanden | vorhanden | nein | File-Cache-Tipps |
| `userfaultfd` | mit Privilegien/Restriktionen | mit Privilegien/Restriktionen | nein | eigener Pager, invasiv |
| Persistente feingranulare positive/negative **per-region Priority** | keine generische Stock-ABI in untersuchten Quellen | ebenso | **neue ABI erforderlich**, sofern nicht anders lösbar | langfristige Forschungsgrenze |
| PageFlex-artige vollständige eBPF Paging Hooks | nicht Stock | nicht als Stock annehmen | **ja / Forschungsimplementierung** | tiefer Policy-Eingriff |
| 2026 BPF-MM `struct_ops`/proactive-reclaim RFC | nicht voraussetzen | Merge-Status auf Ziel-Release prüfen | möglicherweise | erst nach upstream-Verifikation |

## Wichtige Rechte / Grenzen

- Fremdprozess-`process_madvise()`: `CAP_SYS_NICE` laut aktueller Manpage, dazu ptrace-Berechtigungsprüfung; API unterstützt nur definierte Advice-Klassen und kann nur gemappte, geeignete Bereiche adressieren.
- eBPF: nach Kernel/Attach-Type `CAP_BPF`, `CAP_PERFMON`, ggf. `CAP_SYS_ADMIN`, plus Ubuntu Secure Boot/Lockdown/AppArmor; keine pauschale Unprivileged-Zusage.
- Ubuntu Flavor, Kernel-Konfiguration, HWE-GA-Wechsel und Backports sind *wesentlicher* als eine kurze Versionsliste.

## Read-only Capability-Probe (auf Ubuntu)

```bash
uname -a
cat /etc/os-release
stat -fc %T /sys/fs/cgroup
grep -E 'CONFIG_(BPF|DEBUG_INFO_BTF|UPROBE_EVENTS|DAMON|DAMON_SYSFS|LRU_GEN|ZSWAP)=' /boot/config-$(uname -r) 2>/dev/null || true
test -r /sys/kernel/btf/vmlinux && echo "BTF present"
test -e /sys/kernel/mm/lru_gen/enabled && cat /sys/kernel/mm/lru_gen/enabled
test -d /sys/kernel/mm/damon/admin && echo "DAMON sysfs present"
test -r /sys/module/zswap/parameters/enabled && cat /sys/module/zswap/parameters/enabled
cat /proc/pressure/memory
cat /sys/fs/cgroup/cgroup.controllers
sysctl kernel.unprivileged_bpf_disabled
cat /sys/kernel/security/lockdown 2>/dev/null || true
```

Diese Kommandos konfigurieren oder reclaimen **nichts**. Für BPF-Feature-Tests optional `sudo bpftool feature probe`; dafür sind bereits Privilegien nötig.

## Quellen

- Canonical [Kernel Lifecycle](https://ubuntu.com/kernel/lifecycle) und [HWE](https://ubuntu.com/kernel/docs/reference/hwe-kernels/)
- [Linux cgroup v2](https://docs.kernel.org/admin-guide/cgroup-v2.html), [DAMON sysfs](https://docs.kernel.org/admin-guide/mm/damon/usage.html), [MGLRU](https://docs.kernel.org/admin-guide/mm/multigen_lru.html), [zswap](https://docs.kernel.org/admin-guide/mm/zswap.html)
- [madvise(2)](https://man7.org/linux/man-pages/man2/madvise.2.html), [process_madvise(2)](https://man7.org/linux/man-pages/man2/process_madvise.2.html), [pidfd](https://man7.org/linux/man-pages/man2/pidfd_open.2.html)
- [eBPF tracing/uprobes](https://docs.kernel.org/trace/uprobetracer.html), [libbpf](https://libbpf.readthedocs.io/en/latest/api.html)
- [Ubuntu Security / Lockdown](https://documentation.ubuntu.com/security/security-features/kernel-protections/)
- [2026 BPF-MM struct_ops RFC](https://prodcs.lwn.net/Articles/1074479/) (RFC, **kein Nachweis von Upstream-Merge**)

## Kritische Versionseinschränkung

Die Canonical-Versionsangaben sind ein **Stand Dezember 2026**; die Tabelle ist keine Garantie für das vorliegende System und muss durch die obigen Feature-Probes ergänzt werden. Der RFC-Status wird **nicht** als endgültiger Mainline-Status ausgegeben.
