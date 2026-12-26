This page places specifications that are related to the health pass. For each specification it names the existing work, the delimitation from this guide and a possible point of contact. The point of contact is highlighted in green.

The assessment is an author draft and not clinically reviewed. Versions and content were read from the published packages and sources on 25 December 2026 and checked again on 26 December 2026. This guide does not contain clinical profiles yet. All relationships are therefore proposals.

### Levels of integration {#levels}

| Level | Meaning | Commitment |
| --- | --- | --- |
| Place | text on this page | no technical commitment |
| Map | reference from an element to the related place in the other specification | no dependency |
| Derive | profile of this guide based on a profile of the other specification | the package becomes a dependency |

### Overview {#overview}

| Specification | Version | Part of this guide | Proposal |
| --- | --- | --- | --- |
| [International Patient Summary](#ips) | 2.0.1 | core that does not depend on a disease | derive |
| [European Patient Summary](#eps) | 1.0.0-ballot | core that does not depend on a disease | review after the first release |
| [ePA MHD](#epa-mhd) | 1.2.0 | interfaces | map |
| [PanCareSurPass](#pancaresurpass) | 0.1.0 | part for lung cancer | place, model |
| [SMART Health Cards and Links](#smart-health-links) | 1.0.0 | interfaces | place, review later |
| [xShare Yellow Button](#xshare) | 0.3.0 | interfaces | place, model |

The [guide for the lung cancer patient pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig) places specifications that concern the care pathway. The health pass refers to its profiles and does not copy them.

### Assessment of each specification {#details}

#### International Patient Summary (IPS) {#ips}

**Existing work:** The [IPS 2.0.1](https://packages2.fhir.org/packages/hl7.fhir.uv.ips) of HL7 International describes a patient summary as a FHIR document that consists of a `Composition` and a `Bundle`. The problem list, allergies and medication are required sections.

**Delimitation:** The IPS is a snapshot. The health pass is kept continuously and displays the medical aftercare plan.

> **Point of contact:** The optional sections plan of care, procedures, results, social history and advance directives fit the health pass. Further sections are allowed, for example a treatment summary.
{: .ig-highlight .ig-highlight-green}

**Integration:** The exported document can derive from the profiles of the IPS. The health pass then has to contain allergies and medication as well or state why the section is empty. This has not been decided yet.

#### European Patient Summary {#eps}

**Existing work:** The [European Patient Summary 1.0.0-ballot](https://hl7.eu/fhir/eps/1.0.0-ballot/) of HL7 Europe combines the IPS with the European base profiles.

**Delimitation:** Like the IPS it describes a summary and not a pass that is kept continuously.

> **Point of contact:** a European profile for the exported document if the core builds on the IPS.
{: .ig-highlight .ig-highlight-green}

**Integration:** Only a ballot version is available so far. The relationship has to be reviewed after the first release.

#### ePA MHD {#epa-mhd}

**Existing work:** The guide [ePA MHD 1.2.0](https://packages2.fhir.org/packages/de.gematik.epa.mhd) of gematik describes how documents in the German electronic patient record (ePA) are searched, read and submitted through FHIR.

**Delimitation:** It covers transport and metadata. This guide describes the content of the health pass.

> **Point of contact:** The operation `$generate-metadata` submits a single FHIR document and creates the metadata. This fits a health pass that is exported as a FHIR document.
{: .ig-highlight .ig-highlight-green}

**Integration:** A mapping of the metadata of the document makes sense. It is open when the record systems will offer the submission and whether they accept the health pass as a document.

#### PanCareSurPass {#pancaresurpass}

**Existing work:** [PanCareSurPass 0.1.0](https://hl7.eu/fhir/ig/pcsp/) describes a survivorship passport with a treatment summary and a plan of care. Its content is closest to this guide.

**Delimitation:** It applies to survivors of childhood cancer. The published version is a draft of January 2023.

> **Point of contact:** the division into a treatment summary and an aftercare plan. A recommendation in the plan can name risk factors and possible secondary conditions.
{: .ig-highlight .ig-highlight-green}

**Integration:** No technical integration, model only. This guide does not take over texts or profiles.

#### SMART Health Cards and Links {#smart-health-links}

**Existing work:** [SMART Health Cards and Links 1.0.0](https://packages2.fhir.org/packages/hl7.fhir.uv.smart-health-cards-and-links) of HL7 International describes how people share health data by QR code or link, with an expiry time and a passcode if they want.

**Delimitation:** The specification covers the sharing and not the content.

> **Point of contact:** the exported health pass as the content of such a link, for example for a practice without access to the electronic patient record.
{: .ig-highlight .ig-highlight-green}

**Integration:** This only makes sense if the patient portal is meant to offer this way of sharing. It has not been decided yet.

#### xShare Yellow Button {#xshare}

**Existing work:** The [xShare Yellow Button 0.3.0](https://hl7.eu/fhir/ig/xshare-yb/) describes how people download their health data or share them through a link. It builds on the IPS and on SMART Health Links.

**Delimitation:** It contains no profiles for content. It describes roles and requirements for systems.

> **Point of contact:** the roles provider and consumer as a template for the description of the patient portal.
{: .ig-highlight .ig-highlight-green}

**Integration:** No technical integration, model only.
