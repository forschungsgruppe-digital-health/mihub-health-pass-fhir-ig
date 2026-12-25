// PREVIEW of the parts of CPG-on-FHIR 2.0.0 that fit the health pass, requested
// by the maintainer on 2026-12-25. The branch main has no dependency on CPG and
// no such profiles. Nothing here is decided.
RuleSet: PreviewProfile
* insert Publisher
* ^status = #draft
* ^experimental = true

Profile: MiHUB_PR_Core_PassSummary
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-casesummary
Id: mihub-pr-core-pass-summary
Title: "Gesundheitspass als Fallzusammenfassung (CPG)"
Description: "Stand des Gesundheitspasses einer Person als Composition. Die Abschnitte sind noch nicht festgelegt."
* insert PreviewProfile
* insert Translation(^title, en, [["Health pass as a case summary (CPG)"]])
* insert Translation(^description, en, [["State of the health pass of a person as a Composition. The sections are not defined yet."]])
* status MS
* type MS
* subject 1..1 MS
* date MS
* author MS
* section 1..* MS
* section.title 1..1 MS
* section.entry MS

Profile: MiHUB_PR_Lung_AftercareView
Parent: http://hl7.org/fhir/uv/cpg/StructureDefinition/cpg-caseplansummary
Id: mihub-pr-lung-aftercare-view
Title: "Anzeige des Nachsorgeplans (CPG)"
Description: "Lesende Sicht des Gesundheitspasses auf den ärztlichen Nachsorgeplan als Composition. Der Plan selbst ist ein CarePlan des Leitfadens für den Patientenpfad Lungenkrebs und wird hier nicht verändert."
* insert PreviewProfile
* insert Translation(^title, en, [["View of the aftercare plan (CPG)"]])
* insert Translation(^description, en, [["Reading view of the health pass on the medical aftercare plan as a Composition. The plan itself is a CarePlan of the guide for the lung cancer patient pathway and is not changed here."]])
* extension[summaryFor] 1..* MS
* status MS
* type MS
* subject 1..1 MS
* date MS
* author MS
* section 1..* MS
* section.title 1..1 MS
* section.entry MS
