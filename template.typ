// Minimalistyczny szablon akademicki dla monografii naukowej
// Typst >= 0.13 (zweryfikowano na 0.15.1)

#let navy = rgb("#1B365D")
#let ink = rgb("#111827")
#let muted = rgb("#4B5563")
#let hairline = luma(205)
#let tint = rgb("#F8FAFC")

// Flaga robocza sterowana z CLI: `typst compile --input draft=false main.typ`
#let is-draft = sys.inputs.at("draft", default: "true") == "true"

// Atrybucja autora rozdziału / podrozdziału bez zaśmiecania spisu treści
#let chapter-authors(body) = {
  block(
    above: 0.4em,
    below: 1.4em,
    text(size: 9.5pt, style: "italic", fill: muted)[Zespół autorski: #body],
  )
}

#let section-author(body) = {
  block(
    above: -0.2em,
    below: 0.7em,
    text(size: 9pt, style: "italic", fill: muted)[Autor: #body],
  )
}

// Przełączalne uwagi redakcyjne (widoczne w trybie draft=true)
#let todo(body) = {
  if is-draft {
    block(
      width: 100%,
      above: 0.4em,
      below: 0.6em,
      fill: rgb("#FEF3C7"),
      stroke: (left: 2pt + rgb("#B45309"), rest: 0.4pt + rgb("#F59E0B")),
      inset: (x: 8pt, y: 5pt),
      radius: 2pt,
      par(justify: false, leading: 0.45em, text(size: 8.5pt, fill: rgb("#78350F"))[*[Do uzupełnienia]* #body]),
    )
  }
}

// Ramka podsumowania rozdziału
#let summary-box(title: "Podsumowanie rozdziału", body) = {
  v(0.6em)
  block(
    width: 100%,
    breakable: true,
    fill: tint,
    stroke: (left: 2.5pt + navy, top: 0.4pt + hairline, bottom: 0.4pt + hairline, right: 0.4pt + hairline),
    inset: (x: 12pt, y: 10pt),
    [
      #text(size: 10.5pt, weight: "semibold", fill: navy)[#title]
      #v(0.35em)
      #body
    ],
  )
}

