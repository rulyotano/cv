// Shared CV layout, with a colored header and a sidebar. Every template in
// /templates imports this file, so a change here affects all CVs. Personal
// content belongs in the templates, not here.
//
// Built on the neat-cv package: https://typst.app/universe/package/neat-cv
// Needs the fonts in /fonts.

#import "@preview/neat-cv:1.3.0" as neat
#import "@preview/neat-cv:1.3.0": contact-info, item-pills, item-with-level, social-links

#let date-width = 5.2em
#let date-gap = 0.8em

// Returns a private value (email, phone...) that must not be committed.
//
// Values come from `--input secrets="key1=value1;key2=value2"`.
// - No `secrets` input at all (e.g. an editor preview): shows `<key>`.
// - `secrets` given but the key is missing or empty: the build fails, so a CV
//   without contact details is never published by accident.
#let secret(key) = {
  if "secrets" not in sys.inputs { return "<" + key + ">" }
  for entry in sys.inputs.secrets.split(";") {
    let separator = entry.position("=")
    if separator == none { continue }
    let value = entry.slice(separator + 1).trim()
    if entry.slice(0, separator).trim() == key and value != "" { return value }
  }
  panic("secret '" + key + "' is missing or empty in the `secrets` input")
}

// Document setup. Use it once, at the top of a template:
//   #show: cv.with(firstname: "...", lastname: "...", sidebar: [...], ...)
//
// - `links` are (Font Awesome icon, label, url), shown by `#social-links()`.
// - `email`, `phone` and `address` are shown by `#contact-info()`.
// - `sidebar` is the content of the left column, on the first page.
#let cv(
  firstname: "",
  lastname: "",
  position: "",
  email: "",
  phone: "",
  address: "",
  links: (),
  accent: rgb("#4682b4"),
  header-color: rgb("#35414d"),
  lang: "en",
  font-size: 10.5pt,
  sidebar: [],
  body,
) = {
  set text(lang: lang)
  show: neat.cv.with(
    author: (
      firstname: firstname,
      lastname: lastname,
      position: position,
      email: email,
      phone: phone,
      address: address,
      custom-links: links.map(((icon, label, url)) => (
        icon-name: icon,
        label: label,
        url: url,
      )),
    ),
    accent-color: accent,
    header-color: header-color,
    body-font: "Noto Sans",
    body-font-size: font-size,
    paper-size: "a4",
    layout-overrides: (header-padding: 6mm),
  )
  // neat-cv makes the sidebar text very small, so it is enlarged a bit.
  neat.cv-with-side(text(size: 1.07em, sidebar), {
    // Darker than the accent, so links stay readable when the accent is light.
    show link: set text(fill: accent.darken(25%))
    body
  })
}

// One CV entry. `date` and `org` are optional; `body` is a bullet list:
//   #event(date: [2020 - 2021], title: [Engineer], org: [Company])[
//     - First thing.
//     - Second thing.
//   ]
//
// Used instead of neat-cv's `entry`, which can leave a headline alone at the
// bottom of a page and has smaller text.
#let event(date: none, title: none, org: none, body) = {
  block(above: 1.2em, below: 0.6em, sticky: true, grid(
    columns: (date-width, 1fr),
    column-gutter: date-gap,
    align: (right, left),
    {
      set par(justify: false)
      set text(size: 0.85em, fill: luma(110), hyphenate: false)
      date
    },
    {
      set par(justify: false)
      text(weight: "semibold", title)
      if org != none {
        // Entries without a date (articles, projects) are compact: one line.
        if date == none { h(0.6em) } else { linebreak() }
        text(size: 0.9em, smallcaps(org))
      }
    },
  ))
  block(above: 0.6em, pad(left: date-width + date-gap, text(size: 0.95em, body)))
}
