#import "../template.typ": *

#let img = "/assets/images/"

#chapter-slide(2, [Bezpieczeństwo szlaków transportu morskiego], [K. Nasuta, F. Dawidowski, S. Nieradko, B. Krawisz])

#slide([Plan prezentacji])[
  #v(4mm)
  #grid(
    columns: (1fr, 1fr),
    gutter: 7mm,
    card([2.1 Szlaki morskie i porty], height: 50mm)[
      Cieśniny, systemy portowe, infrastruktura energetyczna, AIS

      K. Nasuta
    ],
    card([2.2 Zagrożenia fizyczne], height: 50mm)[
      Strefa wojny, kable podmorskie, piractwo, małe łodzie, rozlewy

      B. Krawisz
    ],
    card([2.3 Zagrożenia cyfrowe], height: 50mm)[
      Zakłócenia GNSS, fałszowanie AIS, cyberataki, odporność

      S. Nieradko
    ],
    card([2.4 Odpowiedź Europy], height: 50mm)[
      Wspólny nadzór morski: fuzja danych, obserwacja, CISE, łączność

      F. Dawidowski
    ],
  )
]

// --- 2.1 ---

#slide([2.1.1 Szlaki i wąskie przejścia], source: [UNCTAD, Komisja Europejska, IMO; mapa: opracowanie z użyciem AI])[
  #cols(columns: (1.75fr, 1fr))[
    #framed(img + "ch2-europe-routes.png", width: 100%)
  ][
    #stat([ok. 80%], [wolumenu światowego handlu towarami płynie morzem])
    #stat([prawie 90%], [ładunków w handlu zewnętrznym UE])
    #stat([31 i 41 dni], [Shenzhen–Rotterdam: przez Suez i wokół Afryki])
  ]
  #v(1mm)
  Siedem przejść o ograniczonej szerokości. _Ever Given_ zablokował Kanał Sueski na sześć dni (marzec 2021~r.).
]

#slide([2.1.1 Nadzór ruchu w cieśninach], source: [rezolucje IMO MSC, Channel VTS, TSVTS])[
  #data-table(
    columns: (1.15fr, 1.2fr, 1.75fr),
    th[System i akwen], th[Kogo obejmuje], th[Ośrodki i wyposażenie],
    [CALDOVREP, Cieśnina Kaletańska], [statki od 300 GT], [Dover i Gris-Nez, radary pasma X],
    [BELTREP, Wielki Bełt], [od 50 GT lub 15 m wysokości], [służba Great Belt VTS],
    [GOFREP, Zatoka Fińska], [statki od 300 GT], [Helsinki, Tallinn, Petersburg],
    [GIBREP, Cieśnina Gibraltarska], [od 300 GT, ładunki niebezpieczne], [Tarifa i Tanger],
    [TSVTS, Bosfor i Dardanele], [meldunki SP1 i SP2], [2 ośrodki, 16 stacji z radarem i kamerami],
  )
  #v(2mm)
  - Systemy rozgraniczenia ruchu (TSS): pierwszy w 1967~r., dziś blisko 200
  - Cieśnina Kaletańska: ponad 400 statków handlowych na dobę
  - Zasięg stacji brzegowych kończy się kilkadziesiąt mil od brzegu
]

#slide([2.1.2 Porty i ich systemy informatyczne], source: [zarządy portów, ENISA, Portbase; fot. Wikimedia Commons])[
  #cols(columns: (1fr, 1fr))[
    #grid(
      columns: (1fr, 1fr),
      gutter: 3mm,
      framed(img + "ch2-rotterdam-a.jpg", width: 100%),
      framed(img + "ch2-rotterdam-b.jpg", width: 100%),
    )
    #v(1mm)
    #lead[Przeładunki w 2025~r.]
    - Rotterdam: 428,4 mln t
    - Antwerpia-Brugia: 266,5 mln t
    - Hamburg: 114,6 mln t
  ][
    #card([Dwa systemy])[
      - TOS: planuje pracę suwnic i placów
      - PCS: łączy armatorów, spedytorów, przewoźników i służby celne
    ]
    #v(1mm)
    #card([Podatność i odpowiedź])[
      - Dostęp firm zewnętrznych powiększa powierzchnię ataku
      - Zamiast kodu PIN: _Certified Pick up_ (Antwerpia) i _Secure Chain_ (Rotterdam)
    ]
  ]
]

