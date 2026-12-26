Diese Seite ordnet Spezifikationen ein, die mit dem Gesundheitspass verwandt sind. Sie nennt je Spezifikation die Vorarbeit, die Abgrenzung zu diesem Leitfaden und einen möglichen Anknüpfungspunkt. Der Anknüpfungspunkt ist grün hervorgehoben.

Die Einordnung ist ein Autorenentwurf und nicht fachlich geprüft. Versionen und Inhalte wurden am 25. Dezember 2026 an den veröffentlichten Paketen und Quellen gelesen und am 26. Dezember 2026 erneut geprüft. Der Leitfaden enthält noch keine fachlichen Profile. Alle Bezüge sind deshalb Vorschläge.

### Stufen der Einbindung {#levels}

| Stufe | Bedeutung | Bindung |
| --- | --- | --- |
| Einordnen | Text auf dieser Seite | keine technische Bindung |
| Zuordnen | Verweis eines Elements auf die verwandte Stelle der anderen Spezifikation | keine Abhängigkeit |
| Ableiten | Profil dieses Leitfadens auf Basis eines fremden Profils | das Paket wird Abhängigkeit |

### Übersicht {#overview}

| Spezifikation | Version | Teil des Leitfadens | Vorschlag |
| --- | --- | --- | --- |
| [International Patient Summary](#ips) | 2.0.1 | krankheitsneutraler Kern | ableiten |
| [European Patient Summary](#eps) | 1.0.0-ballot | krankheitsneutraler Kern | nach dem ersten Release prüfen |
| [ePA MHD](#epa-mhd) | 1.2.0 | Schnittstellen | zuordnen |
| [PanCareSurPass](#pancaresurpass) | 0.1.0 | Teil für Lungenkrebs | einordnen, Muster |
| [SMART Health Cards and Links](#smart-health-links) | 1.0.0 | Schnittstellen | einordnen, später prüfen |
| [xShare Yellow Button](#xshare) | 0.3.0 | Schnittstellen | einordnen, Muster |

Spezifikationen zum Behandlungspfad ordnet der [Leitfaden für den Patientenpfad Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig) ein. Der Gesundheitspass verweist auf dessen Profile und kopiert sie nicht.

### Einordnung je Spezifikation {#details}

#### International Patient Summary (IPS) {#ips}

**Vorarbeit:** Der [IPS 2.0.1](https://packages2.fhir.org/packages/hl7.fhir.uv.ips) von HL7 International beschreibt eine Patientenkurzakte als FHIR-Dokument aus `Composition` und `Bundle`. Problemliste, Allergien und Medikation sind Pflichtabschnitte.

**Abgrenzung:** Der IPS ist eine Momentaufnahme. Der Gesundheitspass wird fortlaufend geführt und zeigt den ärztlichen Nachsorgeplan an.

> **Anknüpfungspunkt:** Die optionalen Abschnitte Behandlungsplan, Prozeduren, Befunde, Sozialanamnese und Patientenverfügung passen zum Gesundheitspass. Weitere Abschnitte sind erlaubt, zum Beispiel eine Behandlungszusammenfassung.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Das exportierte Dokument kann von den Profilen des IPS ableiten. Der Gesundheitspass muss dann auch Allergien und Medikation führen oder angeben, warum der Abschnitt leer ist. Darüber ist noch nicht entschieden.

#### European Patient Summary {#eps}

**Vorarbeit:** Die [European Patient Summary 1.0.0-ballot](https://hl7.eu/fhir/eps/1.0.0-ballot/) von HL7 Europe verbindet den IPS mit den europäischen Basisprofilen.

**Abgrenzung:** Sie beschreibt wie der IPS eine Kurzakte und keinen fortlaufend geführten Pass.

> **Anknüpfungspunkt:** ein europäisches Profil für das exportierte Dokument, wenn der Kern auf dem IPS aufbaut.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Bisher liegt nur eine Ballot-Fassung vor. Nach dem ersten Release ist der Bezug neu zu prüfen.

#### ePA MHD {#epa-mhd}

**Vorarbeit:** Der Leitfaden [ePA MHD 1.2.0](https://packages2.fhir.org/packages/de.gematik.epa.mhd) der gematik beschreibt, wie Dokumente in der elektronischen Patientenakte über FHIR gesucht, gelesen und eingestellt werden.

**Abgrenzung:** Er regelt Transport und Metadaten. Den Inhalt des Gesundheitspasses beschreibt dieser Leitfaden.

> **Anknüpfungspunkt:** Die Operation `$generate-metadata` stellt ein einzelnes FHIR-Dokument ein und erzeugt die Metadaten. Das passt zu einem Gesundheitspass, der als FHIR-Dokument exportiert wird.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Sinnvoll ist eine Zuordnung der Metadaten des Dokuments. Offen ist, ab wann die Aktensysteme das Einstellen anbieten und ob sie den Gesundheitspass als Dokument annehmen.

#### PanCareSurPass {#pancaresurpass}

**Vorarbeit:** [PanCareSurPass 0.1.0](https://hl7.eu/fhir/ig/pcsp/) beschreibt einen Nachsorgepass mit Behandlungszusammenfassung und Nachsorgeplan. Er ist diesem Leitfaden inhaltlich am nächsten.

**Abgrenzung:** Er gilt für Überlebende von Krebs im Kindesalter. Die veröffentlichte Fassung ist ein Entwurf vom Januar 2023.

> **Anknüpfungspunkt:** die Trennung in Behandlungszusammenfassung und Nachsorgeplan. Eine Empfehlung im Plan kann Risikofaktoren und mögliche Folgeerkrankungen nennen.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Keine technische Einbindung, nur Muster. Dieser Leitfaden übernimmt keine Texte und Profile.

#### SMART Health Cards and Links {#smart-health-links}

**Vorarbeit:** [SMART Health Cards and Links 1.0.0](https://packages2.fhir.org/packages/hl7.fhir.uv.smart-health-cards-and-links) von HL7 International beschreibt, wie Personen Gesundheitsdaten per QR-Code oder Link teilen, auf Wunsch mit Ablaufzeit und Passcode.

**Abgrenzung:** Die Spezifikation regelt die Weitergabe und nicht den Inhalt.

> **Anknüpfungspunkt:** der exportierte Gesundheitspass als Inhalt eines solchen Links, zum Beispiel für eine Praxis ohne Zugriff auf die elektronische Patientenakte.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Nur sinnvoll, wenn das Patientenportal diese Weitergabe anbieten soll. Darüber ist noch nicht entschieden.

#### xShare Yellow Button {#xshare}

**Vorarbeit:** Der [xShare Yellow Button 0.3.0](https://hl7.eu/fhir/ig/xshare-yb/) beschreibt, wie Personen ihre Gesundheitsdaten herunterladen oder über einen Link teilen. Er baut auf IPS und SMART Health Links auf.

**Abgrenzung:** Er enthält keine Profile für Inhalte. Er beschreibt Rollen und Anforderungen an Systeme.

> **Anknüpfungspunkt:** die Rollen Anbieter und Empfänger als Vorlage für die Beschreibung des Patientenportals.
{: .ig-highlight .ig-highlight-green}

**Einbindung:** Keine technische Einbindung, nur Muster.
