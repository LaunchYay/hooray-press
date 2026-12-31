/// The plain words of some content, as somebody gets them who copies it into a form.
#let plain(body) = {
  if type(body) == str {
    body
  } else if type(body) == array {
    body.map(plain).join("")
  } else if type(body) != content {
    str(body)
  } else if body.has("text") {
    plain(body.text)
  } else if body.has("children") {
    body.children.map(plain).join("")
  } else if body.has("body") {
    plain(body.body)
  } else if body.has("child") {
    plain(body.child)
  } else if body.func() == smartquote {
    if body.double { "\"" } else { "'" }
  } else if body == [ ] or body.func() in (linebreak, parbreak) {
    " "
  } else {
    ""
  }
}

/// How long some content is, in `"characters"` or `"words"`.
#let count(body, unit: "characters") = {
  assert(unit in ("characters", "words"), message: "unit has to be \"characters\" or \"words\"")
  let words = plain(body)
  words = if words == none { () } else { words.split().filter(word => word != "") }
  if words.len() == 0 { 0 } else if unit == "words" { words.len() } else { words.join(" ").clusters().len() }
}

#let quiet = luma(95)
#let alarm = rgb("#b3261e")
#let accent-of-sheet = state("hooray-press-accent", rgb("#3b3bd6"))

/// A text with its length beside its name, so that you see whether it fits before a form tells you.
/// A text over its limit gets a red count.
///
/// - name: what the text is for, such as `[Tagline]`.
/// - limit: the most it may be. Without one only the length is shown.
/// - unit: `"characters"` or `"words"`.
#let fitted(name, limit: none, unit: "characters", body) = {
  let long = count(body, unit: unit)
  let over = limit != none and long > limit
  block(below: 1.5em, breakable: false, {
    block(below: 0.65em, grid(
      columns: (1fr, auto),
      align: bottom,
      context text(0.85em, weight: "bold", fill: accent-of-sheet.get(), name),
      text(0.75em, fill: if over { alarm } else { quiet }, weight: if over { "bold" } else { "regular" })[
        #long#if limit != none [ of #limit] #unit#if over [, #(long - limit) too many]
      ],
    ))
    body
  })
}

/// Pictures beside each other, each with a line under it.
///
/// - columns: how many stand in a row.
/// - pictures: pairs of a picture and its line: `(image("a.png"), [The home screen])`.
#let shots(columns: 2, ..pictures) = grid(
  columns: (1fr,) * columns,
  gutter: 1em,
  ..pictures
    .pos()
    .map(((picture, line)) => {
      set image(width: 100%)
      picture
      block(above: 0.5em, text(0.8em, fill: quiet, line))
    }),
)

/// The sheet: name, tagline and logo on top, facts at the side, your texts beside them.
///
/// - name: the name of the product.
/// - tagline: what it is, in one line.
/// - logo: an image, or `none`.
/// - accent: the color of the names and lines.
/// - facts: a dictionary of what a writer looks up, shown in its order.
/// - contact: who answers questions, as content.
/// - paper: the size of the page.
/// - lang: the language of the texts.
#let press-sheet(
  name: "Your product",
  tagline: none,
  logo: none,
  accent: rgb("#3b3bd6"),
  facts: (:),
  contact: none,
  paper: "a4",
  lang: "en",
  body,
) = {
  set document(title: name + ", press sheet", description: if tagline != none { plain(tagline) })
  set page(paper: paper, margin: (x: 2cm, y: 1.8cm))
  set text(size: 10pt, lang: lang, hyphenate: false)
  set par(leading: 0.7em)
  show link: it => text(fill: accent, it)
  show heading.where(level: 1): it => block(above: 1.8em, below: 0.8em, text(12pt, it.body))
  accent-of-sheet.update(accent)

  grid(
    columns: if logo != none { (1.7cm, 1fr) } else { (1fr,) },
    column-gutter: 0.6cm,
    align: horizon,
    ..if logo != none { ({ set image(width: 100%); logo },) },
    {
      block(below: 0.6em, text(24pt, weight: "bold", name))
      if tagline != none { text(12pt, fill: quiet, tagline) }
    },
  )
  v(0.4em)
  line(length: 100%, stroke: 1.5pt + accent)
  v(0.4em)

  let side = {
    set text(9pt)
    for (label, value) in facts {
      block(below: 1.1em, {
        block(below: 0.45em, text(0.85em, fill: quiet, label))
        value
      })
    }
    if contact != none {
      block(width: 100%, inset: 0.9em, radius: 4pt, fill: accent.lighten(90%), {
        block(below: 0.6em, text(weight: "bold")[Questions])
        contact
      })
    }
  }
  if facts.len() == 0 and contact == none {
    body
  } else {
    grid(columns: (4.6cm, 1fr), column-gutter: 0.9cm, side, body)
  }
}
