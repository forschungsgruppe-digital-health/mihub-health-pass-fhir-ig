Dies ist der **FHIR-Implementierungsleitfaden für den Gesundheitspass** des Projekts MiHUB. Der Leitfaden ist ein Entwurf und nicht für den Einsatz in der Versorgung freigegeben.

Der Gesundheitspass führt wichtige Gesundheitsinformationen einer Person fortlaufend zusammen und lässt sich als Dokument exportieren. Geplant sind drei Teile:

- ein krankheitsneutraler Kern,
- ein Teil für Lungenkrebs. Er verweist auf Profile des [Leitfadens für den Patientenpfad Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig) und kopiert sie nicht. Den ärztlichen Nachsorgeplan zeigt der Pass nur an,
- die Schnittstellen zum Patientenportal.

Diese Fassung enthält nur das Gerüst und noch keine fachlichen Profile.

> [TODO: Zielgruppe und Geltungsbereich des Leitfadens beschreiben.]
{: .ig-highlight .ig-highlight-grey}

### KI-Erstellung und Stand der Prüfung {#ai-notice}

Dieser Leitfaden wurde mit dem KI-Agenten Claude von Anthropic erstellt. Inhalte, Beispiele, Skripte, Texte und die englische Übersetzung sind weitgehend autonom entstanden. **Das Review durch Menschen steht aus.** Bis dahin ist der Leitfaden eine Arbeitsgrundlage der Forschungsgruppe. Er darf nicht produktiv und nicht in der Versorgung eingesetzt werden.

| Prüfung | Stand |
| --- | --- |
| Automatische Prüfungen mit SUSHI, IG Publisher und eigenen Tests | bei jeder Änderung |
| Technisches Review durch Menschen | steht aus |
| Fachliches und klinisches Review | steht aus |
| Review der englischen Übersetzung | steht aus |
| Rechtliches Review des Haftungsausschlusses | steht aus |

Einzelheiten stehen in der [Erklärung zur KI-Nutzung](https://github.com/forschungsgruppe-digital-health/mihub-health-pass-fhir-ig/blob/main/AI_USAGE.md) und im [Haftungsausschluss](https://github.com/forschungsgruppe-digital-health/mihub-health-pass-fhir-ig/blob/main/DISCLAIMER.md).

### Aufbau

| Seite | Inhalt |
| --- | --- |
| [Umsetzungshinweise](guidance.html) | Regeln, die für alle Profile gelten |
| [Vorarbeiten und Abgrenzung](related-work.html) | verwandte Spezifikationen und Anknüpfungspunkte |
| [Profile](profiles.html), [Extensions](extensions.html), [Logische Modelle](logical-models.html) | Datenformat |
| [Terminologien und Lizenzen](terminology.html) | ValueSets, CodeSystems und die Lizenzen der Herausgeber |
| [Schnittstellen](interfaces.html) | Akteure, CapabilityStatements, Operationen |
| [Beispiele](examples.html) | synthetische Beispielinstanzen |

### Sprache

Verbindlich ist der deutsche Text. Die englische Fassung ist eine vollständige Übersetzung, siehe [Hinweise zur Übersetzung](translationinfo.html).

### Herausgeber und Lizenz

Herausgeber ist MiHUB – Medical Informatics Hub (Forschungsgruppe Digital Health, TU Dresden). Die Lizenz für die Inhalte dieses Leitfadens ist noch nicht festgelegt. Bis zur Entscheidung sind keine Nutzungsrechte eingeräumt. Für Codes externer Codesysteme gelten die Bedingungen ihrer Herausgeber, siehe [Terminologien und Lizenzen](terminology.html).
