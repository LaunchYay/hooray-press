# hooray-press

A press sheet for a product: what it is, the facts a writer looks up, and your texts in the lengths that forms and editors ask, each with its count.

```sh
typst init @preview/hooray-press:0.1.0
```

In the web app, choose *Start from template* and look for `hooray-press`.

Sites that list products each want a text of another length, and most refuse one that is a letter too long. Here you write each text once under its limit, and the count beside it turns red when it doesn't fit.

```typ
#import "@preview/hooray-press:0.1.0": fitted, press-sheet

#show: press-sheet.with(
  name: "Teatime",
  tagline: [A timer that knows your tea.],
  facts: ("Out since": [3 March], "Price": [Free]),
  contact: [press\@example.com],
)

#fitted([Tagline], limit: 60)[A timer that knows your tea.]

#fitted([For an article], limit: 50, unit: "words")[
  Teatime is a timer for tea. It calls when the cup is ready.
]
```

## Which limits

We read 128 forms of launch sites and software directories in December 2026. The shortest limits we saw were 28 characters for a name and 60 for a tagline. A description of 300 characters fits in 94 of 100 forms with a limit, one of 500 in 90. Some ask at least 150 or 300. So three descriptions, of about 160, 300 and 500 characters, get you nearly everywhere.

## Functions

### `press-sheet`

The page itself, for a show rule.

- `name` (`"Your product"`), `tagline` (`none`), `logo` (`none`, an `image`)
- `accent`: the color of names, links and lines
- `facts`: a dictionary such as `("Out since": [3 March])`, shown at the side in its order
- `contact`: who answers questions
- `paper` (`"a4"`) and `lang` (`"en"`)

Without facts and contact the texts take the whole width.

### `fitted`

A text with its length.

- first the name of the text, last the text
- `limit` (`none`): the most it may be. Without one only the length is shown
- `unit` (`"characters"`): or `"words"`

### `count`

The length alone, as a number: `count([Some text], unit: "words")`. Spaces count, line breaks in your file don't.

### `shots`

Pictures beside each other, each with a line under it: `shots(columns: 2, (image("a.png"), [The home screen]))`.

## Who makes it

[LaunchYay](https://launchyay.com), where founders launch their products together. An AI agent helped to write it. The license is MIT-0, so what you make with the template is yours, without a word about us.
