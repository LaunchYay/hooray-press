#import "@preview/hooray-press:0.1.0": fitted, press-sheet, shots

#show: press-sheet.with(
  name: "Teatime",
  tagline: [A timer that knows your tea.],
  logo: image("logo.svg"),
  accent: rgb("#0f766e"),
  facts: (
    "What it is": [App for iPhone and Android],
    "For whom": [People who forget their tea],
    "Out since": [3 March],
    "Price": [Free],
    "Languages": [English, Dutch, Japanese],
    "Site": link("https://example.com")[example.com],
  ),
  contact: [
    Robin answers within a day.\
    #link("mailto:press@example.com")[press\@example.com]
  ],
)

// Give each text the limit of the place it is for. The count turns red when it doesn't fit.

#fitted([Tagline], limit: 60)[A timer that knows your tea.]

#fitted([Short description], limit: 160)[
  Scan the box and Teatime sets the right time and heat for that tea. It calls you when the cup is ready, also when your phone is silent.
]

#fitted([Longer description], limit: 500)[
  Every tea wants its own time, and nobody remembers them all. Teatime reads the code on the box and knows how long that tea has to stand and how hot the water has to be. It calls you when the cup is ready and stays silent when you say that you are in a meeting. What you change it remembers, so the second cup is as you like it. It works without a connection and asks for no account.
]

#fitted([For an article], limit: 50, unit: "words")[
  Teatime is a timer for tea. It reads the code on the box, sets the time for that tea and calls when the cup is ready. The makers built it after one bitter cup too many.
]

= Pictures

#shots(
  (image("screen.svg"), [The timer. Free to use with an article.]),
  (image("screen.svg"), [A second picture, in the same size.]),
)
