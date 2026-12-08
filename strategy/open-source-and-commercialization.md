# Offenheit, Urheberrechte und mögliche Kommerzialisierung

**Stand:** 08.12.2026 · **Status:** Strategische Überlegungen, **keine beschlossene Lizenz**, keine Rechts-/Steuerberatung.

## Drei gleichberechtigte Ziele

1. **Eigennutzung:** effizienterer DRAM-Einsatz auf dem privaten Proxmox-/Linux-Server.
2. **Gemeinwohl und Standardisierung:** offener, überprüfbarer, reproduzierbarer technischer Fortschritt; breites Nachnutzen durch OSS- und kommerzielle Anwendungen.
3. **Optionale persönliche Einnahmen:** Sponsoring, gelegentliche kommerzielle Zweitlizenz, beauftragte Weiterentwicklung oder Integrationsprofile, **ohne** unmittelbar eine Firma oder dauerhaften Fulltime-Supportbetrieb aufbauen zu müssen.

**Leitbild:** Open Standard + offene Referenzimplementierung + optionale, mit Offenheit verträgliche Monetarisierung.

## Was langfristig den größten Wert haben könnte

Nicht primär der konkrete Memory-Tiering-Controller, sondern die **offene Recommendation-Semantik** und das **community-fähige externe Katalogformat**:

- semantische Objekt-/Regionsklassen statt ausschließlich Page-Hotness;
- standardisierte Soft-Hints mit Gültigkeit, Confidence und Provenance;
- externe Integrationen für unveränderte Programme statt nur Upstream-SDK-Pflicht;
- quelloffene Engine als Referenz, nicht zwingend alleinige Umsetzung.

Langfristiger Standardwert / gesamtwirtschaftlicher Nutzen ist **nicht** gleich Einnahme des Urhebers. Standardisierung und freie Nachnutzung können direkte Lizenzgebühren gerade **verringern**, aber Bekanntheit, Förderfähigkeit und industrienahe Kooperation steigern.

## Lizenzarchitektur als Diskussionsmodell

| Bestandteil | Erwogene Lizenz | Grund | Offene Frage |
|---|---|---|---|
| Offene Recommendation-API, ABI, SDK | **Apache-2.0** als Kandidat | niedrige Integrationshürde, klare Bedingungen und Patentlizenz der Beitragenden | Standard-/Spezifikationstext gesondert lizenzieren? |
| Linux-Engine / Controller / Adapter | **GPL-3.0** als Kandidat | freier, überprüfbarer Kern; Option auf Dual Licensing bei ausreichenden Rechten | GPLv2-Kompatibilität/Kernel-Anbindung, Contributor-Regeln, konkrete Use Cases |
| Community-Kataloge, Binding-Profile | **Apache-2.0** oder andere freizügige Lizenz als Kandidat | einfache Verteilung und Anpassung ohne Upstream | enthalten manche Profile abgeleitete urheberrechtlich geschützte Inhalte? |
| Dokumentation / Spezifikation | z. B. CC BY 4.0 oder konsistente OSS-Dokumentationslizenz | reuse, Attribution | Lizenzentscheidung erst nach IP-Prüfung |

**Keiner dieser Vorschläge ist eine erteilte Lizenz.** Vor Software-Release Abhängigkeiten, Lizenzkompatibilität und Kernel-Schnittstellen prüfen. Besondere Beachtung: Kernel-nahe Komponenten und GPL-only-Symbole können andere Rahmenbedingungen als reine Userspace-Werkzeuge haben.

**Dual Licensing:** Nur möglich, soweit für sämtlichen betroffenen Code ausreichende Rechte bestehen. Frühe Community-Contributions ohne klare Lizenzierungs-/Beitragsregeln können eine spätere kommerzielle Zweitlizenz erschweren. Contributor License Agreement (CLA) oder eine andere ausdrückliche Rechte-/Policy-Lösung bewusst gestalten. Nicht alle Contributor-Rechte stillschweigend vereinnahmen.

**Open Source erlaubt kommerzielle Nutzung.** GPL-Software kann beispielsweise auch in Unternehmen kostenlos intern genutzt werden; die Pflicht zum Kauf einer Zweitlizenz folgt **nicht** allein aus professioneller Nutzung. Eine kommerzielle Alternative kann für bestimmte proprietäre Weitergabeszenarien relevant werden. Patente, Schutzrechte und Standards sind gesonderte Themen; kein Anspruch auf Lizenzzahlungen allein aus Linux-Upstream-Verbreitung.

## Denkbare Einnahmequellen — nach geringer persönlicher Bindung priorisiert

1. **Freiwilliges Sponsoring / GitHub Sponsors / Firmenpatenschaften:** geringer Vertrags- und Betriebsaufwand; keinerlei garantierte Einnahmen.
2. **Gelegentliche Entwicklungsförderung / projektbezogene Finanzierung:** Finanzierung klarer Roadmap-Features, ohne Endkunden-SLA.
3. **Kommerzielle Zweitlizenz für Engine-Komponenten:** nur dort, wo ein Kunde ein anderes Lizenzrecht tatsächlich benötigt; Contributor- und Rechtekette entscheidend.
4. **Geprüfte, gepflegte Enterprise-Bindings/Kataloge oder einmalige Integrationsleistungen:** möglich, aber höhere Pflegekosten und Haftung.
5. **Support-Abonnements und 24/7-SLAs:** derzeit **nicht bevorzugt**, weil dauerhafte Verpflichtungen nicht zum Nebenprojektziel passen.

