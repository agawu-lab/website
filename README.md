# agawulab.com

Quarto website. Pushing to `main` rebuilds and publishes the site.

## Updating content

| To change | Edit |
|---|---|
| A lab member (name, role, headshot) | `data/people.yml`; put the photo in `images/people/` |
| An award | `data/funding.yml` |
| An abstract or poster | `data/posters.yml`; put the PDF in `posters/files/` |
| A project page | the matching file in `projects/` (copy one to add a new project) |
| The themes on the Research page | `projects.qmd` |
| A tool on the Tools page | `data/tools.yml` |
| A Reader's Corner post | copy a `_template-*.qmd` from `readers-corner/` into `readers-corner/posts/` |
| Navigation, footer, site title | `_quarto.yml` |

Each data file starts with a comment that explains its fields.

## Notes

- Headshots are cropped to a circle automatically; a roughly square photo with the face centered works best.
- A poster entry with a `project:` value also appears on that project's page.
- Leave `amount:` blank to list an award without a dollar figure.
- Reader's Corner posts that run R code: render locally with `quarto render` and commit the `_freeze/` folder, because the publishing workflow does not run R.

## Preview locally

```
quarto preview
```
