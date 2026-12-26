This guide is written in **German**, the default language of the IG. The German text is binding. The English version is under `/en/`. The language can be switched in the navigation bar.

The English version is maintained by hand in the repository:

| What is translated | Where it comes from |
| --- | --- |
| Pages | [`input/translations/en/pagecontent/`]({{site.data.repo.url}}/tree/{{site.data.repo.branch}}/input/translations/en/pagecontent), one file per page with the same name |
| Menu | `input/translations/en/includes/menu.xml` |
| Title and description of the IG, titles of the pages and of the artifacts, titles and descriptions of the examples | `.po` file under `input/translations/en` |
| Titles and descriptions inside the artifacts | extension `translation` in the FSH sources |
| Texts of the base template | catalogues of `fhir2.base.template` |

A page without an English version appears in German under `/en/`. The convention check of the repository prevents that.

Please report translation issues as an issue in the repository.
