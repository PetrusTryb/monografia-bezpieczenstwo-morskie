#import "../template.typ": *

#let img = "/assets/images/"

#chapter-slide(1, [Rozwiązania związane z bezpieczeństwem Atlantyku], [M. Góralczyk, A. Dybowski, A. Berkowska, A. Szydłowski])

// --- Wprowadzenie ---
#slide([Wprowadzenie], author: [A. Szydłowski])[
  #cols[
    #card([1.1 Problematyka Atlantyku], height: 44mm)[
      - Znaczenie gospodarcze oceanu
      - Zagrożenia i instytucje
    ]
  ][
    #card([1.2 Stosowane technologie], height: 44mm)[
      - Śledzenie statków i teledetekcja
      - Łączność, nawigacja, fuzja danych i AI
    ]
  ]
  #v(1mm)
  #cols[
    #card([1.3 Rozwiązania amerykańskie], height: 44mm)[
      - US Coast Guard, NGA
      - JIATF South, NOAA
    ]
  ][
    #card([1.4 Rozwiązania europejskie], height: 44mm)[
      - EMSA, Frontex, MAOC-N
      - NATO i kable podmorskie
    ]
  ]
  #v(1mm)
  Jak satelity pomagają nadzorować ocean zbyt duży dla jednego państwa?
]

// --- 1.1 ---
#let s = slide.with(author: [A. Dybowski])

#s([1.1 Znaczenie Oceanu Atlantyckiego], source: [Encyclopaedia Britannica])[
  #cols(gutter: 5mm)[
    #card([Rybołówstwo], height: 88mm)[
      - Ponad połowa światowych łowisk
      - Udział w połowach maleje od dziesięcioleci
      - Skutek dekad nadmiernych połowów
    ]
  ][
    #card([Surowce], height: 88mm)[
      - Ropa i gaz: USA, Wielka Brytania, Norwegia
      - Sól morska, piasek, żwir
      - Złoża na dnie wciąż niewykorzystane
    ]
  ][
    #card([Handel], height: 88mm)[
      - Państwa nadatlantyckie: większość światowego PKB
      - Na północ: plony i surowce
      - Na południe: wyroby przemysłowe
    ]
  ]
  #v(2mm)
  Drugi największy ocean świata łączy Europę, Afrykę i obie Ameryki.
]

#s([1.1 Zagrożenia], source: [CIDOB])[
  #card([Przemyt narkotyków])[
    - Kokaina z Ameryki Południowej płynie do Europy i Ameryki Północnej
    - Zyski finansują inne rodzaje przestępczości i korupcję urzędników
  ]
  #v(1mm)
  #card([Piractwo])[
    - Dotyka zwłaszcza państwa Afryki zależne od eksportu drogą morską
    - Skutki: utrata dochodów, niestabilność polityczna
  ]
  #v(1mm)
  #card([Infrastruktura krytyczna], dark: true)[
    - Kable telekomunikacyjne między Europą a Ameryką Północną
    - Cel działań hybrydowych, sabotażu i terroryzmu
  ]
]

#s([1.1 Instytucje], source: [NATO, EMSA, OSPAR, IMO])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 6mm,
    card([MARCOM (NATO)], height: 59mm)[
      Dowództwo sił morskich: patrole, ćwiczenia, ochrona handlu i infrastruktury podmorskiej
    ],
    card([EMSA (UE)], height: 59mm)[
      Standardy, kontrole i śledzenie statków, reagowanie na incydenty na morzu
    ],
    card([OSPAR], height: 59mm)[
      Konwencja o ochronie środowiska północno-wschodniego Atlantyku
    ],
    card([IMO (ONZ)], height: 59mm)[
      Tworzy standardy bezpieczeństwa żeglugi, sama nie działa na morzu
    ],
  )
]

// --- 1.2 ---
#let s = slide.with(author: [A. Berkowska])