### Szenarien aus der Diskussion — keine Prognosen

Die im Gespräch genannten Werte wie **10.000–30.000 EUR/Jahr** bei überschaubarem Aufwand waren **illustrative persönliche Zielgrößen**, keine empirische Umsatzprognose. Breitere Szenariowerte (0 EUR trotz enormer Verbreitung, einige Tausend EUR Sponsoring, fünfstellige Projektförderung, theoretisch höhere Industriefinanzierung) sind ebenso **hypothetische Rechenbeispiele**. Projektbudget, persönliche Bruttoeinnahmen und persönliches Nettoeinkommen ausdrücklich unterscheiden; laufende Spenden und Lizenzabschlüsse nicht unterstellen.

Es gibt **keine belastbare Schätzung** des kommerziellen Potenzials, bevor ein reproduzierbarer PoC mit gegenüber starken Linux-Baselines signifikantem Nutzen existiert.

## IP-, Arbeitgeber-, Steuer- und Governance-Risiken

- **Trennung zur Anstellung:** privates Projekt klar von Arbeitgeberaufgaben, Ressourcen, Arbeitszeit, Quellcode, Kunden- und Betriebsgeheimnissen trennen. Arbeitsvertrag, Tätigkeitsbereich und österreichische Sonderregeln für im Dienst geschaffene Software individuell prüfen; gegebenenfalls schriftlich klären.
- **Urheber- und Mitwirkendenrechte:** ursprüngliche Konzepte, Commit-Historie, Autorschaft und Quellen dokumentieren; Beiträge und Rechteketten früh regeln.
- **Patent-/Offenlegungsstrategie:** öffentliche Offenlegung kann die Patentfähigkeit in Europa beeinträchtigen; bei tatsächlicher patentfähiger Erfindung vor *weiterer* Veröffentlichung fachlichen Rat suchen. Nicht pauschal behaupten, es gebe freie Patentnutzung oder eine exklusive Erfindung.
- **Markenrecht:** Projektname separat recherchieren; Namensnutzung ist keine Markenfreigabe.
- **Österreichische Einnahmen:** Vertrags-/Steuer-/Sozialversicherungs-/Gewerbeeinordnung hängt von Tätigkeit und Umfang ab. Keine Gesellschaftsgründung allein für Forschung oder kostenlose OSS-Veröffentlichung erforderlich; vor erster kommerzieller Vereinbarung Rechts-/Steuerberatung/WKO einholen.
- **Standardisierung:** transparente Spezifikation, offene Governance, Herstellerneutralität und Lizenzregeln, die breit implementierbar bleiben. Offener Standard und exklusive Pro-Nutzer-Royalties passen häufig schlecht zusammen.
- **Sicherheit/Haftung:** Aktive Memory-Reclaim-Produkte benötigen konservative Defaults, Rollback, Regressionstests und klare Gewährleistungsgrenzen.

## Empfohlene zeitliche Vorgehensweise

**Jetzt (Forschungsphase)**
- öffentlichen Forschungsstand und Originalberichte sauber unterscheiden;
- Namen vorerst nur als Arbeitstitel betrachten;
- **keine pauschale Lizenzentscheidung für das gesamte Repository** erzwingen;
- vorhandene Repo-Lizenzlage prüfen; öffentlich ist nicht automatisch Open Source;
- keine Firmengründung und keine Supportversprechen.

**Vor erster tatsächlicher OSS-Code-Veröffentlichung**
- Architekturgrenzen der Pakete festlegen (ABI/Katalog/Engine);
- Rechte-/Arbeitgeber- und Abhängigkeitsprüfung;
- bewusste Lizenzen und CONTRIBUTING/Contributor-Regeln;
- klare SLO-/Sicherheits-/Benchmark- und Provenance-Dokumentation.

**Nach einem überzeugenden PoC**
- stärkste externe und native Integrationspfade benchmarken;
- mit Community/Upstreams und potenziellen Industrieförderern sprechen;
- Sponsoring und punktuelle Lizenzierungen testen, ohne Paid-Features zum Standardzwang zu machen.

**Wenn Linux-Standardisierung tatsächlich realistisch wird**
- offene Spezifikations- und Governance-Struktur erwägen;
- standardrelevante Patent-/IP-Regeln und Brand Ownership dokumentieren;
- Monetarisierung eher über Sponsoring, geförderte Wartung, optionale kommerzielle Rechte und Spezialintegrationen als über Gebühren je Linux-Installation.

## Grundlage / Literatur und Grundlagen

- [Open Source Initiative: Open Source Definition](https://opensource.org/osd)
- [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0)
- [GNU GPL v3](https://www.gnu.org/licenses/gpl-3.0.html)
- [GitHub: Licensing a repository](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository)
- [GitHub Sponsors](https://docs.github.com/en/sponsors)
- [Österreichisches RIS — Urheberrechtsgesetz](https://www.ris.bka.gv.at/)
- [EUIPO](https://www.euipo.europa.eu/)
- [WKO](https://www.wko.at/)

**Kein kommerzielles Angebot wurde veröffentlicht, keine Lizenz beschlossen, kein Eigentums-/Patentanspruch durch diese Datei begründet.**