// Rysunek złożony z paneli o równej wysokości; `labels: true` podpisuje je (a), (b), ...
// `panels` to pary (ścieżka, proporcja szerokości do wysokości obrazu)
#let subfigures(width: 95%, gutter: 8pt, labels: true, ..panels) = {
  let items = panels.pos()
  block(width: width, grid(
    columns: items.map(p => p.at(1) * 1fr),
    column-gutter: gutter,
    row-gutter: 4pt,
    align: center,
    ..items.map(p => box(stroke: 0.4pt + hairline, inset: 2pt, image(p.at(0), width: 100%))),
    ..if labels { range(items.len()).map(i => text(size: 8.8pt, fill: muted)[(#numbering("a", i + 1))]) },
  ))
}

// Formatowanie tabel w stylu akademickim (booktabs)
#let academic-table(columns: auto, align: left, ..children) = {
  set text(size: 8.8pt, hyphenate: false)
  set par(leading: 0.45em, justify: false)
  table(
    columns: columns,
    align: align,
    stroke: (x, y) => (
      top: if y == 0 { 1pt + ink } else if y == 1 { 0.6pt + ink } else { 0.35pt + luma(225) },
      bottom: if y == 0 { 0.6pt + ink } else { 0.4pt + luma(225) },
      left: none,
      right: none,
    ),
    fill: (_, y) => if y == 0 { tint } else { none },
    inset: (x: 6pt, y: 5pt),
    ..children,
  )
}

#let monograph(
  title: "",
  subtitle: "",
  institution: "",
  location-year: "",
  chapters-meta: (),
  body,
) = {
  set document(title: title, author: "Zespół studencki — Technologie geoinformatyczne i mobilne")

  // Typografia podstawowa
  set text(
    font: ("STIX Two Text", "Latin Modern Roman"),
    size: 10.2pt,
    fill: ink,
    lang: "pl",
    region: "PL",
    hyphenate: true,
  )
  show math.equation: set text(font: ("STIX Two Math", "Latin Modern Math"))
  show raw: set text(font: ("Latin Modern Mono", "Noto Sans Mono"), size: 8.8pt)

  set par(
    justify: true,
    leading: 0.62em,
    spacing: 0.78em,
  )

  // Polskie spójniki i przyimki jednoliterowe (ochrona przed sierotkami)
  show regex("\b([aiouwzAIOWUZ]) "): it => it.text.slice(0, -1) + sym.space.nobreak

  // Dyskretne linki akademickie
  show link: set text(fill: navy)

  // Listy
  set list(indent: 1em, body-indent: 0.55em, spacing: 0.45em)
  set enum(indent: 1em, body-indent: 0.55em, spacing: 0.45em)

  // Numeracja i styl nagłówków
  set heading(numbering: "1.1.1")

  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    if it.numbering != none {
      counter(figure.where(kind: image)).update(0)
      counter(figure.where(kind: table)).update(0)
      v(1.2em)
      let ch-num = counter(heading).at(it.location()).first()
      text(size: 9.5pt, weight: "semibold", tracking: 0.12em, fill: navy)[
        #upper[Rozdział #ch-num]
      ]
      v(0.15em)
      block(below: 0.35em, text(size: 18pt, weight: "bold", fill: ink, hyphenate: false)[#it.body])
      line(length: 100%, stroke: 0.8pt + navy)
      v(0.2em)
    } else {
      v(0.8em)
      block(below: 0.4em, text(size: 16pt, weight: "bold", fill: ink)[#it.body])
      line(length: 100%, stroke: 0.8pt + navy)
      v(0.6em)
    }
  }

  show heading.where(level: 2): it => {
    v(1.6em, weak: true)
    block(
      below: 0.8em,
      sticky: true,
      text(size: 12.5pt, weight: "bold", fill: ink, hyphenate: false)[
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          h(0.45em)
        }
        #it.body
      ],
    )
  }

  show heading.where(level: 3): it => {
    v(1.25em, weak: true)
    block(
      below: 0.7em,
      sticky: true,
      text(size: 10.8pt, weight: "semibold", fill: navy, hyphenate: false)[
        #if it.numbering != none {
          counter(heading).display(it.numbering)
          h(0.4em)
        }
        #it.body
      ],
    )
  }

  // Numeracja rysunków i tabel w ramach rozdziałów (Rys. 2.1, Tabela 2.1)
  let chapter-fig-num(n) = context {
    let ch = counter(heading).get().first()
    if ch > 0 {
      numbering("1.1", ch, n)
    } else {
      numbering("1", n)
    }
  }

  set figure(numbering: chapter-fig-num, gap: 0.65em)
  set figure.caption(separator: [. ])
  show figure.caption: it => block(
    width: 92%,
    text(size: 8.8pt, fill: muted, par(leading: 0.45em, justify: false)[
      #strong(text(fill: ink)[#it.supplement #context it.counter.display(it.numbering)#it.separator])#it.body
    ]),
  )

  show figure.where(kind: image): set figure(supplement: [Rys.])
  show figure.where(kind: table): set figure(supplement: [Tabela])
  show figure.where(kind: table): set figure.caption(position: top)

  // --- STRONA TYTUŁOWA ---
  page(
    paper: "a4",
    margin: (x: 26mm, y: 26mm),
    header: none,
    footer: none,
    numbering: none,
  )[
    #v(1.5em)
    #line(length: 100%, stroke: 1.5pt + navy)
    #v(0.5em)
    #grid(
      columns: (1fr, auto),
      gutter: 12pt,
      align: (left, right),
      text(size: 8.5pt, weight: "semibold", tracking: 0.11em, fill: navy)[#upper(institution)],
      if is-draft {
        text(size: 8pt, fill: rgb("#B45309"), weight: "semibold", tracking: 0.06em)[WERSJA ROBOCZA]
      },
    )

    #v(5em)
    #align(left)[
      #text(size: 23pt, weight: "bold", fill: ink, hyphenate: false)[
        #set par(leading: 0.48em, justify: false)
        #title
      ]
      #v(1em)
      #text(size: 12.5pt, style: "italic", fill: muted, hyphenate: false)[
        #subtitle
      ]
    ]

    #v(2em)
    #line(length: 40%, stroke: 0.8pt + hairline)
    #v(1fr)

    #if chapters-meta.len() > 0 [
      #text(size: 9pt, weight: "semibold", tracking: 0.08em, fill: navy)[#upper[Struktura i zespół autorski]]
      #v(0.5em)
      #grid(
        columns: (auto, 1fr),
        column-gutter: 12pt,
        row-gutter: 6pt,
        ..chapters-meta.map(item => (
          text(size: 9pt, weight: "semibold", fill: ink)[#item.num],
          text(size: 9pt, fill: muted)[
            #text(fill: ink)[#item.title] \
            #text(size: 8.5pt, style: "italic")[#item.authors]
          ],
        )).flatten(),
      )
      #v(2em)
    ]

    #line(length: 100%, stroke: 0.6pt + hairline)
    #v(0.4em)
    #text(size: 10pt, fill: ink)[#location-year]
  ]

  // --- SPIS TREŚCI (numeracja rzymska i, ii...) ---
  set page(
    paper: "a4",
    margin: (x: 24mm, top: 24mm, bottom: 23mm),
    numbering: "i",
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8.5pt, fill: muted)
        grid(
          columns: (1fr, auto),
          align: (left, right),
          emph[Bezpieczeństwo mórz i oceanów],
          [Spis treści],
        )
        v(-0.6em)
        line(length: 100%, stroke: 0.4pt + hairline)
      }
    },
    footer: context align(center, text(size: 8.8pt, fill: muted)[#counter(page).display("i")]),
  )

  counter(page).update(1)

  show outline.entry.where(level: 1): it => {
    v(0.75em, weak: true)
    strong(text(fill: ink)[#it])
  }
  show outline.entry.where(level: 2): it => {
    v(0.9em, weak: true)
    it
  }
  show outline.entry.where(level: 3): it => {
    v(0.62em, weak: true)
    text(size: 9.2pt, fill: muted)[#it]
  }

  outline(
    title: [
      #text(size: 16pt, weight: "bold", fill: ink)[Spis treści]
      #v(0.15em)
      #line(length: 100%, stroke: 0.8pt + navy)
      #v(0.3em)
    ],
    indent: 1.2em,
    depth: 3,
  )

  // --- TREŚĆ WŁAŚCIWA (numeracja arabska 1, 2, 3...) ---
  set page(
    paper: "a4",
    margin: (x: 24mm, top: 24mm, bottom: 23mm),
    numbering: "1",
    header: context {
      let pg = here().page()
      let is-chapter-start = query(heading.where(level: 1)).any(h => h.location().page() == pg)
      if not is-chapter-start {
        let prev-chs = query(heading.where(level: 1).before(here()))
        let ch-title = if prev-chs.len() > 0 {
          let h = prev-chs.last()
          if h.numbering != none {
            let num = counter(heading).at(h.location()).first()
            str(num) + ". " + h.body
          } else {
            h.body
          }
        } else {
          []
        }
        set text(size: 8.3pt, fill: muted)
        grid(
          columns: (1fr, auto),
          align: (left, right),
          emph[Bezpieczeństwo mórz i oceanów],
          [#ch-title],
        )
        v(-0.6em)
        line(length: 100%, stroke: 0.4pt + hairline)
      }
    },
    footer: context align(center, text(size: 9pt, fill: muted)[#counter(page).display("1")]),
  )

  counter(page).update(1)

  body
}

// ---------------------------------------------------------------------------
// Slajdy prezentacji (4:3) według wzorca Politechniki Gdańskiej
// ---------------------------------------------------------------------------

#let pg-navy = rgb("#003767")
#let pg-red = rgb("#E31B23")
#let pg-grey = rgb("#5B6168")
#let pg-tint = rgb("#EEF3F8")

#let deck(title: "", body) = {
  set document(title: title)
  set page(width: 254mm, height: 190.5mm, margin: 0mm)
  set text(font: ("Liberation Sans", "Arial", "DejaVu Sans"), size: 20pt, fill: pg-navy, lang: "pl", region: "PL", hyphenate: false)
  set par(leading: 0.5em, spacing: 0.8em, justify: false)
  set list(marker: text(fill: pg-red)[•], indent: 0pt, body-indent: 0.5em, spacing: 0.65em)
  show regex("\b([aiouwzAIOWUZ]) "): it => it.text.slice(0, -1) + sym.space.nobreak
  body
}

// Slajd otwierający całą prezentację
#let cover-slide(title, subtitle) = page(fill: pg-navy)[
  #set text(fill: white)
  #align(center + horizon)[
    #image("/assets/images/pg-logo-white.svg", height: 46mm)
    #v(10mm)
    #block(width: 82%, text(size: 25pt, weight: "bold")[#title])
    #v(4mm)
    #text(size: 14pt)[#subtitle]
  ]
]

// Slajd otwierający rozdział; ustawia też tytuł w nagłówku kolejnych slajdów
#let chapter-slide(number, title, authors) = {
  state("deck-chapter").update(title)
  page(fill: pg-navy)[
    #set text(fill: white)
    #align(center + horizon)[
      #image("/assets/images/pg-logo-white.svg", height: 34mm)
      #v(9mm)
      #block(width: 82%, text(size: 27pt, weight: "bold")[#number. #title])
      #v(5mm)
      #text(size: 14pt)[#authors]
    ]
  ]
}

#let end-slide() = page[
  #align(center + horizon, image("/assets/images/pg-logo.png", height: 75mm))
]