#slide([2.1.2 Porty: pionierzy, nie liderzy], source: [PEMA, Bank Światowy i S&P Global (CPPI 2025)])[
  #cols(columns: (1fr, 1fr))[
    #lead[Pierwsze wdrożenia automatyzacji]
    #stat([1993], [terminal ECT Delta w Rotterdamie: bezzałogowe suwnice i pojazdy])
    #stat([2002], [terminal Altenwerder w Hamburgu])
  ][
    #lead[Ranking sprawności CPPI 2025]
    #data-table(
      columns: (auto, 1fr),
      th[Miejsce], th[Port (400 portów)],
      [1], [Fuzhou],
      [12], [Algeciras – jedyny z Europy w pierwszej 20],
      [239], [Hamburg],
      [333], [Rotterdam],
    )
  ]
  #v(2mm)
  #card([Co z tego wynika], dark: true)[
    Indeks mierzy czas pobytu statku w porcie, a nie poziom technologii. Porty europejskie nie są jednak wzorcem sprawności dla portów azjatyckich.
  ]
]

#slide([2.1.3 Morska infrastruktura energetyczna], source: [Gaz-System, Baltic Pipe Project])[
  #v(3mm)
  #cols[
    #card([Baltic Pipe], height: 76mm)[
      #stat([10 mld m³], [przepustowości rocznie])
      Uruchomiony w październiku 2022~r.
    ]
  ][
    #card([Terminal LNG w Świnoujściu], height: 76mm)[
      #stat([5 → 8,3 mld m³], [regazyfikacji rocznie])
      Rozbudowa od stycznia 2025~r.
    ]
  ]
  #v(4mm)
  Obie instalacje leżą na akwenie, na którym od 2022~r. dochodziło do uszkodzeń kabli i rurociągów.
]

#slide([2.1.4 AIS: nadzór bez uwierzytelniania], source: [konwencja SOLAS, zalecenie ITU-R M.1371])[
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
    Obowiązek: statki od 300 GT w żegludze międzynarodowej, towarowe od 500 GT w krajowej, wszystkie pasażerskie.
  ][
    #lead[Trzy ograniczenia]
    #v(1mm)
    #card([1. Brak zabezpieczeń])[Komunikaty nie są szyfrowane ani uwierzytelniane]
    #card([2. Zależność od GNSS])[Utrata sygnału odbiera pozycję i podstawę czasu]
    #card([3. Odbiór z orbity])[Komunikaty z wielu obszarów nakładają się i giną]
  ]
]

// --- 2.2 ---

#slide([2.2.1 Obserwacja strefy działań wojennych], source: [Ambrey, ESA, JRC; (a) opracowanie z użyciem AI, (b) Sentinel-1, październik 2018~r.])[
  #grid(
    columns: (1.255fr, 1.437fr),
    gutter: 3mm,
    framed(img + "ch2-sar-ais-spill-a.png", width: 100%),
    framed(img + "ch2-sar-ais-spill-b.jpg", width: 100%),
  )
  #v(1mm)
  #cols(gutter: 5mm)[
    #card([Morze Czarne])[Ponad 300 ataków w 2026~r.]
  ][
    #card([Sentinel-1])[Pasmo C, pas 250 km, 5 m × 20 m]
  ][
    #card([Kojarzenie z AIS])[Echo bez komunikatu: statek milczy]
  ]
]

