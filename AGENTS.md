# AGENTS.md

Guidance for AI agents (and humans) working in this repository.

## What this is

CVs written in [Typst](https://typst.app/docs) and compiled to PDF. The source is public; the PDFs contain real contact details and are only pushed to a private repository.

| Path | Purpose |
|---|---|
| `templates/<Name>.<lang>.typ` | One CV per file: content only |
| `lib/cv.typ` | Simple single-column layout: `cv`, `contact`, `event`, `secret`. Not used by any CV now |
| `lib/neat.typ` | Sidebar layout built on the [neat-cv](https://typst.app/universe/package/neat-cv) package: `cv`, `event`, `secret` and sidebar helpers. Used by both CVs |
| `fonts/` | Fira Sans, Noto Sans and Font Awesome, needed by `lib/neat.typ` |
| `Makefile` | The only build path, used locally and in CI. Pins the Typst version |
| `.github/workflows/create-pdf.yml` | Manual workflow: builds one CV and pushes it to `cv-private` |
| `out/` | Generated PDFs, git-ignored |

Legacy, kept only until the Typst PDFs are approved: `templates/*.tex`, `Dockerfile`, `.docker/`, `.github/workflows/build-push-image.yml`. Do not edit or extend them. The `.typ` files are the source of truth.

## Build

Needs only Docker and `make`:

```sh
make all                          # every CV
make pdf TEMPLATE=Raul-Otano.en   # one CV, written to out/Raul-Otano.en.pdf
```

Local builds use fake contact details. There are no tests: a change is verified when `make all` succeeds and you have looked at the resulting PDFs.

The `Makefile` streams the sources to the container instead of mounting the repository. Keep it that way: bind mounts served stale files on macOS, so recent edits were missing from the PDF.

## Writing CV content

With the simple layout:

```typ
#import "../lib/cv.typ": contact, cv, event, secret

#show: cv.with(
  name: "Jane Doe",
  tagline: "Software Engineer",
  accent: rgb(223, 93, 0), // titles and dates; links use a darker shade
  lang: "en", // controls hyphenation and quotes
  font-size: 12pt, // optional, 12pt by default
)

#contact(
  ([*Languages:* English], [Madrid, Spain]), // (left, right)
  ([*Fields:* Backend], secret("emailjane")),
)

= Experience

#event(
  date: [2020 - present], // optional
  title: [Engineer],
  org: [Company (#link("https://example.com")[example.com])], // optional
)[
  - First achievement.
  - Second achievement.
]
```

With the sidebar layout, `#event` and the sections are the same, but the header is different:

```typ
#import "../lib/neat.typ": contact-info, cv, event, item-pills, item-with-level, secret, social-links

#show: cv.with(
  firstname: "Jane",
  lastname: "Doe",
  position: "Software Engineer",
  email: secret("emailjane"),
  phone: secret("phonejane"),
  address: "Madrid, Spain",
  links: (("github", "Github", "https://github.com/jane"),), // (Font Awesome icon, label, url)
  accent: rgb(223, 93, 0),
  lang: "en",
  sidebar: [
    = About me

    Short summary.

    = Contact

    #contact-info()

    = Languages

    #item-with-level("English", 5, subtitle: "Native") // level from 0 to 5

    = Social

    #social-links()
  ],
)
```

- `#pagebreak()` does not work in this layout; use `#colbreak()`.
- The sidebar must fit on the first page. If it grows, check that nothing moved to page 2.
- Typst is not LaTeX: bold is `*text*`, links are `#link("url")[text]`, a new page is `#pagebreak()`.
- Escape `#`, `$`, `@`, `*`, `_`, `<` and `\` with a backslash when they are literal text, e.g. `C\#`.
- Sections are level 1 headings (`= Title`). Event bodies are a flat bullet list.

## Rules

- **Never commit private data.** Emails and phone numbers go through `secret("key")`, never into a template, a commit message or a log. Do not commit PDFs.
- **Never invent facts.** Do not add or change employers, dates, titles, metrics, skills or certificates unless the CV owner supplied them. Ask when something is missing.
- **Report suspected factual errors instead of guessing the fix**, such as an odd date. When asked to improve wording, keep the meaning.
- **Write each CV in its own language**, given by the filename suffix and `lang`.
- **Keep layout in `lib/`** and content in `templates/`. A layout change affects every CV that uses it, and `lib/neat.typ` takes `secret` from `lib/cv.typ`, so rebuild and check all of them.
- **Do not add Typst packages or fonts** without a clear need. System fonts are ignored, so a font must be in `fonts/` (with its license) or embedded in Typst, like Libertinus Serif, which `lib/cv.typ` uses. Packages are downloaded during the build, always at an exact version.

## Common tasks

**Add a CV**

1. Create `templates/<Name>.<lang>.typ` from an existing one.
2. Add its name to `options` in `.github/workflows/create-pdf.yml`.
3. If it uses new secret keys, add fake values to `SECRETS` in the `Makefile`, and ask the owner to add the real ones to the `SECRETS` GitHub secret.
4. Ask the owner to create a branch with the same name in `cv-private`.

**Tailor a CV to a job offer**

Copy the CV to a new template. Reorder, shorten or reword what is already there to match the offer. Do not claim experience that the original does not show.

**Upgrade Typst**

Change `TYPST_VERSION` in the `Makefile`, then compare the PDFs before and after.

## Secrets format

`SECRETS` is `key1=value1;key2=value2`. Values are plain text and cannot contain `;`. The build fails if a template uses a key that is missing or empty.
