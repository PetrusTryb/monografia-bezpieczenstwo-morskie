#import "../template.typ": *

#let img = "/assets/images/"

#chapter-slide(2, [Bezpieczeństwo szlaków transportu morskiego], [K. Nasuta, F. Dawidowski, S. Nieradko, B. Krawisz])

// --- 2.1 ---
#let s = slide.with(author: [K. Nasuta])

#s([2.1 Szlaki morskie i cieśniny], source: [UNCTAD, Komisja Europejska, IMO; mapa: opracowanie z użyciem AI])[
  #cols(columns: (1.7fr, 1fr))[
    #framed(img + "ch2-europe-routes.png", width: 100%)
    - Siedem wąskich przejść, blisko 200 systemów rozgraniczenia ruchu
    - Meldunki obowiązkowe i służby VTS z radarem i AIS
  ][
    #stat([ok. 80%], [światowego handlu towarami płynie morzem])
    #stat([ponad 400], [statków na dobę w Cieśninie Kaletańskiej])
    #stat([31 i 41 dni], [Shenzhen–Rotterdam: przez Suez i wokół Afryki])
  ]
]

#s([2.1 Porty i infrastruktura energetyczna], source: [zarządy portów, PEMA, Bank Światowy (CPPI 2025), ENISA; fot. Wikimedia Commons])[
  #cols(columns: (1fr, 1.1fr))[
    #grid(
      columns: (1fr, 1fr),
      gutter: 3mm,
      framed(img + "ch2-rotterdam-a.jpg", width: 100%),
      framed(img + "ch2-rotterdam-b.jpg", width: 100%),
    )
    #lead[Przeładunki w 2025~r.]
    - Rotterdam: 428,4 mln t
    - Antwerpia-Brugia: 266,5 mln t
    - Hamburg: 114,6 mln t
  ][
    #card([Pionierzy, nie liderzy], dark: true)[
      - Automatyzacja: Rotterdam 1993, Hamburg 2002
      - Sprawność: 333. i 239. miejsce na 400 portów
    ]
    #v(1mm)
    #card([Systemy portowe])[
      Cyfrowe prawo odbioru kontenera zamiast kodu PIN
    ]
    #v(1mm)
    #card([Energia])[
      Baltic Pipe i terminal LNG w Świnoujściu
    ]
  ]
]

#s([2.1 AIS: nadzór bez uwierzytelniania], source: [konwencja SOLAS, zalecenie ITU-R M.1371])[
  #cols(columns: (1.05fr, 1fr))[
    #data-table(
      columns: (1fr, 1.15fr),
      th[Parametr], th[Wartość],
      [Kanały], [161,975 i 162,025 MHz],
      [Modulacja], [GMSK, 9600 bit/s],
      [Dostęp do kanału], [SOTDMA, 2250 szczelin/min],
      [Moc nadajnika], [12,5 W],
      [Raport w ruchu], [co 2–10 s],
    )
    #v(1mm)
    Obowiązek: statki od 300 GT w żegludze międzynarodowej i wszystkie pasażerskie.
  ][
    #lead[Trzy ograniczenia]
    #card([1. Brak zabezpieczeń])[Komunikaty nie są szyfrowane ani uwierzytelniane]
    #v(1mm)
    #card([2. Zależność od GNSS])[Utrata sygnału odbiera pozycję i podstawę czasu]
    #v(1mm)
    #card([3. Odbiór z orbity])[Komunikaty z wielu obszarów nakładają się i giną]
  ]
]

// --- 2.2 ---
#let s = slide.with(author: [B. Krawisz])

#s([2.2 Radar SAR: strefa wojny i rozlewy], source: [Ambrey, ESA, JRC, EMSA; schemat: opracowanie z użyciem AI; zobrazowanie Sentinel-1])[
  #align(center, block(width: 80%, grid(
    columns: (1.255fr, 1.437fr),
    gutter: 3mm,
    framed(img + "ch2-sar-ais-spill-a.png", width: 100%),
    framed(img + "ch2-sar-ais-spill-b.jpg", width: 100%),
  )))
  #v(1mm)
  #cols(gutter: 5mm)[
    #card([Morze Czarne], height: 46mm)[Ponad 300 ataków na statki w 2026~r.]
  ][
    #card([Kojarzenie z AIS], height: 46mm)[Echo bez komunikatu: statek nie nadaje]
  ][
    #card([Rozlewy olejowe], height: 46mm)[Ciemna plama, alert w 30 minut]
  ]
]

