// Synthetic examples of the CPG preview. They show the structure only and make
// no clinical statement. Never use real or realistic patient data.
Instance: mihub-exa-core-example-practitioner
InstanceOf: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-practitioner
Usage: #example
Title: "Beispiel: behandelnde Person"
Description: "Synthetisches Beispiel einer behandelnden Person."
* name.family = "Beispiel"
* name.given = "Alex"

Instance: mihub-exa-lung-aftercare-plan
InstanceOf: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-careplan
Usage: #example
Title: "Beispiel: ärztlicher Nachsorgeplan"
Description: "Synthetisches Beispiel eines Nachsorgeplans, den der Pass nur anzeigt."
* status = #active
* intent = #plan
* category.text = "Nachsorgeplan"
* title = "Nachsorgeplan (synthetisch)"
* subject = Reference(mihub-exa-core-example-patient)
* author = Reference(mihub-exa-core-example-practitioner)
* created = "2026-11-02"
* period.start = "2026-11-02"
* activity.detail.kind = #Appointment
* activity.detail.code.text = "Nachsorgetermin"
* activity.detail.status = #scheduled
* activity.detail.description = "Synthetischer Eintrag ohne klinische Aussage."

Instance: mihub-exa-lung-aftercare-view
InstanceOf: MiHUB_PR_Lung_AftercareView
Usage: #example
Title: "Beispiel: Anzeige des Nachsorgeplans"
Description: "Synthetisches Beispiel der Sicht auf den Nachsorgeplan."
* extension[summaryFor].valueReference = Reference(mihub-exa-lung-aftercare-plan)
* status = #final
* type.text = "Anzeige des Nachsorgeplans"
* subject = Reference(mihub-exa-core-example-patient)
* date = "2026-11-02"
* author = Reference(mihub-exa-core-example-practitioner)
* title = "Anzeige des Nachsorgeplans"
* section.title = "Nachsorgeplan"
* section.entry = Reference(mihub-exa-lung-aftercare-plan)

Instance: mihub-exa-core-pass-summary
InstanceOf: MiHUB_PR_Core_PassSummary
Usage: #example
Title: "Beispiel: Gesundheitspass"
Description: "Synthetisches Beispiel eines Gesundheitspasses mit einem Abschnitt des Kerns und einem Abschnitt zu Lungenkrebs."
* status = #final
* type.text = "Gesundheitspass"
* subject = Reference(mihub-exa-core-example-patient)
* date = "2026-11-02"
* author = Reference(mihub-exa-core-example-practitioner)
* title = "Gesundheitspass (synthetisch)"
* section[+].title = "Kern: Angaben zur Person"
* section[=].entry = Reference(mihub-exa-core-example-patient)
* section[+].title = "Lungenkrebs: Nachsorgeplan"
* section[=].entry = Reference(mihub-exa-lung-aftercare-view)
