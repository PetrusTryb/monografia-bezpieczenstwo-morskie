#import "../template.typ": *

#let img = "/assets/images/"

#chapter-slide(4, [Bezpieczeństwo Morza Bałtyckiego], [P. Trybisz, A. Iwicki, H. Wajda, A. Jakubowski])

// --- 4.1 ---
#let s = slide.with(author: [P. Trybisz])

#s([4.1 Morze półzamknięte i wrażliwe], source: [ilustracja wygenerowana przez AI])[
  #cols(columns: (1.35fr, 1fr))[
    #framed(img + "ch4-baltic-schematic.jpg", width: 100%)
    - Zanieczyszczenia kumulują się: eutrofizacja i strefy beztlenowe
    - Mętne wody i chmury utrudniają obserwację optyczną, stąd radar SAR
  ][
    #stat([52 m], [średniej głębokości], size: 28pt)
    #stat([25–30 lat], [trwa pełna wymiana wód], size: 28pt)
    #stat([85 mln], [ludzi mieszka w zlewni], size: 28pt)
  ]
]

#s([4.1 Infrastruktura krytyczna i żegluga])[
  #cols[
    #card([Infrastruktura na dnie], height: 84mm)[
      - Baltic Pipe: do 10 mld m³ rocznie
      - Terminal LNG w Świnoujściu: 8,3 mld m³
      - Kable energetyczne i światłowodowe
      - Morskie farmy wiatrowe
    ]
  ][
    #card([Żegluga], height: 84mm)[
      - Jedno z największych zagęszczeń ruchu na świecie
      - Wąskie gardła: Cieśniny Duńskie, Zatoka Fińska
      - Flota cieni: 632 statki objęte zakazem UE
    ]
  ]
  #v(2mm)
  #card([Skutek], dark: true)[
    Płytkie dno ułatwia budowę, ale też sabotaż: Nord Stream, Balticconnector, Estlink 2.
  ]
]

#s([4.1 Układ sił i zagrożenia środowiskowe])[
  #cols[
    #card([Zagrożenia hybrydowe], height: 118mm)[
      - Po akcesji Finlandii i Szwecji: „wewnętrzne morze NATO”
      - Obwód królewiecki: strefa antydostępowa
      - Zagłuszanie i fałszowanie sygnału GPS
      - Odpowiedź: Galileo PRS, uwierzytelnianie, R-Mode
    ]
  ][
    #card([Środowisko], height: 118mm)[
      - Dziesiątki tysięcy ton amunicji chemicznej na dnie
      - Korozja uwalnia iperyt i związki arsenu
      - Nielegalne zrzuty wód zaolejonych
      - CleanSeaNet: alert w 30 minut
    ]
  ]
]

// --- 4.2 ---
#let s = slide.with(author: [A. Jakubowski])

#s([4.2 Morski Oddział Straży Granicznej], source: [ilustracja wygenerowana przez AI])[
  #cols(columns: (1.2fr, 1fr))[
    #framed(img + "ch4-polish-institutions.jpg", width: 100%)
  ][
    #lead[Dane satelitarne]
    - Sentinel-1 (radar) i Sentinel-2 (optyka)
    - CleanSeaNet, EUROSUR
    - AIS i S-AIS
    - Galileo PRS: sygnał szyfrowany
  ]
  #v(1mm)
  #card([Własne sensory], dark: true)[
    Radary brzegowe i kamery termowizyjne (ZSRN), lotnictwo, jednostki pływające. Dane łączy system SWIBŻ.
  ]
]

#s([4.2 IMGW-PIB i Instytut Oceanologii PAN])[
  #cols[
    #card([IMGW-PIB: osłona hydrometeorologiczna], height: 120mm)[
      - Morskie Biuro Prognoz w Gdyni
      - Meteosat, Metop: niże, fronty, sztormy
      - Sentinel-1: codzienne mapy zlodzenia
      - Altimetria: wezbrania sztormowe
    ]
  ][
    #card([IO PAN: stan środowiska], height: 120mm)[
      - Główny ośrodek naukowy w Sopocie
      - Sentinel-2 i Sentinel-3: barwa morza
      - Zakwity sinic, chlorofil, przejrzystość wody
      - Pomiary ze statku _Oceania_
    ]
  ]
]

#s([4.2 Polska Agencja Kosmiczna i Sat4Envi])[
  #cols(columns: (1fr, 1.2fr))[
    #stat([2014], [rok powołania agencji POLSA], size: 34pt)
    - Nie monitoruje akwenu bezpośrednio
    - Koordynuje współpracę z ESA, Komisją Europejską i EUMETSAT
    - Szkoli urzędników i służby
  ][
    #card([Sat4Envi], height: 88mm)[
      - Krajowe repozytorium danych satelitarnych
      - Szybki dostęp administracji do danych Sentinel
      - Partnerzy: IMGW-PIB, CBK PAN, Cyfronet AGH
    ]
  ]
  #v(2mm)
  #card([Wspólne zaplecze], dark: true)[
    Wszystkie cztery instytucje korzystają z danych programu Copernicus.
  ]
]

// --- 4.3 ---
#let s = slide.with(author: [A. Iwicki])