#slide([2.2.2 Ochrona infrastruktury podmorskiej], source: [NATO, JEF, fińska Straż Graniczna; schemat: opracowanie z użyciem AI])[
  #cols(columns: (1fr, 1.15fr))[
    #lead[Uszkodzenia na Bałtyku]
    #set text(size: 16pt)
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
      - Operacja _Baltic Sentry_ (NATO, styczeń 2025~r.)
      - Nordic Warden: ocena ryzyka w 22 obszarach
    ]
  ][
    #framed(img + "ch2-das-cable.png", width: 100%)
    #lead[Czujnik światłowodowy DAS]
    - Kabel działa jak ciąg mikrofonów
    - Zasięg kilkudziesięciu km, rozdzielczość kilku metrów
    - Zeebrugge: średni błąd lokalizacji statku 141 m
  ]
]

#slide([2.2.3 Piractwo i systemy alarmowe], source: [IMB, IMO, EMSA])[
  #cols(columns: (1fr, 1.6fr))[
    #stat([8], [statków uprowadzonych przez piratów somalijskich, styczeń–wrzesień 2026~r.], size: 53pt)
    #stat([94%], [marynarzy wziętych w tym okresie jako zakładnicy], size: 53pt)
  ][
    #card([LRIT: śledzenie dalekiego zasięgu])[
      - Statki pasażerskie i towarowe od 300 GT
      - Identyfikator, pozycja i czas co 6 godzin
      - Państwo nadbrzeżne: dane do 1000 mil morskich od wybrzeża
      - Bandery UE: centrum EU LRIT CDC w agencji EMSA
    ]
    #v(1mm)
    #card([SSAS: statkowy system alarmowy])[
      - Co najmniej dwa punkty aktywacji, jeden na mostku
      - Alarm trafia na ląd, na statku nie jest sygnalizowany
    ]
  ]
]

#slide([2.2.4 Wykrywanie małych łodzi], source: [Frontex, Guardia Civil])[
  #cols(columns: (1fr, 1.6fr))[
    #stat([178 tys.], [nielegalnych przekroczeń granic zewnętrznych UE w 2025~r.], size: 48pt)
    #stat([−26%], [w porównaniu z rokiem 2024], size: 48pt)
  ][
    #card([Dlaczego to trudne])[
      - Łodzie nie mają AIS
      - Guma i drewno dają słabe echo radarowe
    ]
    #v(1mm)
    #card([Eurosur Fusion Services (Frontex)])[
      Zobrazowania optyczne i radarowe, automatyczne wykrywanie, prognoza pozycji i stanu morza
    ]
    #v(1mm)
    #card([SIVE (Hiszpania, od 2002~r.)])[
      Ponad 80 bezobsługowych stacji z radarem i kamerą podczerwieni, ponad 70% wybrzeża
    ]
  ]
]

#slide([2.2.5 Radarowa detekcja rozlewów olejowych], source: [EMSA (CleanSeaNet); zobrazowanie Sentinel-1, październik 2018~r.])[
  #cols(columns: (1.15fr, 1fr))[
    #framed(img + "ch2-sar-ais-spill-b.jpg", width: 100%)
    Olej wygładza powierzchnię morza, więc rozlew jest na zobrazowaniu ciemną plamą.
  ][
    #stat([30 min], [od zobrazowania do alertu w usłudze CleanSeaNet])
    #stat([ponad 3000], [zobrazowań analizowanych rocznie])
    #card([Ograniczenia i metody])[
      - Wiatr od ok. 1,5 m/s do 6–10 m/s
      - Klasyfikacja plam: sieci neuronowe (U-Net)
      - Plama zestawiana z ruchem statków
    ]
  ]
]

// --- 2.3 ---