#let slide(title, author: none, source: none, body) = page(
  margin: (top: 46mm, bottom: 14mm, x: 14mm),
  background: {
    place(top + left, dx: 14mm, dy: 9mm, image("/assets/images/pg-logo-header.svg", height: 10mm))
    place(top + left, dx: 79mm, dy: 9mm, block(
      height: 10mm,
      align(horizon, text(size: 12pt, weight: "bold", fill: pg-navy, context state("deck-chapter").get())),
    ))
    place(top + left, dy: 27mm, block(
      width: 66%,
      height: 12.5mm,
      fill: pg-red,
      inset: (left: 14mm, right: 5mm),
      align(horizon, text(size: 16pt, weight: "bold", fill: white, title)),
    ))
  },
  footer: {
    set text(size: 8.5pt, fill: pg-grey)
    grid(
      columns: (1fr, auto),
      column-gutter: 8mm,
      {
        if author != none [Autor: #author]
        if author != none and source != none [ · ]
        if source != none [Źródła: #source]
      },
      context counter(page).display(),
    )
  },
  body,
)

#let stat(number, label, size: 30pt) = block(below: 1em)[
  #block(below: 0.6em, text(size: size, weight: "bold", fill: pg-red)[#number])
  #text(size: 0.85em)[#label]
]

