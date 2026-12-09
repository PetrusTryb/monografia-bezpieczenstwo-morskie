#import "template.typ": *

#show: monograph.with(
  title: "Bezpieczeństwo mórz i oceanów z wykorzystaniem technologii kosmicznych i satelitarnych",
  subtitle: "Praca studentów specjalności Technologie geoinformatyczne i mobilne",
  institution: "Wykład monograficzny · Gdańsk 2026",
  location-year: "Gdańsk, 2026",
  chapters-meta: (
    (
      num: "Rozdział 1",
      title: "Rozwiązania związane z bezpieczeństwem Atlantyku",
      authors: "M. Góralczyk, A. Dybowski, A. Berkowska, A. Szydłowski",
    ),
    (
      num: "Rozdział 2",
      title: "Bezpieczeństwo szlaków transportu morskiego",
      authors: "K. Nasuta, F. Dawidowski, S. Nieradko, B. Krawisz",
    ),
    (
      num: "Rozdział 3",
      title: "Cieśnina Tajwańska oraz morza chińskie",
      authors: "H. Wołek, J. Czermański, W. Słomowicz",
    ),
    (
      num: "Rozdział 4",
      title: "Bezpieczeństwo Morza Bałtyckiego",
      authors: "P. Trybisz, A. Iwicki, H. Wajda, A. Jakubowski",
    ),
  ),
)

#include "chapters/01-atlantyk.typ"
#include "chapters/02-szlaki-morskie.typ"
#include "chapters/03-ciesnina-tajwanska.typ"
#include "chapters/04-morze-baltyckie.typ"
#include "chapters/05-akronimy.typ"

#heading(level: 1, numbering: none, outlined: true)[Bibliografia] <sec-bibliography>

#text(size: 9pt, style: "italic", fill: muted)[
  Dostęp do źródeł internetowych (o ile nie podano inaczej): grudzień 2026 r.
]
#v(0.5em)

#{
  set text(size: 8.8pt)
  set par(leading: 0.48em, spacing: 0.48em, justify: false)
  bibliography("references.yml", style: "ieee", title: none)
}