#slide([2.3.1 Sygnał GNSS i mechanizmy zakłóceń], source: [IS-GPS-200, Galileo OS SIS ICD, GLA; (b) obliczenia: wolna przestrzeń, anteny izotropowe])[
  #grid(
    columns: (1.24fr, 1.734fr),
    gutter: 3mm,
    framed(img + "ch2-ecdis-jamming-a.jpg", width: 100%),
    framed(img + "ch2-ecdis-jamming-b.png", width: 100%),
  )
  #v(1mm)
  #cols(gutter: 5mm)[
    #stat([−158,5 dBW], [moc GPS L1 C/A przy Ziemi], size: 26pt)
  ][
    #stat([+42 dB], [przewaga nadajnika 1 W z 10 km], size: 26pt)
  ][
    #stat([3 mechanizmy], [zagłuszanie, fałszowanie, retransmisja], size: 26pt)
  ]
]

#slide([2.3.2 Wykrywanie i mapowanie zakłóceń], source: [GPSPATRON i Uniwersytet Morski w Gdyni, NATO Shipping Centre, Windward])[
  #cols(gutter: 5mm)[
    #stat([84 h], [zagłuszania w Gdyni, czerwiec–listopad 2024~r.], size: 43pt)
  ][
    #stat([4 doby], [fałszowania na Zatoce Gdańskiej w miesiąc, 2025~r.], size: 43pt)
  ][
    #stat([2694], [statki w 8 dni konfliktu w Zatoce Perskiej, 2026~r.], size: 43pt)
  ]
  #v(3mm)
  #cols[
    #card([Jak to wygląda], height: 61mm)[
      - Fałszowanie GPS przy zagłuszaniu GLONASS, Galileo i BeiDou
      - Pozycje statków na lotniskach i w głębi lądu
      - Na morzu do 15 dB więcej niż w porcie
    ]
  ][
    #card([Jak się to mapuje], height: 61mm)[
      - Skupiska błędnych pozycji w danych AIS
      - Lokalizacja nadajnika z niskiej orbity: różnica czasu i częstotliwości odbioru (T/FDOA)
    ]
  ]
]

#slide([2.3.3 Fałszowanie AIS i następca: VDES], source: [IMO (MSC 111), IALA, OFAC, Windward, Rada UE])[
  #cols(columns: (1fr, 1fr))[
    #lead[Jak fałszuje się obraz ruchu]
    - Wyłączenie nadajnika
    - Cudzy lub nieistniejący numer MMSI
    - Pozycja wytworzona poza odbiornikiem
    - Bandera bez prawa do niej
    #card([Flota cieni])[
      - 632 statki z zakazem wstępu do portów UE
      - 7 zbiornikowców: 90 dni fałszywego dryfu
    ]
  ][
    #card([VDES zamiast AIS], dark: true, height: 112mm)[
      #block(below: 0.6em, text(size: 34pt, weight: "bold")[1 stycznia 2028])
      - Uwierzytelnianie komunikatów AIS
      - Szybsza wymiana danych: statek–statek i statek–brzeg
      - Stacje naziemne i satelity
      - Dopuszczony, nie nakazany: wdrożenie stopniowe
    ]
  ]
]

#slide([2.3.4 Cyberbezpieczeństwo statków i portów], source: [Columbia SIPA, IMO, IACS, dyrektywa NIS 2])[
  #lead[NotPetya, czerwiec 2017~r. (Maersk)]
  #cols(gutter: 5mm)[
    #stat([17 z 76], [portów unieruchomionych], size: 30pt)
  ][
    #stat([10 dni], [odtwarzania 4000 serwerów i 45 000 stacji], size: 30pt)
  ][
    #stat([300 mln USD], [strat (górne oszacowanie)], size: 30pt)
  ]
  #v(3mm)
  #cols(gutter: 5mm)[
    #card([IMO MSC.428(98)], height: 54mm)[
      Ryzyko cybernetyczne w systemie zarządzania bezpieczeństwem od 2021~r.
    ]
  ][
    #card([IACS UR E26 i E27], height: 54mm)[
      Statki zakontraktowane od lipca 2024~r.; podział sieci na strefy
    ]
  ][
    #card([Dyrektywa NIS 2], height: 54mm)[
      Transport wodny jako sektor kluczowy w UE
    ]
  ]
]

