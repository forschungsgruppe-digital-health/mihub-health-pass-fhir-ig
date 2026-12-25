> **Vorschau, nicht der Stand von `main`.** Dieser Build zeigt zwei Profile auf Grundlage von CPG-on-FHIR 2.0.0. Einstieg: [CPG-Vorschau](cpg.html).
{: .ig-highlight .ig-highlight-grey}

Dies ist der **FHIR-Implementierungsleitfaden für den Gesundheitspass** des Projekts MiHUB. Der Leitfaden ist ein Entwurf und nicht für den Einsatz in der Versorgung freigegeben.

Der Gesundheitspass führt wichtige Gesundheitsinformationen einer Person fortlaufend zusammen und lässt sich als Dokument exportieren. Geplant sind drei Teile:

- ein krankheitsneutraler Kern,
- ein Teil für Lungenkrebs. Er verweist auf Profile des [Leitfadens für den Patientenpfad Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig) und kopiert sie nicht. Den ärztlichen Nachsorgeplan zeigt der Pass nur an,
- die Schnittstellen zum Patientenportal.

Diese Fassung enthält nur das Gerüst und noch keine fachlichen Profile.

> [TODO: Zielgruppe und Geltungsbereich des Leitfadens beschreiben.]
{: .ig-highlight .ig-highlight-grey}

### Aufbau

| Seite | Inhalt |
| --- | --- |
| [Umsetzungshinweise](guidance.html) | Regeln, die für alle Profile gelten |
| [Profile](profiles.html), [Extensions](extensions.html), [Logische Modelle](logical-models.html) | Datenformat |
| [Terminologien und Lizenzen](terminology.html) | ValueSets, CodeSystems und die Lizenzen der Herausgeber |
| [Schnittstellen](interfaces.html) | Akteure, CapabilityStatements, Operationen |
| [Beispiele](examples.html) | synthetische Beispielinstanzen |

### Sprache

Verbindlich ist der deutsche Text. Die englische Fassung ist eine vollständige Übersetzung, siehe [Hinweise zur Übersetzung](translationinfo.html).

### Herausgeber und Lizenz

Herausgeber ist MiHUB – Medical Informatics Hub (Forschungsgruppe Digital Health, TU Dresden). Die Lizenz für die Inhalte dieses Leitfadens ist noch nicht festgelegt. Bis zur Entscheidung sind keine Nutzungsrechte eingeräumt. Für Codes externer Codesysteme gelten die Bedingungen ihrer Herausgeber, siehe [Terminologien und Lizenzen](terminology.html).