#s([2.2 Ochrona infrastruktury podmorskiej], source: [NATO, JEF, fińska Straż Graniczna; schemat: opracowanie z użyciem AI])[
  #cols(columns: (1fr, 1.15fr))[
    #lead[Uszkodzenia na Bałtyku]
    #set text(size: 0.85em)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 4mm,
      row-gutter: 3.5mm,
      text(fill: pg-red, weight: "bold")[IX 2022], [Nord Stream 1 i 2],
      text(fill: pg-red, weight: "bold")[X 2023], [Balticconnector i kabel telekomunikacyjny],
      text(fill: pg-red, weight: "bold")[XI 2024], [kable BCS East-West Interlink i C-Lion 1],
      text(fill: pg-red, weight: "bold")[XII 2024], [Estlink 2 i cztery kable telekomunikacyjne],
    )
    #v(1mm)
    #card([Odpowiedź])[
      - Operacja _Baltic Sentry_ (NATO, 2025~r.)
      - Nordic Warden: ocena ryzyka statków
    ]
  ][
    #framed(img + "ch2-das-cable.png", width: 100%)
    #lead[Czujnik światłowodowy DAS]
    - Kabel działa jak ciąg mikrofonów
    - Zasięg kilkudziesięciu km
    - Błąd lokalizacji statku: 141~m
  ]
]

#s([2.2 Piractwo i małe łodzie], source: [IMB, IMO, EMSA, Frontex, Guardia Civil])[
  #cols[
    #stat([8 statków], [uprowadzonych przez piratów somalijskich, styczeń–wrzesień 2026~r.], size: 32pt)
    #card([Systemy na statku], height: 75mm)[
      - LRIT: pozycja co 6 godzin, dane do 1000 mil morskich od wybrzeża
      - SSAS: cichy alarm, który trafia tylko na ląd
    ]
  ][
    #stat([178 tys.], [nielegalnych przekroczeń granic UE w 2025~r., o 26% mniej], size: 32pt)
    #card([Wykrywanie łodzi bez AIS], height: 75mm)[
      - Eurosur: zobrazowania optyczne i radarowe, prognoza pozycji
      - SIVE w Hiszpanii: ponad 80 stacji z radarem i kamerą podczerwieni
    ]
  ]
]

// --- 2.3 ---
#let s = slide.with(author: [S. Nieradko])

#s([2.3 Zakłócenia GNSS], source: [IS-GPS-200, GLA, GPSPATRON i Uniwersytet Morski w Gdyni, Windward; wykres: obliczenia własne])[
  #align(center, block(width: 84%, grid(
    columns: (1.24fr, 1.734fr),
    gutter: 3mm,
    framed(img + "ch2-ecdis-jamming-a.jpg", width: 100%),
    framed(img + "ch2-ecdis-jamming-b.png", width: 100%),
  )))
  #v(1mm)
  #cols(gutter: 5mm)[
    #stat([+42 dB], [przewaga nadajnika 1 W z odległości 10 km], size: 24pt)
  ][
    #stat([ponad 4 doby], [fałszowania GPS na Zatoce Gdańskiej w miesiąc], size: 24pt)
  ][
    #stat([2694 statki], [zakłócone w 8 dni w Zatoce Perskiej, 2026~r.], size: 24pt)
  ]
]

#s([2.3 Fałszowanie AIS, cyberataki i VDES], source: [IMO (MSC 111), IALA, OFAC, Windward, Rada UE, Columbia SIPA])[
  #cols[
    #lead[Jak fałszuje się obraz ruchu]
    - Wyłączenie nadajnika
    - Cudzy numer MMSI lub fałszywa pozycja
    - Flota cieni: 632 statki z zakazem wstępu do portów UE
    #card([Cyberatak NotPetya, 2017 r.])[
      Maersk: 17 z 76 portów unieruchomionych, do 300 mln USD strat
    ]
  ][
    #card([VDES zamiast AIS], dark: true, height: 127mm)[
      #block(below: 0.6em, text(size: 30pt, weight: "bold")[1 stycznia 2028])
      - Uwierzytelnianie komunikatów AIS
      - Szybsza wymiana danych
      - Stacje naziemne i satelity
      - Dopuszczony, nie nakazany: wdrożenie stopniowe
    ]
  ]
]