#s([1.2 Systemy śledzenia i teledetekcja], source: [ESA])[
  #cols(columns: (1fr, 1.15fr))[
    #framed(img + "ch1-sat-ais.jpg", width: 100%)
  ][
    #card([Śledzenie statków])[
      - S-AIS: odbiór AIS przez satelity LEO
      - LRIT: raporty dla administracji morskich
      - VMS: nadzór nad statkami rybackimi
    ]
    #v(1mm)
    #card([Obserwacja Ziemi])[
      - SAR: działa w nocy i przez chmury, wykrywa statki bez AIS
      - Optyka VHR: rozpoznaje typ jednostki
    ]
  ]
]

#s([1.2 Wywiad radiowy, nawigacja, łączność], source: [ESA, Cospas-Sarsat])[
  #cols(columns: (1.1fr, 1fr))[
    #card([Wywiad radioelektroniczny (RF)])[
      Statek bez AIS nadal używa radaru i radia. Satelity lokalizują te emisje.
    ]
    #v(1mm)
    #card([Nawigacja GNSS])[
      GPS i Galileo: pozycja i czas. Odbiorniki wielosystemowe są odporniejsze na zakłócenia.
    ]
    #v(1mm)
    #card([Łączność SATCOM])[
      GEO: szerokie pokrycie. LEO: małe opóźnienia, zasięg na północy.
    ]
  ][
    #framed(img + "ch1-maritime-surveillance.jpg", width: 100%)
    #v(1mm)
    #card([Cospas-Sarsat], dark: true)[
      Sygnał alarmowy 406 MHz z radiopławy trafia do centrum ratownictwa
    ]
  ]
]

#s([1.2 Fuzja danych i sztuczna inteligencja])[
  #cols(columns: (1fr, 1.1fr))[
    #lead[Jak działa fuzja]
    - Codziennie terabajty danych z wielu sensorów
    - Echo radarowe porównuje się z sygnałem AIS
    - Brak sygnału: statek oznaczony jako podejrzany
    - System zleca zdjęcie optyczne lub pomiar radiowy
  ][
    #card([Anomalie wykrywane automatycznie], height: 108mm)[
      - Wyłączenie AIS przed wejściem na obszar objęty ograniczeniami
      - Spotkanie dwóch jednostek na pełnym oceanie (przeładunek)
      - Wolny ruch lub kotwiczenie nad kablami i rurociągami
    ]
  ]
]

// --- 1.3 ---
#let s = slide.with(author: [M. Góralczyk])

#s([1.3 US Coast Guard], source: [USCG; ilustracja wygenerowana przez AI])[
  #cols(columns: (1.15fr, 1fr))[
    #framed(img + "ch1-uscg.jpg", width: 100%)
  ][
    #lead[Zadania]
    - Nadzór ruchu statków
    - Poszukiwanie i ratownictwo
    - Zwalczanie przemytu i nielegalnych połowów
    #lead[Narzędzia satelitarne]
    - AIS odbierany z orbity LEO
    - Łączność satelitarna
    - Cospas-Sarsat
  ]
  #v(1mm)
  #stat([411], [akcji ratunkowych wspartych przez system Sarsat w 2024~r.], size: 30pt)
]

#s([1.3 NGA i JIATF South], source: [NGA, JIATF South])[
  #cols[
    #card([NGA: wywiad geoprzestrzenny], height: 127mm)[
      - Analiza zdjęć optycznych i radarowych SAR
      - Dane rządowe i komercyjne
      - Cyfrowe mapy nawigacyjne: dno, przeszkody, szlaki, porty
      - Wsparcie służb w wykrywaniu nielegalnej działalności
    ]
  ][
    #card([JIATF South: przemyt narkotyków], height: 127mm)[
      - Siedziba: Key West na Florydzie
      - Karaiby, Zatoka Meksykańska, wschodni Pacyfik
      - Łączy radary, samoloty, okręty, AIS i zobrazowania satelitarne
      - Koordynuje, zatrzymują inne służby
    ]
  ]
]

#s([1.3 NOAA: monitoring statków rybackich], source: [NOAA Fisheries])[
  #cols(gutter: 5mm)[
    #stat([ponad 4000], [monitorowanych jednostek rybackich], size: 28pt)
  ][
    #stat([co godzinę], [standardowy raport pozycji], size: 28pt)
  ][
    #stat([24/7], [praca centrów monitorowania], size: 28pt)
  ]
  #v(2mm)
  #cols[
    #card([Jak działa VMS], height: 66mm)[
      - Urządzenie na pokładzie wyznacza pozycję z GNSS
      - Dane płyną łączem satelitarnym do NOAA
    ]
  ][
    #card([Po co], height: 66mm)[
      - Kontrola obszarów zamkniętych dla połowów
      - Kierowanie patroli tam, gdzie ryzyko jest największe
    ]
  ]
]