#let card(title, body, dark: false, height: auto) = block(
  width: 100%,
  height: height,
  fill: if dark { pg-navy } else { pg-tint },
  radius: 2.5mm,
  inset: (x: 5mm, y: 4.5mm),
  {
    set text(size: 0.88em, fill: if dark { white } else { pg-navy })
    set list(marker: text(fill: if dark { white } else { pg-red })[•])
    block(below: 0.75em, text(size: 1.1em, weight: "bold", fill: if dark { white } else { pg-red })[#title])
    body
  },
)

#let cols(..args) = grid(
  columns: args.named().at("columns", default: args.pos().map(_ => 1fr)),
  column-gutter: args.named().at("gutter", default: 7mm),
  ..args.pos(),
)

#let lead(body) = block(below: 0.7em, text(size: 1.1em, weight: "bold", fill: pg-red)[#body])

#let framed(path, ..args) = box(stroke: 0.5pt + luma(190), image(path, ..args))

#let data-table(columns: auto, ..cells) = {
  set text(size: 0.8em)
  table(
    columns: columns,
    stroke: none,
    inset: (x: 3.5mm, y: 2.4mm),
    fill: (_, y) => if y == 0 { pg-navy } else if calc.odd(y) { pg-tint } else { white },
    ..cells,
  )
}

#let th(body) = text(fill: white, weight: "bold")[#body]
