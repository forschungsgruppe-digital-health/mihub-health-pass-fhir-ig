# Build

## Local build

```bash
bash scripts/build-local.sh          # prepare, SUSHI, IG Publisher
bash scripts/build-local.sh --sushi  # prepare and SUSHI only
```

You need Node 22, Java 17 or newer, Ruby with Jekyll 4.4.1, Graphviz for diagrams and network access to `packages.fhir.org`, `github.com` and the terminology server. `TX_SERVER` overrides the terminology server. `PUBLISHER_JAR` points to an existing `publisher.jar`. The script checks its SHA-256 in every case.

The build ends with an error when the IG Publisher reports one or more errors.

## Tool versions

| Tool | Version | Source, checked on 2026-12-24 |
| --- | --- | --- |
| IG Publisher | 3.0.11 | https://github.com/HL7/fhir-ig-publisher/releases/tag/3.0.11 |
| SUSHI | 3.21.1 | https://www.npmjs.com/package/fsh-sushi |
| Jekyll | 4.4.1 | https://rubygems.org/gems/jekyll |
| HL7 Java validator | 6.5.7 | https://github.com/hapifhir/org.hl7.fhir.core/releases/tag/6.5.7 |
| Gefyra/fhir-pkg-tool | 0.5.0 | https://github.com/Gefyra/fhir-pkg-tool |

The build and the validation run in the reusable workflows of `mihub-fhir-ig-template` at the commit that `ig-build.yml` names, v0.1.0. These workflows pin their own actions. The table lists the actions that the workflows of this repository use themselves. Their commits were read with `git ls-remote` from the repository of each action on 2026-12-25.

| Action | Version | Commit |
| --- | --- | --- |
| actions/download-artifact | 8.0.2 | `9000827ccba6bdab643e8b6fd33ac0654aef8333` |
| actions/upload-pages-artifact | 5.0.1 | `184611a949513b20f61dfa428290541c8711cfdf` |
| actions/deploy-pages | 5.0.1 | `368f82528645a54fb793d4d04e342629a3f51346` |
| googleapis/release-please-action | 5.0.4 | `27f1e904f8f8f51ba798e71484ab92895a74d0dc` |

The versions are in `scripts/toolchain.env` for local builds and in the `env:` blocks of the reusable workflows of `mihub-fhir-ig-template`. In an IG repository the workflows decide. Raise a version in the template repository, not in an IG.

## Packages the IG Publisher refuses

`scripts/prepare-build.sh` runs before SUSHI, locally and in every workflow. It installs the packages listed in `scripts/preinstall-packages.txt` from the FHIR registry into the package cache, after checking the SHA-256 of the tarball and without the listed path.

Today the list has one entry: `de.ihe-d.terminology` 3.0.1 ships a packed `.git` directory under `package/other`. The IG Publisher 3.x stops on it. The package is a transitive dependency of `de.gematik.isik` and of modules of the MII core data set.

## Packages without snapshots

`de.gematik.isik` 6.0.0 ships its StructureDefinitions without snapshots. SUSHI cannot derive from them. In GitHub Actions the step `Install dependencies and generate missing snapshots` of `ci_build.yml` runs [Gefyra/fhir-pkg-tool](https://github.com/Gefyra/fhir-pkg-tool), which writes the snapshots into the package cache. For a local build run the same tool once before `build-local.sh`. Its README describes the download of the binary.

Tested on 2026-12-25 in `mihub-lung-cancer-pathway-fhir-ig` with a profile that derives from `ISiKRaucherStatus`. This guide has no dependency on such a package yet.

## Packages that the registry does not have

`de.medizininformatikinitiative.kerndatensatz.base` 2027.0.0 depends on `kbv.all.terminology.allergyintolerance` 1.0.0 and `bfarm.terminologien.icdo3` 2019.0.0. On 2026-12-26 neither https://packages.fhir.org nor https://packages2.fhir.org served them. Without them the packages cannot be installed completely. This guide has no step to load packages from another server. Use `base` 2026.0.1. Only the maintainer may accept download conditions of a third party, for example of the BfArM.

## Section signs in texts

The IG Publisher 3.0.11 reads the text between two section signs in one paragraph or table cell as a conformance statement and removes both signs. It does so in generated texts, in titles, in Markdown pages and in the views `*.json.html`, `*.xml.html` and `*.ttl.html`. The downloads `*.json`, `*.xml` and `*.ttl` are correct. No parameter switches it off. Use one section sign per text and per table cell at most.
