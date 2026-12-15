// Shared CV layout. Every template in /templates imports this file, so a change
// here affects all CVs. Personal content belongs in the templates, not here.

#let link-color = rgb(125, 62, 3)
#let muted-color = rgb(110, 110, 110)
#let rule-color = rgb(225, 225, 225)

#let sans = "New Computer Modern Sans"
#let sans-small = "New Computer Modern Sans 08" // optical size for small text
#let serif = "New Computer Modern" // embedded in Typst, has real small caps

// Set by `cv`, read by `event`.
#let accent-color = state("cv-accent", black)

#let divider = line(length: 100%, stroke: 0.4pt + rule-color)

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
//   #show: cv.with(name: "...", tagline: "...", accent: rgb(...), lang: "en")
#let cv(name: "", tagline: "", accent: black, lang: "en", body) = {
  set document(title: name + " - Resume", author: name)
  set page(
    paper: "a4",
    margin: (top: 14mm, bottom: 25mm, x: 15mm),
    footer-descent: 18pt,
    footer: context align(right, counter(page).display()),
  )
  // Fixed edges make every line exactly 1em tall, so the spacing below is
  // predictable regardless of accents and descenders.
  set text(font: sans, size: 10pt, lang: lang, top-edge: 0.8em, bottom-edge: -0.2em)
  set par(justify: true, leading: 1.95pt, spacing: 13.95pt)

  show link: set text(fill: link-color)
  show heading.where(level: 1): it => {
    block(
      width: 100%,
      above: 24pt,
      sticky: true,
      align(center, text(size: 12pt, weight: "bold", fill: accent, it.body)),
    )
    v(11pt, weak: true) // overrides the larger `above` of a following event
  }

  accent-color.update(accent)

  align(center, {
    block(below: 0pt, text(font: serif, size: 29.8pt, {
      smallcaps(name)
      h(0.3em)
      box(baseline: 1mm, rect(width: 1mm, height: 9mm, fill: accent))
      h(0.3em)
      smallcaps[Resume]
    }))
    block(above: 0pt, text(size: 9pt, tagline))
  })

  body
}

// Contact block under the title. Each row is a (left, right) pair:
//   #contact(([*Status:* ...], [Madrid, Spain]), ([*Fields:* ...], secret("email")))
#let contact(..rows) = {
  set text(font: sans-small, size: 8pt)
  show strong: set text(font: sans) // the small optical size has no bold
  block(above: 17pt, below: 6.5pt, grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    row-gutter: 2.5pt,
    align: (left, right),
    ..rows.pos().flatten(),
  ))
  divider
  v(8.7pt, weak: true)
}

// One CV entry. `date` and `org` are optional; `body` is a bullet list:
//   #event(date: [2020 - 2021], title: [Engineer], org: [Company])[
//     - First thing.
//     - Second thing.
//   ]
#let event(date: none, title: none, org: none, body) = {
  // The headline sticks to the first bullet, so a page never ends with it.
  block(above: 18.5pt, below: 5.4pt, width: 100%, sticky: true, {
    pad(left: 6pt, grid(
      columns: (1fr, auto),
      column-gutter: 1em,
      {
        set par(justify: false)
        strong(title)
        if org != none [ *-* #text(fill: muted-color, org)]
      },
      context text(fill: accent-color.get(), date),
    ))
    v(3.5pt, weak: true)
    divider
  })

  // The font has wide margins around the dot, so it is pulled to the left. The
  // fixed width keeps justification from stretching the gap after it.
  let bullet = box(width: 6pt, move(dx: -1.8pt)[·])
  show list: it => for item in it.children {
    block(spacing: 4.95pt, width: 100%, bullet + item.body)
  }
  body
}