#s([2.3 Odporność: Galileo a GPS], source: [Komisja Europejska, ESA, AFRL, IMO MSC.401(95), R-Mode Baltic])[
  #data-table(
    columns: (1fr, 1.5fr, 1.5fr),
    [], th[Galileo (UE)], th[GPS (USA)],
    [*Depesza nawigacyjna*], [OSNMA: operacyjna od lipca 2025~r.], [Chimera: eksperyment na satelicie NTS-3],
    [*Pomiar odległości*], [SAS: testy, pozycja mimo fałszowania (2026~r.)], [Chimera: ten sam eksperyment],
    [*Stan dla żeglugi*], [dostępne w odbiornikach], [brak usługi operacyjnej],
  )
  #v(2mm)
  #cols[
    #card([Odbiorniki wielosystemowe], height: 50mm)[
      Nie wystarczą, gdy pozostałe konstelacje są zagłuszane
    ]
  ][
    #card([R-Mode na Bałtyku], height: 50mm)[
      8 nadajników na ok. 800 km, w Polsce Rozewie i Dziwnów
    ]
  ]
]

// --- 2.4 ---
#let s = slide.with(author: [F. Dawidowski])

#s([2.4 Wspólny nadzór morski], source: [EMSA, Copernicus Maritime Surveillance, CISE; schemat: opracowanie z użyciem AI])[
  #align(center, framed(img + "ch2-surveillance-chain.png", width: 88%))
  #v(1mm)
  - Fuzja: jeden ślad każdego statku z AIS, LRIT, VMS i zobrazowań
  - Automatyczna analiza zachowań: powiadomienie w ok. 15 minut
]

#s([2.4 Obserwacja, wymiana danych, łączność], source: [EMSA, Komisja Europejska, Frontex, EUSPA])[
  #cols(gutter: 5mm)[
    #card([Obserwacja na żądanie], height: 95mm)[
      - Copernicus: radar i optyka
      - Drony mierzą emisję siarki ze statków
      - Heron 1 dla Frontexu
    ]
  ][
    #card([CISE], height: 95mm)[
      - Łączy systemy krajowe, nie zastępuje ich
      - Jeden adapter zamiast wielu połączeń
      - Operacyjne od 2024~r.
    ]
  ][
    #card([Łączność i ratownictwo], height: 95mm)[
      - Galileo RLS: potwierdzenie alarmu
      - GOVSATCOM od 2026~r.
      - IRIS²: 348 satelitów, usługi od 2030~r.
    ]
  ]
  #v(2mm)
  Alert nie jest dowodem naruszenia: wskazuje miejsce i czas do sprawdzenia innym sensorem.
]

#s([2.4 Wnioski: Europa a Stany Zjednoczone], source: [rozdział 1 monografii, Komisja Europejska, AFRL, IMO])[
  #cols[
    #card([Europa], height: 56mm)[
      - Agencje UE i służby wielu państw
      - Stąd wspólny nadzór morski i CISE
      - Uwierzytelnianie Galileo działa
    ]
  ][
    #card([Stany Zjednoczone], height: 56mm)[
      - Kilka instytucji jednego państwa
      - Te same klasy narzędzi
      - Uwierzytelnianie GPS: eksperyment
    ]
  ]
  #v(2mm)
  #card([Czekamy na VDES], dark: true)[
    Od 1 stycznia 2028~r. statki mogą zastąpić AIS systemem z uwierzytelnianiem. Do tego czasu obraz ruchu trzeba weryfikować niezależnymi sensorami.
  ]
  #v(1mm)
  Europa to nie tylko Galileo: Sentinel-1, usługi EMSA, GOVSATCOM, IRIS² i R-Mode.
]
