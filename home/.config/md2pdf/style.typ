// md2pdf style: injected after pandoc's conf(), so these rules win.
#let ink = rgb("#1a1a1a")
#let muted = rgb("#6b6b6b")
#let rule = rgb("#e2e2e2")
#let wash = rgb("#f5f5f4")

#set page(
  paper: "a4",
  margin: (x: 1.2cm, top: 1.3cm, bottom: 1.6cm),
  footer: context align(right, text(8pt, fill: muted, counter(page).display())),
)
#set text(font: "Inter", size: 10pt, fill: ink)
#set par(justify: false, leading: 0.62em, spacing: 0.95em)

#show heading: set text(weight: "semibold")
#show heading: set block(above: 1.5em, below: 0.7em)
#show heading.where(level: 1): set text(17pt)
#show heading.where(level: 2): set text(13pt)
#show heading.where(level: 3): set text(11pt)
#show heading.where(level: 4): set text(10pt, fill: muted)

#set list(indent: 0.4em, body-indent: 0.6em, spacing: 0.95em)
#set enum(indent: 0.4em, body-indent: 0.6em, spacing: 0.95em)

#show link: set text(fill: rgb("#2457c5"))

#show raw: set text(font: "JetBrains Mono", size: 0.88em)
#show raw.where(block: false): box.with(fill: wash, inset: (x: 3pt), outset: (y: 3pt), radius: 2pt)
#show raw.where(block: true): block.with(fill: wash, inset: 10pt, radius: 4pt, width: 100%)

#show quote: it => block(stroke: (left: 2pt + rule), inset: (left: 12pt, y: 2pt), text(fill: muted, it.body))

#set table(stroke: (_, y) => if y == 0 { (bottom: 0.8pt + ink) } else { (bottom: 0.5pt + rule) }, inset: (x: 6pt, y: 5pt))
#show table.cell.where(y: 0): set text(weight: "semibold")
#show figure.where(kind: table): set align(left)
#show table: set align(left)

#let divider() = line(length: 100%, stroke: 0.5pt + rule)
