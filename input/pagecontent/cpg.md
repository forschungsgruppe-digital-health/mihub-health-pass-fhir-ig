> Diese Seite gehört zu einer **Vorschau** auf dem Branch `claude/cpg-preview`. Sie zeigt, welche Teile von [CPG-on-FHIR 2.0.0](http://hl7.org/fhir/uv/cpg/STU2) zum Gesundheitspass passen. Der Stand auf `main` hängt nicht von CPG ab. Es ist nichts entschieden und nichts klinisch geprüft.
{: .ig-highlight .ig-highlight-grey}

### Was CPG für den Pass anbietet

CPG beschreibt Leitlinien. Der Pass ist keine Leitlinie, sondern zeigt den Stand einer Person. Pfad-, Strategie- und Empfehlungsdefinitionen gehören deshalb in den [Leitfaden für den Patientenpfad Lungenkrebs](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/tree/claude/cpg-preview). Zum Pass passen zwei Profile, die CPG für Zusammenfassungen vorsieht.

| Teil des Passes | Profil in CPG | Artefakt der Vorschau | Beispiel |
| --- | --- | --- | --- |
| Kern | `cpg-casesummary` | [Gesundheitspass als Fallzusammenfassung](StructureDefinition-mihub-pr-core-pass-summary.html) | [Gesundheitspass](Composition-mihub-exa-core-pass-summary.html) |
| Lungenkrebs, Nachsorgeplan | `cpg-caseplansummary` | [Anzeige des Nachsorgeplans](StructureDefinition-mihub-pr-lung-aftercare-view.html) | [Anzeige](Composition-mihub-exa-lung-aftercare-view.html) und angezeigter [Nachsorgeplan](CarePlan-mihub-exa-lung-aftercare-plan.html) |
| Schnittstellen zum Patientenportal | keines | keines | keines |

### Was die Vorschau zeigt

1. **Die Anzeige des Nachsorgeplans passt gut.** Die Erweiterung `cpg-summaryFor` verweist auf den angezeigten Plan. Der Plan bleibt eine eigene Ressource und wird nicht kopiert.
2. **Der Kern passt nur eingeschränkt.** CPG erlaubt als Autor einer Zusammenfassung nur Personen aus der Versorgung. Ein Pass, den die Person selbst oder das Portal erzeugt, ist damit nicht abbildbar.
3. **CPG legt keine Abschnitte fest.** Welche Angaben in den Pass gehören, muss dieser Leitfaden selbst bestimmen.
4. **Die International Patient Summary liegt für den Kern näher.** Ihr Profil für die `Composition` erlaubt auch die Person selbst, Geräte und Organisationen als Autor. Es legt Abschnitte mit Codes fest (`hl7.fhir.uv.ips` 2.0.1).

> [TODO(MS): Entscheiden, ob der Kern des Passes auf der International Patient Summary aufbaut und CPG nur für die Anzeige des Nachsorgeplans genutzt wird.]
{: .ig-highlight .ig-highlight-grey}
