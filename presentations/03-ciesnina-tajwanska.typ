#import "../template.typ": *

#let img = "/assets/images/"

#chapter-slide(3, [Cieśnina Tajwańska oraz morza chińskie], [H. Wołek, J. Czermański, W. Słomowicz])

// --- 3.1 ---
#let s = slide.with(author: [W. Słomowicz])

#s([3.1 Kluczowa arteria światowego handlu], source: [mapa: opracowanie z użyciem AI])[
  #cols(columns: (1.3fr, 1fr))[
    #framed(img + "ch3-taiwan-strait-map.jpg", width: 100%)
  ][
    - Łączy Morze Południowochińskie ze Wschodniochińskim
    - Kontenery, surowce energetyczne, elektronika
    - Tajwan: kluczowy dostawca półprzewodników
  ]
  #v(1mm)
  #card([Dlaczego to ważne], dark: true)[
    Blokada lub incydent zbrojny wywołałyby efekt domina w światowym przemyśle i handlu.
  ]
]

#s([3.1 Spory terytorialne i szara strefa])[
  #cols[
    #card([Morze Południowochińskie], height: 66mm)[
      - Linia dziewięciu kresek obejmuje większość akwenu
      - Roszczenia Filipin, Wietnamu, Malezji i Brunei
    ]
  ][
    #card([Morze Wschodniochińskie], height: 66mm)[
      - Spór o wyspy Senkaku/Diaoyu
      - Delimitacja stref morskich i powietrznych
    ]
  ]
  #v(2mm)
  #card([Szara strefa: działania poniżej progu wojny], dark: true)[
    - Sztuczne wyspy, porty i pasy startowe na rafach
    - Blokowanie dostaw, manewry wokół spornych ławic
  ]
  #v(1mm)
  Dokumentowanie zmian wymaga wieloletnich serii obrazów satelitarnych.
]

#s([3.1 Nielegalne połowy i morska milicja])[
  #cols[
    #lead[Połowy IUU]
    - Jedne z najbardziej eksploatowanych łowisk świata
    - Wyżywienie setek milionów ludzi
    - Floty wchodzą na wody sporne
  ][
    #card([Morska milicja], height: 74mm)[
      - Formalnie cywilne kutry rybackie
      - Wzmocnione kadłuby, łączność, wsparcie państwa
      - Kotwiczenie na rafach, blokady, rozpoznanie
    ]
  ]
  #v(2mm)
  #card([Wniosek], dark: true)[
    Dobrowolne raportowanie pozycji zawodzi. Potrzebne są radar, teledetekcja i fuzja danych.
  ]
]

// --- 3.2 ---
#let s = slide.with(author: [J. Czermański])

#s([3.2 S-AIS i ciemna flota], source: [ilustracja wygenerowana przez AI])[
  #align(center, framed(img + "ch3-sais-spoofing.jpg", width: 56%))
  #v(1mm)
  #cols(gutter: 5mm)[
    #card([S-AIS], height: 44mm)[Odbiór AIS z orbity, daleko od brzegu]
  ][
    #card([Ciemna flota], height: 44mm)[Statki z wyłączonym nadajnikiem]
  ][
    #card([Fałszowanie], height: 44mm)[Podrobiona pozycja ukrywa trasę]
  ]
]

#s([3.2 Teledetekcja optyczna i radarowa])[
  #cols[
    #card([Optyka VHR (0,3–3 m)], height: 104mm)[
      - Rozpoznaje typ statku i ładunek
      - Dokumentuje budowę sztucznych wysp
      - Nie działa w nocy ani przez chmury
      - Klimat monsunowy: częste zachmurzenie i tajfuny
    ]
  ][
    #card([Radar SAR], height: 104mm)[
      - Działa całą dobę, w każdą pogodę
      - Metalowy kadłub: jasny punkt na ciemnej wodzie
      - Ślad torowy zdradza kurs i prędkość
      - Słabo wykrywa małe łodzie z drewna i laminatu
    ]
  ]
]

#s([3.2 Zwiad radiowy i fuzja danych])[
  #data-table(
    columns: (0.8fr, 1fr, 0.9fr, 1.5fr),
    th[Sensor], th[Detekcja], th[Chmury i noc], th[Zastosowanie],
    [S-AIS], [kooperacyjna], [działa], [śledzenie legalnej żeglugi],
    [Optyka VHR], [pasywna], [nie działa], [klasyfikacja statków, sztuczne wyspy],
    [Radar SAR], [aktywna], [działa], [detekcja całodobowa, plamy olejowe],
    [RF / SIGINT], [pasywna], [działa], [wskazywanie celów, floty IUU],
  )
  #v(2mm)
  #card([Model kaskadowy (tipping and cueing)], dark: true)[
    S-AIS i zwiad radiowy wykrywają anomalię na dużym obszarze. Radar potwierdza obecność statku, a zdjęcie optyczne go identyfikuje.
  ]
  #v(1mm)
  Statek bez AIS nadal używa radaru i radia, więc można go namierzyć.
]

// --- 3.3 ---
#let s = slide.with(author: [H. Wołek])

#s([3.3 Satelitarne śledzenie tajfunów], source: [ilustracja wygenerowana przez AI])[
  #cols(columns: (1.25fr, 1fr))[
    #framed(img + "ch3-typhoon-monitoring.jpg", width: 100%)
  ][
    #card([Satelity geostacjonarne])[
      GOES, Himawari, Meteosat: obraz co kilka–kilkanaście minut, tor i oko cyklonu
    ]
    #v(1mm)
    #card([Satelity polarne])[
      JPSS, Metop: radiometry mikrofalowe widzą przez chmury, pomiar wiatru i opadów
    ]
  ]
  #v(1mm)
  Cyklony powstają nad oceanem, gdzie brakuje stacji naziemnych. Lepsze prognozy toru to trafniejsze ewakuacje.
]

#s([3.3 Wycieki ropy i rafy koralowe], source: [EMSA, NOAA Coral Reef Watch])[
  #cols[
    #card([Wycieki ropy], height: 104mm)[
      - Ropa tłumi fale, więc plama jest na obrazie SAR ciemna
      - Sentinel-1, RADARSAT, COSMO-SkyMed
      - Fałszywe alarmy: cisza wiatrowa, błony biologiczne
      - Potwierdzenie z samolotu lub statku
    ]
  ][
    #card([Rafy koralowe], height: 104mm)[
      - Radar nie przenika w głąb wody
      - Blaknięcie ocenia się z optyki i temperatury morza
      - SAR wychwytuje zagrożenia: wycieki, ruch statków, nielegalne połowy
    ]
  ]
  #v(1mm)
  W tropikach chmury często uniemożliwiają obserwacje optyczne.
]

#s([3.3 Ochrona kabli podmorskich])[
  #cols(columns: (1fr, 1.25fr))[
    #stat([ponad 100], [awarii kabli rocznie na świecie], size: 34pt)
    - Większość powodują kotwice i sprzęt rybacki
    - Rośnie obawa przed sabotażem
    - Naprawa może trwać kilka tygodni
  ][
    #card([Jak się je chroni], height: 113mm)[
      - Zakopywanie w dnie i pancerz stalowy
      - Strefy z zakazem kotwiczenia i trałowania
      - Czujnik DAS: światłowód wykrywa kotwicę
      - Wiele niezależnych tras
      - AIS i satelity: statki bez nadajnika
    ]
  ]
]
