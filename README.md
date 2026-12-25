# Health Pass FHIR Implementation Guide

> **Not for production use — AI-generated working basis.** This implementation guide was
> created by *vibe coding* with an AI coding agent, not by *augmented coding*:
> the content, scripts, workflows and documentation were generated largely
> autonomously and have not been reviewed line by line by a human. It is a
> working basis of the research group. Do not use it in production or in any
> clinical setting.

**FHIR-Implementierungsleitfaden für den Gesundheitspass**

FHIR Implementation Guide of the MiHUB project. German is the default language of the guide and the binding text. English is a complete translation.

The health pass brings together important health information of a person and can be exported as a document. The repository holds the skeleton only. Clinical profiles are not included yet.

| | |
| --- | --- |
| Package | `de.mihub.health-pass` |
| Canonical | `https://mihub.digital/fhir/health-pass` |
| FHIR version | R4 (4.0.1) |
| Licence | not decided yet, no rights granted for the content. Tooling: CC BY 4.0. See [LICENSE](LICENSE) and [NOTICE.md](NOTICE.md) |
| Status | Draft. Not approved for use in patient care, see [DISCLAIMER.md](DISCLAIMER.md) |

This repository was created from [mihub-fhir-ig-template](https://github.com/forschungsgruppe-digital-health/mihub-fhir-ig-template) at commit `557afca`, which follows v0.1.0. The workflows are pinned to v0.1.0.

## Build

```bash
bash scripts/build-local.sh          # prepare, SUSHI, IG Publisher
bash scripts/build-local.sh --sushi  # SUSHI only
node scripts/convention-check.mjs    # after SUSHI
node --test scripts/*.test.mjs
```

You need Node 22, Java 17 or newer and Ruby with Jekyll 4.4.1. [docs/build.md](docs/build.md) has the details, including packages without snapshots.

## Where things are

| Path | Content |
| --- | --- |
| `sushi-config.yaml`, `ig.ini` | configuration of the IG |
| `input/fsh` | profiles, extensions, value sets, examples in FHIR Shorthand |
| `input/pagecontent` | German pages |
| `input/translations/en` | English pages, menu and titles |
| `terminology/snomed-gps-allowlist.txt` | SNOMED CT codes the repository may contain |
| `docs/conventions.md` | identifiers, versions, language, terminology rules |

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Commits follow Conventional Commits. Use of AI tools is disclosed in [AI_USAGE.md](AI_USAGE.md).