#slide([2.3.5 Odporność: Galileo a GPS], source: [Komisja Europejska, ESA, AFRL, IMO MSC.401(95), R-Mode Baltic])[
  #data-table(
    columns: (1fr, 1.5fr, 1.5fr),
    [], th[Galileo (UE)], th[GPS (USA)],
    [*Depesza nawigacyjna*], [OSNMA – operacyjna od lipca 2025~r.], [Chimera – eksperyment na satelicie NTS-3],
    [*Pomiar odległości*], [SAS – testy, pozycja pod fałszowaniem (wrzesień 2026~r.)], [Chimera – ten sam eksperyment],
    [*Stan dla żeglugi*], [dostępne w odbiornikach], [brak usługi operacyjnej],
  )
  #v(2mm)
  #cols[
    #card([Odbiorniki wielosystemowe], height: 44mm)[
      Nie wystarczą, gdy pozostałe konstelacje są zagłuszane
    ]
  ][
    #card([R-Mode na Bałtyku], height: 44mm)[
      8 nadajników na ok. 800 km, w Polsce Rozewie i Dziwnów
    ]
  ]
]

// --- 2.4 ---

#slide([2.4 Wspólny nadzór morski], source: [EMSA, Copernicus Maritime Surveillance, CISE; schemat: opracowanie z użyciem AI])[
  #align(center, framed(img + "ch2-surveillance-chain.png", width: 94%))
  #v(1mm)
  #align(center, text(size: 0.85em)[*Dane → fuzja → analiza → alert → weryfikacja → wymiana między służbami*])
]

#slide([2.4.1 Fuzja danych i analiza zachowań], source: [EMSA (Integrated Maritime Services), dyrektywa 2002/59/WE])[
  #cols[
    #card([Fuzja danych: EMSA IMS], height: 68mm)[
      - Podstawa: system SafeSeaNet
      - AIS, LRIT, VMS i wykrycia satelitarne
      - Kojarzenie po numerach IMO i MMSI
      - Wynik: jeden ślad każdej jednostki
    ]
  ][
    #card([Automatyczna analiza: ABM], height: 68mm)[
      - Reguły użytkownika, od 2015~r.
      - Powiadomienie w ok. 15 minut
      - Dryf, spotkania na morzu, przeładunki STS, zanik raportów
    ]
  ]
  #v(3mm)
  #card([Ograniczenie], dark: true)[
    Alert nie jest dowodem naruszenia. Wskazuje miejsce i czas do sprawdzenia innym sensorem.
  ]
]

#slide([2.4.2 Obserwacja na żądanie], source: [EMSA, Komisja Europejska, Frontex])[
  #cols[
    #card([Copernicus Maritime Surveillance], height: 76mm)[
      - Radar: niezależny od pogody
      - Optyka VHR: rozpoznanie typu jednostki
      - Raport: pozycja, pewność 1–100%, wymiary statku
      - Na wniosek, w terminie przelotu satelity
    ]
  ][
    #card([Bezzałogowe statki powietrzne], height: 76mm)[
      - Wielogodzinny dozór wskazanego obszaru
      - S-100 nad Morzem Północnym: pomiar siarki i azotu w spalinach statków
      - Heron 1 (Frontex): Malta i Kreta
    ]
  ]
  #v(3mm)
  #cols(gutter: 5mm)[
    #stat([ponad 430 h], [lotów drona S-100 od 2020~r.], size: 29pt)
  ][
    #stat([375 statków], [z pomiarem emisji], size: 29pt)
  ][
    #stat([10 000 h], [lotów Herona z Malty], size: 29pt)
  ]
]

