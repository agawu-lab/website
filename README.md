# agawulab.com

Quarto website. Pushing to `main` rebuilds and publishes the site.

## Where to edit each page

| Menu item | Page text | Listed entries |
|---|---|---|
| Home | `index.qmd` | |
| Research | `projects.qmd`; each project in `projects/` | |
| People | `people.qmd` | `data/people.yml` |
| Funding | `funding.qmd` | `data/funding.yml` |
| Publications > Papers, chapters and patents | `publications.qmd` | |
| Publications > Abstracts and posters | `posters.qmd` | `data/posters.yml` |
| Tools | `tools.qmd` | `data/tools.yml` |
| Reader's Corner | `readers-corner/index.qmd` | `readers-corner/posts/` |
| About > About / CV | `about.qmd` / `cv.qmd` | |

Any `.qmd` file whose name doesn't start with `_` is a page. Files and folders starting with `_` are templates and settings, not pages, and `docs/` holds rendered output: don't edit it.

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

## Working in Positron

The loop for any change, large or small:

1. **Open the project.** File > Open Folder, then choose this folder.
2. **Get the latest.** Open the Source Control view (branch icon in the left bar), then `...` > Pull.
3. **Start a branch.** Click the branch name in the bottom-left corner, choose "Create new branch", and name it for the change (for example `add-poster-pdfs`). Leave `main` alone: it is what the public sees.
4. **Edit and preview.** Open a `.qmd` file and click Preview in the editor toolbar, or run `quarto preview` in the Terminal. The site opens in the Viewer and refreshes each time you save.
5. **Commit.** In Source Control, click a changed file to see exactly what changed, stage the files with `+`, write a one-line message, and click Commit.
6. **Push.** Click Publish Branch the first time, Sync Changes after that. Sign in to GitHub in the browser if Positron asks.
7. **Publish.** On GitHub, open a pull request from your branch into `main` and merge it. The merge rebuilds and publishes agawulab.com within a few minutes.

Good to know:

- The rendered site goes to `docs/`, which Git ignores. GitHub builds its own copy when you merge, so you never commit rendered pages.
- If a preview looks stale, stop it and run `quarto render` once.
- Changed your mind before committing? In Source Control, the curved arrow next to a file discards your edits to it.
