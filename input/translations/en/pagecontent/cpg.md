> This page belongs to a **preview** on the branch `claude/cpg-preview`. It shows which parts of [CPG-on-FHIR 2.0.0](http://hl7.org/fhir/uv/cpg/STU2) fit the health pass. The branch `main` does not depend on CPG. Nothing is decided and nothing is clinically reviewed.
{: .ig-highlight .ig-highlight-grey}

### What CPG offers for the pass

CPG describes guidelines. The pass is not a guideline. It shows the state of a person. Definitions of pathways, strategies and recommendations therefore belong in the [guide for the lung cancer patient pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig/tree/claude/cpg-preview). Two profiles that CPG provides for summaries fit the pass.

| Part of the pass | Profile in CPG | Artifact of the preview | Example |
| --- | --- | --- | --- |
| Core | `cpg-casesummary` | [Health pass as a case summary](StructureDefinition-mihub-pr-core-pass-summary.html) | [Health pass](Composition-mihub-exa-core-pass-summary.html) |
| Lung cancer, aftercare plan | `cpg-caseplansummary` | [View of the aftercare plan](StructureDefinition-mihub-pr-lung-aftercare-view.html) | [View](Composition-mihub-exa-lung-aftercare-view.html) and displayed [aftercare plan](CarePlan-mihub-exa-lung-aftercare-plan.html) |
| Interfaces to the patient portal | none | none | none |

### What the preview shows

1. **The view of the aftercare plan fits well.** The extension `cpg-summaryFor` points to the displayed plan. The plan stays a resource of its own and is not copied.
2. **The core fits only in part.** CPG allows only persons who provide care as the author of a summary. A pass that the person or the portal creates cannot be represented.
3. **CPG defines no sections.** This guide has to decide which information belongs in the pass.
4. **The International Patient Summary is closer to the core.** Its profile for the `Composition` also allows the person, devices and organisations as author. It defines coded sections (`hl7.fhir.uv.ips` 2.0.1).

> [TODO(MS): Decide whether the core of the pass builds on the International Patient Summary and uses CPG for the view of the aftercare plan only.]
{: .ig-highlight .ig-highlight-grey}