#slide([2.4.3 Wymiana danych: środowisko CISE], source: [EMSA, Komisja Europejska])[
  #cols(columns: (1fr, 1.25fr))[
    #lead[Problem]
    Dane zbierają administracje morskie, straże graniczne, służby rybackie, celne, ochrony środowiska i marynarki wojenne. Każda ma własny system.

    #stat([2024], [początek fazy operacyjnej po okresie przejściowym 2019–2023], size: 43pt)
  ][
    #card([Jak działa CISE])[
      - Nie zastępuje systemów krajowych, tylko je łączy
      - Architektura zdecentralizowana: dane płyną bezpośrednio między uczestnikami
      - Węzeł: wspólne oprogramowanie, zarządzane samodzielnie
      - Adapter: tłumaczy format krajowy na standardowy
    ]
    #v(1mm)
    #card([Efekt], dark: true)[
      Jedno tłumaczenie formatu zamiast osobnego połączenia z każdym partnerem
    ]
  ]
]

#slide([2.4.4 Łączność satelitarna i ratownictwo], source: [Komisja Europejska (DG DEFIS), EUSPA, Cospas-Sarsat])[
  #cols(gutter: 5mm)[
    #card([Galileo RLS], height: 93mm)[
      #stat([do 30 min], [potwierdzenie odebrania alarmu, zwykle kilka minut], size: 29pt)
      Operacyjna od stycznia 2020~r.
    ]
  ][
    #card([GOVSATCOM], height: 93mm)[
      #stat([I 2026], [start usług, m.in. dla Frontexu], size: 29pt)
      Łączy zasoby rządowe i wojskowe państw członkowskich
    ]
  ][
    #card([IRIS²], height: 93mm)[
      #stat([348], [satelitów: 330 LEO i 18 MEO], size: 29pt)
      Starty od 2029~r., usługi od 2030~r.
    ]
  ]
  #v(3mm)
  Rozbitek wie, że alarm odebrano. Jednostki służb dostają szyfrowane łącze poza zasięgiem sieci naziemnych.
]

#slide([2.4.5 Wnioski: Europa a Stany Zjednoczone], source: [rozdział 1 monografii, Komisja Europejska, AFRL])[
  #cols[
    #card([Europa], height: 63mm)[
      - Agencje UE i służby wielu państw
      - Stąd potrzeba wymiany danych (CISE)
      - Uwierzytelnianie Galileo działa operacyjnie
    ]
  ][
    #card([Stany Zjednoczone], height: 63mm)[
      - Kilka instytucji jednego państwa
      - M.in. Straż Przybrzeżna, NGA, NOAA
      - Uwierzytelnianie GPS na etapie eksperymentu
    ]
  ]
  #v(3mm)
  #card([Europa to nie tylko Galileo], dark: true)[
    Sentinel-1, usługi EMSA, CISE, GOVSATCOM, IRIS² i pole testowe R-Mode
  ]
  #v(1mm)
  Te same klasy narzędzi po obu stronach Atlantyku, inna organizacja nadzoru.
]

#slide([Podsumowanie])[
  #v(2mm)
  #let point(n, title, body) = grid(
    columns: (13mm, 1fr),
    column-gutter: 5mm,
    align: horizon,
    circle(radius: 7mm, fill: pg-red, align(center + horizon, text(fill: white, weight: "bold", size: 20pt)[#n])),
    [
      #text(size: 17pt, weight: "bold", fill: pg-red)[#title] \
      #text(size: 17pt)[#body]
    ],
  )
  #point(1, [AIS bez uwierzytelniania], [Obraz ruchu trzeba weryfikować radarem, optyką, dronami i czujnikami DAS])
  #v(7mm)
  #point(2, [Czekamy na VDES], [Od 1 stycznia 2028~r. może zastąpić AIS i uwierzytelniać komunikaty])
  #v(7mm)
  #point(3, [Satelita nie patrzy stale], [Ciągły nadzór dają sensory stałe, orbita służy do weryfikacji alertów])
  #v(7mm)
  #point(4, [Dane trzeba łączyć], [Wspólny nadzór morski działa tylko wtedy, gdy służby udostępniają informacje])
]
