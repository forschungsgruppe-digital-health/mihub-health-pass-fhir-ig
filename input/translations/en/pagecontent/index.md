This is the **Health Pass FHIR Implementation Guide** of the MiHUB project. The guide is a draft and is not approved for use in patient care.

The health pass brings together important health information of a person continuously and can be exported as a document. Three parts are planned:

- a core that does not depend on a disease,
- a part for lung cancer. It refers to profiles of the [guide for the lung cancer patient pathway](https://github.com/forschungsgruppe-digital-health/mihub-lung-cancer-pathway-fhir-ig) and does not copy them. The pass only displays the medical aftercare plan,
- the interfaces to the patient portal.

This version contains the skeleton only and no clinical profiles yet.

> [TODO: Describe the audience and the scope of the guide.]
{: .ig-highlight .ig-highlight-grey}

### AI generation and state of the review {#ai-notice}

This guide was created with the AI agent Claude by Anthropic. Content, examples, scripts, texts and the English translation were generated largely autonomously. **The review by humans is pending.** Until then the guide is a working basis of the research group. It must not be used in production or in patient care.

| Check | State |
| --- | --- |
| Automatic checks with SUSHI, the IG Publisher and own tests | with every change |
| Technical review by humans | pending |
| Domain and clinical review | pending |
| Review of the English translation | pending |
| Legal review of the disclaimer | pending |

Details are in the [AI usage disclosure](https://github.com/forschungsgruppe-digital-health/mihub-health-pass-fhir-ig/blob/main/AI_USAGE.md) and in the [disclaimer](https://github.com/forschungsgruppe-digital-health/mihub-health-pass-fhir-ig/blob/main/DISCLAIMER.md).

### Structure

| Page | Content |
| --- | --- |
| [Guidance](guidance.html) | rules that apply to all profiles |
| [Related work and delimitation](related-work.html) | related specifications and points of contact |
| [Profiles](profiles.html), [Extensions](extensions.html), [Logical models](logical-models.html) | data format |
| [Terminologies and licences](terminology.html) | value sets, code systems and the licences of their publishers |
| [Interfaces](interfaces.html) | actors, capability statements, operations |
| [Examples](examples.html) | synthetic example instances |

### Language {#language-of-the-guide}

The German text is binding. The English version is a complete translation, see [Translation information](translationinfo.html).

### Publisher and licence

The publisher is MiHUB – Medical Informatics Hub (Forschungsgruppe Digital Health, TU Dresden). The licence of the content of this guide has not been decided yet. Until then no rights of use are granted. Codes of external code systems are subject to the terms of their publishers, see [Terminologies and licences](terminology.html).