// --- 1.4 ---
#let s = slide.with(author: [A. Szydłowski])

#s([1.4 EMSA i system CleanSeaNet], source: [EMSA, Komisja Europejska; schemat: opracowanie z użyciem AI])[
  #framed(img + "ch1-emsa-timeline.png", width: 100%)
  #v(1mm)
  #cols(gutter: 5mm)[
    #stat([ponad 1 mld €], [kosztów sprzątania po katastrofach _Erika_ i _Prestige_], size: 24pt)
  ][
    #stat([od 2007 r.], [satelitarne wykrywanie wycieków ropy], size: 24pt)
  ][
    #stat([ponad 3000], [zobrazowań radarowych rocznie], size: 24pt)
  ]
  Plama ropy jest na obrazie radarowym ciemna. Alert trafia do państwa nadbrzeżnego, które wysyła samolot lub statek.
]

#s([1.4 Frontex i szlak kanaryjski], source: [Frontex, Caminando Fronteras; mapa: opracowanie z użyciem AI])[
  #cols(columns: (1fr, 1.2fr))[
    #framed(img + "ch1-atlantic-threats-map.png", width: 100%)
  ][
    #cols(gutter: 4mm)[
      #stat([46 843], [osoby dotarły na Wyspy Kanaryjskie w 2024~r.], size: 26pt)
    ][
      #stat([−62%], [w 2025~r., do 17 788 osób], size: 26pt)
    ]
    #card([Co widzą satelity])[
      - Plaże w krajach wyjazdu: przygotowane łodzie
      - Statki: SAR wykrywa, optyka rozpoznaje
      - Anomalie: zmiana kursu, wyłączony nadajnik
    ]
  ]
  #v(1mm)
  Łodzie nie mają AIS. Satelity nie zatrzymują migracji, ale pomagają szybciej ratować ludzi.
]

#s([1.4 Przemyt narkotyków i kable podmorskie], source: [MAOC-N, EMSA, NATO; schemat: opracowanie z użyciem AI])[
  #framed(img + "ch1-maocn-flow.png", width: 100%)
  #v(1mm)
  #cols[
    #card([MAOC-N (Lizbona, od 2007 r.)], height: 70mm)[
      - Analizuje i koordynuje, nie ma własnych okrętów
      - 2023~r.: 80 z 419 ton kokainy przejętych w UE
      - 2017~r.: SAR pomógł znaleźć statek z 2,4 t
    ]
  ][
    #card([NATO i kable podmorskie], height: 70mm)[
      - Centrum w Northwood od maja 2024~r.
      - AIS i SAR: statki stojące nad trasą kabla
      - Sygnał do wysłania okrętu lub samolotu
    ]
  ]
]

// --- Podsumowanie ---
#slide([Podsumowanie rozdziału 1], author: [A. Szydłowski], source: [rozdział 1 monografii])[
  #cols[
    #card([Co już działa], height: 74mm)[
      - Śledzenie statków: S-AIS, LRIT, VMS
      - SAR i optyka: statki bez AIS
      - Cospas-Sarsat i łączność satelitarna
      - Nowości: Sentinel-1C i 1D, AI, IRIS²
    ]
  ][
    #card([Kierunki rozwoju], height: 74mm)[
      - Wymiana danych między służbami (CISE)
      - Współpraca UE, NATO i USA
      - Ochrona kabli: satelity i czujniki podwodne
      - Współpraca z Afryką Zachodnią
      - Odporność nawigacji na zakłócenia
    ]
  ]
  #v(2mm)
  #card([Wniosek], dark: true)[
    Atlantyk jest zbyt duży, aby jedno państwo kontrolowało go samodzielnie. Jego bezpieczeństwo zależy od wspólnego nadzoru morskiego państw po obu stronach oceanu.
  ]
]