#s([4.3 Optyka i radar: wykryj i zweryfikuj])[
  #cols[
    #card([Zobrazowania optyczne], height: 70mm)[
      - Zależą od słońca i pogody
      - Rozpoznają typ statku i ładunek
      - Odróżniają ropę od zakwitu sinic
    ]
  ][
    #card([Radar SAR], height: 70mm)[
      - Całą dobę, przez chmury
      - Trudniejszy w interpretacji
      - Spokojna woda wygląda jak ropa
    ]
  ]
  #v(2mm)
  #card([Model tip-and-cue], dark: true)[
    Radar skanuje duży obszar i wskazuje anomalię. Satelita optyczny wysokiej rozdzielczości ją weryfikuje.
  ]
  #v(1mm)
  Ślad torowy na obrazie radarowym zdradza nawet małą łódź, jej kurs i prędkość.
]

#s([4.3 Satelity: Sentinel i ICEYE])[
  #data-table(
    columns: (0.9fr, 0.8fr, 1fr, 1.6fr),
    th[Misja], th[Sensor], th[Rozdzielczość], th[Zastosowanie],
    [Sentinel-2], [optyczny], [do 10 m], [strefa brzegowa, porty, zakwity],
    [Sentinel-3], [optyczny], [barwa i temperatura morza], [dane dla systemu SatBałtyk],
    [Sentinel-1], [radar, pasmo C], [5 m × 20 m, pas 250 km], [statki, rozlewy, zlodzenie],
    [ICEYE], [radar, pasmo X], [poniżej 1 m], [wybrane cele, kilka razy na dobę],
  )
  #v(2mm)
  #cols[
    #card([Sentinel-1C i 1D], height: 45mm)[
      Mają anteny do odbioru AIS, co przyspiesza kojarzenie danych
    ]
  ][
    #card([ICEYE], height: 45mm)[
      Fińska konstelacja z istotnym udziałem polskiego sektora kosmicznego
    ]
  ]
]

#s([4.3 Platformy cyfrowe i zakłócenia GNSS])[
  #cols[
    #card([Digital Baltic], height: 108mm)[
      - Cyfrowy bliźniak morza
      - Łączy zobrazowania, AIS, pomiary i modele
      - Sieci neuronowe wykrywają statki i plamy olejowe
      - Wynik: alerty i warstwy mapowe dla centrów operacyjnych
    ]
  ][
    #card([Radar wobec fałszowania GPS], height: 108mm)[
      - Sfałszowany GPS: uczciwy statek nadaje błędną pozycję
      - Radar jest odporny na zakłócenia GNSS
      - Echo radarowe pokazuje, gdzie statek jest naprawdę
    ]
  ]
  #v(1mm)
  Na statku nawigację zapasową zapewnia naziemny system R-Mode (Rozewie, Dziwnów).
]

// --- 4.4 ---
#let s = slide.with(author: [H. Wajda])

#s([4.4 System SatBałtyk], source: [portal SatBałtyk])[
  #cols(columns: (1.35fr, 1fr))[
    #framed(img + "ch4-satbaltyk-portal.jpg", width: 100%)
    Algorytmy skalibrowane dla Bałtyku i modele numeryczne uzupełniają luki po chmurach.
  ][
    #stat([ponad 100], [parametrów morza w czasie zbliżonym do rzeczywistego], size: 28pt)
    #stat([48 h], [horyzont prognoz stanu morza], size: 28pt)
    - Dane: Sentinel-3, MODIS, VIIRS
    - Weryfikacja: statki, boje, stacje brzegowe
  ]
]

#s([4.4 Zdrowie, środowisko i żegluga])[
  #cols[
    #card([Zdrowie i ekologia], height: 113mm)[
      - Wykrywa i prognozuje zakwity toksycznych sinic
      - Służby mogą wcześniej zamknąć kąpieliska
      - Śledzi wody rzeczne z Wisły i Odry
      - Wskazuje anomalie: możliwe nielegalne zrzuty
    ]
  ][
    #card([Żegluga i nawigacja], height: 113mm)[
      - Prognozy falowania (model BaltWave)
      - Zasięg i grubość lodu
      - Prądy i spiętrzenia sztormowe
      - Okna pogodowe dla serwisu farm wiatrowych
    ]
  ]
]

#s([4.4 Reagowanie kryzysowe])[
  #cols(columns: (1fr, 1.2fr))[
    #lead[Podział ról]
    - Radar wykrywa statek lub plamę
    - SatBałtyk prognozuje, co stanie się dalej
    #stat([48 h], [prognoza dryfu rozlewu lub rozbitka], size: 34pt)
  ][
    #card([Zastosowania], height: 84mm)[
      - Rozstawienie zapór przed dotarciem plamy do brzegu
      - Zawężenie obszaru poszukiwań dla służby SAR
      - Ochrona najbardziej wrażliwych odcinków wybrzeża
    ]
  ]
  #v(2mm)
  #card([Wniosek], dark: true)[
    Otwarty portal łączy naukę z administracją: IMGW, Straż Graniczną, urzędy morskie i inspekcję sanitarną.
  ]
]
