#import "../template.typ": *

= Bezpieczeństwo szlaków transportu morskiego <ch-2>
#chapter-authors[K. Nasuta, F. Dawidowski, S. Nieradko, B. Krawisz]

== Europejskie szlaki morskie i porty <sec-2-1>
#section-author[K. Nasuta]

Według Konferencji Narodów Zjednoczonych ds. Handlu i Rozwoju (UNCTAD) drogą morską przewozi się około 80% wolumenu międzynarodowego handlu towarami @ref-01, a według Komisji Europejskiej prawie 90% ładunków w handlu zewnętrznym Unii Europejskiej (UE) @ref-02. Ruch ten skupia się w kilku cieśninach i portach. W podrozdziale opisano systemy, którymi nadzoruje się żeglugę na podejściach do Europy, systemy informatyczne największych portów oraz system automatycznej identyfikacji statków (AIS), z którego korzystają rozwiązania omawiane w dalszych podrozdziałach.

=== Nadzór ruchu w cieśninach <sec-2-1-1>

Szlaki łączące porty europejskie z Azją i Ameryką prowadzą przez siedem przejść o ograniczonej szerokości, pokazanych na #link(<fig-2-1>)[rys. 2.1]. Kontenerowiec _Ever Given_, który w marcu 2021~r. osiadł na mieliźnie w Kanale Sueskim, zablokował go na sześć dni @ref-03. Rejs z Shenzhen do Rotterdamu przez Kanał Sueski ma około 10~000 mil morskich i trwa 31 dni, a wokół Przylądka Dobrej Nadziei 13~000 mil morskich i 41 dni @ref-04.

#figure(
  box(stroke: 0.4pt + hairline, inset: 2pt, image("../assets/images/ch2-europe-routes.png", width: 92%)),
  caption: [Główne szlaki żeglugowe wokół Europy oraz przejścia objęte systemami nadzoru ruchu. Źródło: opracowanie z użyciem AI (Claude Fable 5.2) na podstawie @ref-05 @ref-06 @ref-07 @ref-08 @ref-09 @ref-10.],
) <fig-2-1>

W cieśninach ruch porządkują systemy rozgraniczenia ruchu (TSS), w których statki płynące w przeciwnych kierunkach korzystają z osobnych torów. Pierwszy taki system wprowadzono w 1967~r. w Cieśninie Kaletańskiej, a Międzynarodowa Organizacja Morska (IMO) przyjęła ich dotąd blisko 200 @ref-11. Uzupełniają je obowiązkowe systemy meldunkowe, ustanawiane rezolucjami Komitetu Bezpieczeństwa na Morzu (MSC) tej organizacji, oraz służby kontroli ruchu statków (VTS), które śledzą jednostki radarem i odbiornikami AIS. W Cieśninie Kaletańskiej, przez którą przepływa ponad 400 statków handlowych na dobę, wspólną służbę Channel VTS prowadzą ośrodki w Dover i na przylądku Gris-Nez @ref-12. Rezolucja ustanawiająca tamtejszy system CALDOVREP opisuje trzy brytyjskie radary pasma X w Margate, Dover i Fairlight, których zasięg zobrazowania ograniczono do 35 mil morskich @ref-06. Wymagania pięciu systemów zestawiono w #link(<tab-2-1>)[tabeli 2.1].

#figure(
  academic-table(
    columns: (1.05fr, 1.15fr, 1.5fr),
    table.header(
      [*System i akwen*], [*Statki objęte obowiązkiem*], [*Ośrodki i wyposażenie*]
    ),
    [CALDOVREP, Cieśnina Kaletańska @ref-06],
    [od 300~GT],
    [Dover (kanał VHF 11) i Gris-Nez (kanał VHF 13); radary pasma X],

    [BELTREP, Wielki Bełt @ref-07],
    [od 50~GT oraz o wysokości nad wodą od 15~m],
    [służba Great Belt VTS (znak wywoławczy _Belt Traffic_)],

    [GOFREP, Zatoka Fińska @ref-08],
    [od 300~GT],
    [Helsinki, Tallinn i Petersburg; radar, AIS],

    [GIBREP, Cieśnina Gibraltarska @ref-09],
    [od 300~GT oraz każdy statek z ładunkiem niebezpiecznym lub zanieczyszczającym],
    [Tarifa i Tanger; radar, AIS],

    [TSVTS, Bosfor i Dardanele @ref-10],
    [meldunki SP1 i SP2],
    [2 ośrodki, 16 bezobsługowych stacji z radarem i kamerami, 4 radionamierniki VHF, 10 dopplerowskich mierników prądu],
  ),
  caption: [Obowiązkowe systemy meldunkowe i służby VTS na podejściach do Europy. Opracowano na podstawie @ref-06 @ref-07 @ref-08 @ref-09 @ref-10.],
) <tab-2-1>

System TSVTS, uruchomiony w 2003~r., obejmuje tor wodny o długości 164 mil morskich @ref-10. Zasięg stacji brzegowych kończy się jednak kilkadziesiąt mil od brzegu, dlatego poza cieśninami nadzór opiera się na odbiorze satelitarnym.

=== Porty i ich systemy informatyczne <sec-2-1-2>

Największe porty Europy leżą nad Morzem Północnym. W 2025~r. Rotterdam (#link(<fig-2-2>)[rys. 2.2]) przeładował 428,4~mln~t ładunków, w tym 197,0~mln~t ładunków płynnych, oraz 14,2~mln~TEU @ref-13, Antwerpia-Brugia 266,5~mln~t @ref-14, a Hamburg 114,6~mln~t @ref-15.

#figure(
  subfigures(
    width: 92%,
    labels: false,
    ("/assets/images/ch2-rotterdam-a.jpg", 1.333),
    ("/assets/images/ch2-rotterdam-b.jpg", 1.333),
  ),
  caption: [Port w Rotterdamie: obszar Maasvlakte (po lewej) i terminal kontenerowy (po prawej). Źródło: @ref-16 @ref-17.],
) <fig-2-2>

Praca portu zależy od dwóch systemów informatycznych: systemu operacyjnego terminalu (TOS), który planuje pracę suwnic i placów składowych, oraz portowego systemu wymiany danych (PCS), łączącego armatorów, spedytorów, przewoźników i służby celne. Agencja UE ds. Cyberbezpieczeństwa (ENISA) wskazuje, że stały dostęp podmiotów zewnętrznych do zasobów portu, zwłaszcza w środowisku PCS, znacznie powiększa powierzchnię ataku @ref-18. Przykładem takiej podatności był kod PIN uprawniający kierowcę do odbioru kontenera. W Antwerpii-Brugii zastąpił go obowiązkowy od stycznia 2024~r. system _Certified Pick up_ @ref-19: armator generuje cyfrowe prawo zwolnienia kontenera, przekazywane kolejnym firmom w łańcuchu, a terminal wydaje ładunek wyłącznie zidentyfikowanemu przewoźnikowi @ref-20. W Rotterdamie tę funkcję pełni usługa _Secure Chain_ systemu Portbase, w której awizację w terminalu może złożyć tylko upoważniony przewoźnik @ref-21.

Rotterdam i Hamburg należą do portów, które jako pierwsze wdrażały automatyzację przeładunków. Terminal ECT Delta w Rotterdamie, otwarty w 1993~r., był pierwszym terminalem kontenerowym z bezzałogowymi suwnicami placowymi i automatycznie kierowanymi pojazdami, a terminal Altenwerder w Hamburgu przejął to rozwiązanie w 2002~r. @ref-93. Pierwszeństwo we wdrożeniach nie oznacza jednak najwyższej sprawności w skali świata. Indeks _Container Port Performance Index_ Banku Światowego i S&P Global za 2025~r. porządkuje 400 portów według czasu pobytu kontenerowców w porcie. Pierwsze miejsce zajmuje w nim chiński port Fuzhou, jedynym portem europejskim w pierwszej dwudziestce jest Algeciras (12. miejsce), a Hamburg i Rotterdam zajmują odpowiednio 239. i 333. miejsce @ref-94. Indeks mierzy wyłącznie czas obsługi statku, a nie zakres zastosowanych technologii ani ochronę systemów informatycznych, dlatego nie rozstrzyga, które porty są najbardziej zaawansowane technicznie. Pokazuje natomiast, że porty europejskie nie są pod względem sprawności wzorcem dla portów azjatyckich.

=== Morska infrastruktura energetyczna <sec-2-1-3>

Morzem dociera do Europy także energia. Dla Polski podstawowe znaczenie mają dwie instalacje bałtyckie: gazociąg Baltic Pipe o przepustowości do 10~mld~m#super[3] rocznie, uruchomiony w październiku 2022~r. @ref-22, oraz terminal skroplonego gazu ziemnego (LNG) w Świnoujściu, którego zdolność regazyfikacji wzrosła od stycznia 2025~r. z 5 do 8,3~mld~m#super[3] rocznie @ref-23. Obie leżą na akwenie, na którym od 2022~r. dochodziło do uszkodzeń kabli i rurociągów (#link(<sec-2-2-2>)[podrozdział 2.2.2]).

=== System automatycznej identyfikacji statków <sec-2-1-4>

Konwencja SOLAS wymaga wyposażenia w AIS statków o pojemności brutto (GT) od 300 w żegludze międzynarodowej, statków towarowych od 500~GT w żegludze krajowej i wszystkich statków pasażerskich @ref-24. Urządzenie nadaje bez wezwania komunikaty dynamiczne (pozycja z odbiornika GNSS, kurs, prędkość) i statyczne (m.in. nazwa i numer MMSI). Parametry łącza radiowego podano w #link(<tab-2-2>)[tabeli 2.2]. Dostęp do kanału organizuje protokół SOTDMA, w którym każda stacja sama rezerwuje szczeliny czasowe, a początek ramki wyznacza czas z odbiornika GNSS @ref-25 @ref-26.

#figure(
  academic-table(
    columns: (1fr, 1.35fr, 1fr, 1.35fr),
    table.header(
      [*Parametr*], [*Wartość*], [*Parametr*], [*Wartość*]
    ),
    [Kanały],
    [161,975~MHz i 162,025~MHz, szerokość 25~kHz],
    [Moc nadajnika],
    [12,5~W (tryb obniżony 1~W)],

    [Modulacja],
    [GMSK, 9600~bit/s],
    [Raport pozycji w ruchu],
    [co 2–10~s, zależnie od prędkości i zmiany kursu],

    [Ramka],
    [1~min, 2250 szczelin czasowych],
    [Raport na kotwicy, dane statyczne],
    [co 3~min, co 6~min],
  ),
  caption: [Parametry łącza radiowego AIS klasy A. Opracowano na podstawie @ref-25.],
) <tab-2-2>

Z budowy systemu wynikają trzy ograniczenia. Komunikaty nie są szyfrowane ani uwierzytelniane. Utrata sygnału GNSS pozbawia nadajnik zarówno pozycji, jak i wspólnej podstawy czasu @ref-27. Satelita odbiera jednocześnie sygnały z wielu obszarów, w których szczeliny rezerwowano niezależnie, więc komunikaty nadane w tej samej szczelinie nakładają się i część z nich jest tracona @ref-28.

== Zagrożenia fizyczne na europejskich szlakach <sec-2-2>
#section-author[B. Krawisz]

Podrozdział obejmuje zagrożenia prowadzące do zniszczeń materialnych: ataki na statki, uszkodzenia infrastruktury podmorskiej, piractwo, przeprawy na przeciążonych łodziach i rozlewy olejowe. Dla każdego z nich opisano technikę wykrywania i jej ograniczenia.

=== Obserwacja strefy działań wojennych <sec-2-2-1>

Na Morzu Czarnym firma Ambrey odnotowała w 2026~r. ponad 300 ataków, w których według dziennika _Wall Street Journal_ zginęło ponad 30 marynarzy @ref-29. W październiku 2026~r. bezzałogowce uderzyły w co najmniej dziewięć statków u wybrzeży Rumunii i Bułgarii @ref-30, po czym Ukraina i 34 inne państwa wystąpiły do Rady IMO o wzmocnienie ochrony żeglugi @ref-31.

Statki w strefie działań wojennych często wyłączają AIS lub nadają fałszywe dane, dlatego podstawowym sensorem jest satelitarny radar z syntetyczną aperturą (SAR), niezależny od oświetlenia i zachmurzenia. Satelity Sentinel-1 pracują w paśmie C na częstotliwości 5,405~GHz i w trybie interferometrycznym szerokiego pasa (IW) obrazują pas o szerokości 250~km z rozdzielczością 5~m × 20~m. Docelową konstelację tworzą Sentinel-1C i Sentinel-1D, co daje sześciodniowy cykl powtarzania orbity; oba mają antenę do odbioru AIS @ref-32. Stalowy kadłub odbija sygnał znacznie silniej niż powierzchnia morza. Detektor SUMO, opracowany we Wspólnym Centrum Badawczym Komisji Europejskiej, wyszukuje takie echa metodą stałego poziomu fałszywych alarmów (CFAR): próg detekcji dobiera się do lokalnej jasności tła morskiego, tak aby odsetek fałszywych wykryć pozostawał stały @ref-33. Wykrycia kojarzy się z pozycjami AIS przeliczonymi na chwilę wykonania zobrazowania (#link(<fig-2-3>)[rys. 2.3a]). Echo bez odpowiadającego mu komunikatu wskazuje jednostkę, która nie nadaje, a komunikat bez echa – pozycję sfałszowaną. Rozdzielczość trybu IW pozwala wykryć statek, ale nie rozpoznać jego typu; do tego potrzebne są zobrazowania o rozdzielczości metrowej. Ten sam radar służy do wykrywania rozlewów olejowych (#link(<fig-2-3>)[rys. 2.3b]), opisanego w #link(<sec-2-2-5>)[podrozdziale 2.2.5].

#figure(
  subfigures(
    ("/assets/images/ch2-sar-ais-spill-a.png", 1.255),
    ("/assets/images/ch2-sar-ais-spill-b.jpg", 1.437),
  ),
  caption: [Zastosowania radaru SAR: (a) kojarzenie wykryć radarowych z pozycjami AIS (schemat), (b) rozlew olejowy na północ od Korsyki na zobrazowaniu satelity Sentinel-1 z października 2018~r. Źródło: (a) opracowanie z użyciem AI (Claude Fable 5.2) na podstawie @ref-33, (b) @ref-34.],
) <fig-2-3>

=== Ochrona infrastruktury podmorskiej <sec-2-2-2>

Od 2022~r. na Bałtyku uszkodzono gazociągi Nord Stream 1 i 2 (wrzesień 2022~r.), gazociąg Balticconnector i kabel telekomunikacyjny (październik 2023~r., statek _Newnew Polar Bear_), kable BCS East-West Interlink i C-Lion 1 (listopad 2024~r., statek _Yi Peng 3_) oraz kabel energetyczny Estlink 2 i cztery kable telekomunikacyjne (grudzień 2024~r., zbiornikowiec _Eagle S_) @ref-35 @ref-36. Sam ślad ruchu statku nie rozstrzyga, czy kotwicę wleczono celowo, a Chiny jako państwo bandery przez ponad miesiąc nie dopuszczały śledczych na pokład _Yi Peng 3_ @ref-35.

W styczniu 2025~r. NATO rozpoczęło operację _Baltic Sentry_ z udziałem fregat, samolotów patrolowych i bezzałogowców morskich @ref-35 @ref-36. Wykrywanie opiera się na dwóch technikach. Pierwszą jest analiza zachowania statków. System Nordic Warden państw Połączonych Sił Ekspedycyjnych (JEF), obsługiwany z dowództwa w Northwood, wylicza na podstawie AIS i innych źródeł ryzyko stwarzane przez każdą jednostkę wchodzącą do jednego z 22 obszarów zainteresowania @ref-37. Drugą jest rozłożony światłowodowy czujnik akustyczny (DAS), pokazany na #link(<fig-2-4>)[rys. 2.4]. Interrogator na brzegu wysyła do włókna impulsy laserowe i mierzy fazę światła rozproszonego wstecznie. Fala akustyczna odkształca włókno i zmienia tę fazę, a czas powrotu sygnału wskazuje miejsce zdarzenia. Typowy zasięg wynosi kilkadziesiąt kilometrów przy rozdzielczości kilku metrów, a z kompresją impulsu przekracza 100~km. W eksperymencie na kablu o długości 28~km koło Zeebrugge, przy bazie pomiarowej około 10~m, statki lokalizowano ze średnim błędem 141~m bez korzystania z AIS @ref-38. W czerwcu 2026~r. fińska Straż Graniczna przetestowała na kablu operatora Elisa wykrywanie jednostki wlokącej kotwicę @ref-39.

#figure(
  box(stroke: 0.4pt + hairline, inset: 2pt, image("../assets/images/ch2-das-cable.png", width: 85%)),
  caption: [Zasada działania rozłożonego światłowodowego czujnika akustycznego w kablu podmorskim. Źródło: opracowanie z użyciem AI (Claude Fable 5.2) na podstawie @ref-38.],
) <fig-2-4>

=== Piractwo i systemy alarmowe <sec-2-2-3>

Według Międzynarodowego Biura Morskiego (IMB) od stycznia do września 2026~r. piraci somalijscy uprowadzili osiem statków i odpowiadali za 94% marynarzy wziętych w tym okresie jako zakładnicy @ref-40. Na trasie przez Zatokę Adeńską statki pozostają poza zasięgiem brzegowych stacji AIS, dlatego nadzór opiera się na dwóch systemach wymaganych konwencją SOLAS. System identyfikacji i śledzenia dalekiego zasięgu (LRIT) obejmuje statki pasażerskie oraz statki towarowe od 300~GT @ref-41. Terminal satelitarny statku przekazuje identyfikator, pozycję i czas co 6 godzin @ref-42, a państwo nadbrzeżne ma prawo do danych o statkach w odległości do 1000 mil morskich od swojego wybrzeża @ref-41. Dane jednostek pod banderami państw UE rozprowadza centrum EU LRIT CDC prowadzone przez Europejską Agencję Bezpieczeństwa Morskiego (EMSA) @ref-43. Statkowy system alarmowy (SSAS) ma co najmniej dwa punkty aktywacji, w tym jeden na mostku. Alarm trafia do właściwej władzy na lądzie, nie jest sygnalizowany na statku i nie dociera do innych jednostek @ref-44.

=== Wykrywanie małych łodzi <sec-2-2-4>

W 2025~r. na granicach zewnętrznych UE wykryto niespełna 178~tys. nielegalnych przekroczeń, o 26% mniej niż rok wcześniej @ref-45. Łodzie używane do przepraw nie mają AIS, a jako niskie obiekty z gumy lub drewna dają słabe echo radarowe. Usługi _Eurosur Fusion Services_ agencji Frontex łączą zobrazowania optyczne i radarowe, automatyczne wykrywanie jednostek, obliczenia przewidujące ich pozycję oraz prognozy pogody i stanu morza @ref-46. Rozwiązaniem regionalnym jest hiszpański system SIVE, wdrażany od 2002~r., początkowo w rejonie Algeciras. Ponad 80 bezobsługowych stacji z radarem i głowicą optoelektroniczną z kamerą podczerwieni, nadzorowanych zdalnie z ośrodków dowodzenia Guardia Civil, obejmuje ponad 70% wybrzeża @ref-47.

=== Radarowa detekcja rozlewów olejowych <sec-2-2-5>

Warstwa oleju wygładza powierzchnię morza i osłabia sygnał wracający do radaru, dlatego rozlew jest na zobrazowaniu SAR ciemną plamą (#link(<fig-2-3>)[rys. 2.3b]) @ref-48. Metoda działa w ograniczonym przedziale prędkości wiatru: potrzeba co najmniej około 1,5~m/s, a powyżej 6–10~m/s wykrycie staje się utrudnione @ref-49. Do wstępnej klasyfikacji plam stosuje się sieci neuronowe, np. U-Net z mechanizmem uwagi, zasilane danymi polarymetrycznymi i prędkością wiatru @ref-50. Usługa CleanSeaNet agencji EMSA analizuje ponad 3000 zobrazowań rocznie @ref-51. Alert jest dostępny w ciągu 30 minut od wykonania zobrazowania, a położenie plamy zestawia się z danymi o ruchu statków, aby wskazać prawdopodobnego sprawcę @ref-48.

== Zagrożenia cyfrowe na europejskich szlakach <sec-2-3>
#section-author[S. Nieradko]

Nawigacja i nadzór ruchu opierają się na sygnałach radiowych o małej mocy i na protokołach bez uwierzytelniania. Podrozdział opisuje zakłócanie globalnych systemów nawigacji satelitarnej (GNSS), fałszowanie AIS, ataki na systemy informatyczne oraz środki techniczne ograniczające ich skutki.

=== Sygnał GNSS i mechanizmy zakłóceń <sec-2-3-1>

Sygnały otwarte GPS L1 C/A i Galileo E1 mają tę samą częstotliwość nośną 1575,42~MHz. Gwarantowana minimalna moc sygnału przy powierzchni Ziemi wynosi −158,5~dBW dla GPS L1 C/A i −157,25~dBW dla Galileo E1 @ref-52 @ref-53, przy czym satelity Galileo krążą na wysokości 23~222~km @ref-54. Jest to poziom o około 17~dB niższy od mocy szumu cieplnego w paśmie 2~MHz, a odbiór umożliwia dopiero korelacja z kodem rozpraszającym. Na #link(<fig-2-5>)[rys. 2.5b] obliczono moc sygnału zakłócającego w funkcji odległości dla propagacji w wolnej przestrzeni: nadajnik o mocy 1~W daje w odległości 10~km sygnał o 42~dB silniejszy od sygnału satelity. Potwierdzają to próby brytyjskich i irlandzkich służb latarniowych z 2008~r. u przylądka Flamborough Head, w których nadajnik o mocy około 1,5~W pozbawił statek pozycji GPS, a obraz systemu map elektronicznych (ECDIS) przestał się aktualizować @ref-27.

Rozróżnia się trzy mechanizmy. Zagłuszanie (ang. _jamming_) polega na emisji szumu lub sygnału o przestrajanej częstotliwości, która uniemożliwia śledzenie kodu. Fałszowanie (ang. _spoofing_) to emisja sygnałów o strukturze zgodnej z satelitarnymi, lecz ze zmienionym opóźnieniem lub treścią depeszy nawigacyjnej, przez co odbiornik wyznacza błędną pozycję lub czas. Trzecim mechanizmem jest retransmisja przechwyconego sygnału (ang. _meaconing_) @ref-55. Błąd przenosi się na urządzenia mostka zasilane pozycją GNSS, w tym ECDIS (#link(<fig-2-5>)[rys. 2.5a]) i AIS. Zagłuszanie rozpoznaje się w odbiorniku po spadku stosunku mocy nośnej do gęstości szumu (C/N#sub[0]) i po zmianie nastawy automatycznej regulacji wzmocnienia (ARW) @ref-56. Antena wieloelementowa o sterowanej charakterystyce pozwala ustawić minimum charakterystyki w kierunku źródła zakłóceń albo wiązki w kierunkach satelitów @ref-57.

#figure(
  subfigures(
    ("/assets/images/ch2-ecdis-jamming-a.jpg", 1.24),
    ("/assets/images/ch2-ecdis-jamming-b.png", 1.734),
  ),
  caption: [Podatność nawigacji statku na zakłócenia: (a) stanowisko radaru i systemu ECDIS na mostku, (b) obliczona moc sygnału zakłócającego na tle mocy sygnału GPS (propagacja w wolnej przestrzeni, anteny izotropowe). Źródło: (a) @ref-58, (b) opracowanie z użyciem AI (Claude Fable 5.2) na podstawie @ref-52.],
) <fig-2-5>

=== Wykrywanie i mapowanie zakłóceń GNSS <sec-2-3-2>

Ośrodek NATO Shipping Centre wymienia wśród rejonów zakłóceń Bałtyk, w szczególności Zatokę Fińską i okolice obwodu królewieckiego @ref-55. Lokalną charakterystykę zjawiska pokazują pomiary firmy GPSPATRON prowadzone z Uniwersytetem Morskim w Gdyni. Stacjonarny czujnik na terenie uczelni zarejestrował od czerwca do listopada 2024~r. 84 godziny zakłóceń, wyłącznie w postaci zagłuszania @ref-59. Czujnik na statku badawczym wypływającym z Gdańska zarejestrował od czerwca do października 2025~r. zdarzenia złożone: fałszowanie sygnału GPS L1 przy jednoczesnym zagłuszaniu systemów GLONASS, Galileo i BeiDou, co pozostawia odbiornikowi wyłącznie podrobiony sygnał. Od końca czerwca do końca lipca łączny czas fałszowania przekroczył cztery doby, a poziom zakłóceń na otwartym morzu był do 15~dB wyższy niż w porcie i rósł w kierunku wód obwodu królewieckiego @ref-60.

W Zatoce Perskiej i Zatoce Omańskiej w pierwszych ośmiu dniach konfliktu rozpoczętego w lutym 2026~r. zakłócenia objęły 2694 statki @ref-61. Pozycje jednostek w AIS pojawiały się na lotniskach i w głębi lądu, a część armatorów wyłączała nadajniki @ref-62. Skupiska takich pozycji są podstawą mapowania zakłóceń z danych AIS. Metodą niezależną jest lokalizacja nadajnika z niskiej orbity: zsynchronizowane odbiorniki na kilku satelitach mierzą różnicę czasu i częstotliwości odbioru tego samego sygnału (T/FDOA), z której wyznacza się położenie źródła @ref-63.

=== Metody fałszowania systemu AIS <sec-2-3-3>

Komunikat AIS nie zawiera elementu potwierdzającego nadawcę (#link(<sec-2-1-4>)[podrozdział 2.1.4]), więc do zafałszowania obrazu ruchu wystarczają proste zabiegi: wyłączenie nadajnika, wprowadzenie cudzego lub nieistniejącego numeru MMSI, nadawanie pozycji wytworzonej poza odbiornikiem GNSS albo deklarowanie bandery, do której statek nie ma prawa. Amerykański urząd OFAC wskazuje jako sygnał ostrzegawczy numer MMSI, którego prefiks kraju jest sprzeczny z deklarowaną banderą @ref-64. W listopadzie 2026~r. firma Windward opisała siedem objętych sankcjami zbiornikowców, które przez 90 dni nadawały pozycje dryfu u wejścia do Bosforu, ukrywając zawinięcia do Noworosyjska @ref-65. Jednostki te należą do tzw. floty cieni. Unijny zakaz wstępu do portów obejmuje po 20. pakiecie sankcji z kwietnia 2026~r. 632 statki @ref-66.

Wykrywanie polega na sprawdzaniu spójności komunikatów z obrazem SAR (#link(<sec-2-2-1>)[podrozdział 2.2.1]), z kinematyką statku (skoki pozycji, prędkość nieosiągalna dla danego typu jednostki) oraz z pomiarem radiowym, ponieważ przesunięcie Dopplera odebranego sygnału nie zależy od treści komunikatu. Sam brak komunikatów nie dowodzi wyłączenia nadajnika, gdyż przy dużym natężeniu ruchu odbiornik satelitarny traci część z nich wskutek kolizji @ref-28.

Rozwiązaniem systemowym jest następca AIS, system wymiany danych w paśmie VHF (VDES), opisany w zaleceniu ITU-R M.2092. Poprawki do konwencji SOLAS przyjęte w maju 2026~r. dopuszczają go od stycznia 2028~r. jako zamiennik AIS, a uwierzytelnianiu komunikatów poświęcono wytyczną IALA G1192 @ref-67. Według IMO system przesyła dane szybciej niż AIS, w relacjach statek–statek i statek–brzeg, przez stacje naziemne i satelity, oraz umożliwia uwierzytelnianie komunikatów AIS, co ma ograniczyć ich fałszowanie @ref-97. Poprawki dopuszczają VDES, lecz go nie nakazują, dlatego po 2028~r. urządzenia obu systemów będą używane równolegle.

=== Cyberbezpieczeństwo systemów statkowych i portowych <sec-2-3-4>

Skalę możliwych skutków pokazał atak NotPetya z czerwca 2017~r. U armatora Maersk unieruchomił 17 z 76 obsługiwanych portów. Odtworzenie 4000 serwerów i 45~000 stacji roboczych trwało 10 dni, a pełny powrót do normalnej pracy blisko dwa miesiące @ref-68. Straty oszacowano na 200–300~mln~USD @ref-69.

Rezolucja IMO MSC.428(98) zaleca ujęcie ryzyka cybernetycznego w systemie zarządzania bezpieczeństwem armatora najpóźniej przy pierwszym rocznym przeglądzie po 1 stycznia 2021~r. @ref-70. Wymagania techniczne wprowadziło zrzeszenie towarzystw klasyfikacyjnych IACS: przepisy UR E26, dotyczące odporności statku jako całości, i UR E27, dotyczące systemów i urządzeń pokładowych, obowiązują statki zakontraktowane od lipca 2024~r. @ref-71. Jednym z wymagań jest podział sieci statku na strefy bezpieczeństwa, w tym oddzielenie sieci biurowej od sieci sterowania napędem, balastem i ładunkiem. Porty podlegają w UE dyrektywie NIS 2, która zalicza transport wodny do sektorów kluczowych @ref-72.

=== Technologie zapewniania odporności <sec-2-3-5>

Pierwszą grupą rozwiązań jest uwierzytelnianie sygnału. Usługa OSNMA systemu Galileo, operacyjna od lipca 2025~r. @ref-73, dodaje do depeszy nawigacyjnej I/NAV sygnału E1-B 40 bitów w polu dotąd zarezerwowanym. Wykorzystuje protokół TESLA, w którym kody uwierzytelniające oblicza się kluczem ujawnianym z opóźnieniem, a klucz główny łańcucha potwierdza podpis ECDSA @ref-74. OSNMA chroni treść depeszy, lecz nie pomiar odległości, dlatego nie wykrywa retransmisji. Lukę tę ma zamknąć usługa uwierzytelniania sygnału (SAS). We wrześniu 2026~r. pięć satelitów Galileo nadawało szyfrowany sygnał testowy, z którego odbiorniki na poligonie Jammertest w Norwegii wyznaczyły pozycję w warunkach fałszowania @ref-75.

W amerykańskim systemie GPS, opisanym obok Galileo w #link(<sec-1-2-2>)[podrozdziale 1.2.2], uwierzytelnianie sygnału cywilnego pozostaje na etapie eksperymentu. Protokół Chimera, opracowany w laboratorium badawczym sił powietrznych USA (AFRL), uwierzytelnia łącznie dane orbitalne i pomiar odległości między satelitą a odbiornikiem @ref-95, czyli obejmuje w jednym mechanizmie to, co w Galileo rozdzielono między usługi OSNMA i SAS. Testuje się go na eksperymentalnym satelicie NTS-3, wyniesionym w sierpniu 2025~r. @ref-96. Spośród tych dwóch systemów odbiornik statkowy może więc obecnie potwierdzić kryptograficznie pochodzenie depeszy nawigacyjnej wyłącznie w Galileo.

Drugą grupą są odbiorniki wielosystemowe. Norma IMO MSC.401(95), stosowana do urządzeń instalowanych od końca 2017~r., stwierdza, że odporność na zakłócenia rośnie przy użyciu co najmniej dwóch niezależnych systemów radionawigacyjnych lub częstotliwości @ref-76. Pomiary z Zatoki Gdańskiej pokazują jednak, że zagłuszenie pozostałych konstelacji pozostawia odbiornik z jednym, sfałszowanym systemem @ref-60.

Trzecią grupą jest radionawigacja naziemna. Na Bałtyku działa pierwsze na świecie wielkoobszarowe pole testowe systemu R-Mode: osiem nadajników na odcinku około 800~km między Helgolandem a Sztokholmem @ref-77. Sygnały pomiarowe dodano do emisji istniejących radiolatarni średniofalowych, w Polsce w Rozewiu i Dziwnowie na częstotliwościach około 300~kHz @ref-78, oraz stacji bazowych VDES. W projekcie uczestniczyły Urząd Morski w Gdyni i Instytut Łączności @ref-79. W pomiarach Instytutu błąd wyznaczenia odległości w kanale VDES wyniósł około 24~m (wartość skuteczna) przy bezpośredniej widoczności anten @ref-80. Do czasu wdrożenia takich systemów niezależnym źródłem pozycji pozostają radar, żyrokompas z logiem oraz układy inercjalne, których błąd narasta z czasem.

== Odpowiedź Europy: technologie wspólnego nadzoru morskiego <sec-2-4>
#section-author[F. Dawidowski]

Techniki wykrywania opisane w #link(<sec-2-2>)[podrozdziałach 2.2] i #link(<sec-2-3>)[2.3] mają ograniczenia wynikające z zasady ich działania, dlatego w UE rozwija się je jako ogniwa jednego łańcucha nadzoru. Dane z sensorów satelitarnych, brzegowych i lotniczych łączy się w jeden obraz sytuacji, analizuje automatycznie, weryfikuje na żądanie i udostępnia służbom odpowiedzialnym za reakcję (#link(<fig-2-6>)[rys. 2.6]). W podrozdziale omówiono kolejne ogniwa tego łańcucha: fuzję danych z automatyczną analizą zachowań statków, obserwację uruchamianą na żądanie, wymianę informacji między systemami krajowymi oraz satelitarną łączność i ratownictwo.

#figure(
  box(stroke: 0.4pt + hairline, inset: 2pt, image("../assets/images/ch2-surveillance-chain.png", width: 92%)),
  caption: [Europejski łańcuch nadzoru morskiego: od zbierania danych, przez fuzję i automatyczną analizę zachowań statków (ABM), do alertu, weryfikacji i wymiany informacji między służbami. Źródło: opracowanie z użyciem AI (Claude Opus 5.5) na podstawie @ref-81 @ref-83 @ref-87.],
) <fig-2-6>

=== Fuzja danych i automatyczna analiza zachowań statków <sec-2-4-1>

Podstawą europejskiego obrazu sytuacji morskiej jest system SafeSeaNet, wynikający z dyrektywy 2002/59/WE ustanawiającej wspólnotowy system monitorowania i informacji o ruchu statków @ref-82. Na jego bazie EMSA udostępnia Zintegrowane Usługi Morskie (IMS), w których pozycje z brzegowych i satelitarnych odbiorników AIS, raporty LRIT i VMS oraz wykrycia z zobrazowań satelitarnych łączy się z danymi zgłoszeniowymi statków @ref-81 @ref-82. Pierwszym etapem przetwarzania jest kojarzenie rekordów: komunikaty dotyczące tej samej jednostki łączy się na podstawie numerów IMO i MMSI, a przy ich braku na podstawie zgodności pozycji, kursu i prędkości w czasie. Wynikiem jest jeden ślad (ang. _track_) każdej jednostki zamiast zbioru niezależnych punktów pochodzących z różnych systemów.

Ze względu na liczbę jednocześnie śledzonych jednostek ślady analizuje się automatycznie. Algorytmy automatycznego monitorowania zachowań (ABM), stosowane w IMS od 2015~r., są regułami definiowanymi przez użytkownika i sprawdzanymi w sposób ciągły dla wszystkich jednostek w zadanym obszarze @ref-81. Wariant działający w czasie zbliżonym do rzeczywistego (NRT-ABM) powiadamia użytkownika w ciągu około 15 minut od wystąpienia zdarzenia, a wariant historyczny (H-ABM) wyszukuje zdarzenia w danych archiwalnych dla zadanego scenariusza. Część zdarzeń, np. zawinięcia do portów, dryf, przeładunki między statkami (STS) i przerwy w raportowaniu, rejestruje się w sposób ciągły w skali globalnej @ref-81. Zestawy reguł dobiera się do zadań służby. W nadzorze bezpieczeństwa stosuje się m.in. wykrywanie dryfu, spotkań na morzu, zaniku raportów i fałszowania pozycji, w ochronie granic – wejście do obszaru, kurs na brzeg i odległość od brzegu, a w kontroli rybołówstwa – nagłe zmiany prędkości i kursu @ref-81. Reguły wykrywające fałszowanie pozycji opierają się na kontrolach spójności opisanych w #link(<sec-2-3-3>)[podrozdziale 2.3.3].

Alert ABM nie stanowi dowodu naruszenia, lecz wskazuje miejsce i czas wymagające weryfikacji innym sensorem (#link(<sec-2-4-2>)[podrozdział 2.4.2]). Ograniczeniem metody jest zależność od jakości danych wejściowych: reguła oparta wyłącznie na komunikatach kooperacyjnych nie wykryje jednostki, która nie nadaje i nie znalazła się na żadnym zobrazowaniu, a sfałszowane komunikaty mogą zostać połączone w pozornie wiarygodny ślad.

=== Obserwacja na żądanie: satelity i bezzałogowe statki powietrzne <sec-2-4-2>

Usługa Copernicus Maritime Surveillance (CMS), realizowana przez EMSA w imieniu Komisji Europejskiej jako usługa bezpieczeństwa programu Copernicus, dostarcza uprawnionym instytucjom zobrazowania satelitarne i produkty o wartości dodanej @ref-83. Rodzaj zobrazowania, radarowy lub optyczny, dobiera się do zadania @ref-83: radar zapewnia obserwację niezależną od pogody, a zobrazowania optyczne bardzo wysokiej rozdzielczości (VHR) pozwalają rozpoznać typ jednostki. Usługę uruchamia się na wniosek użytkownika, a czas dostawy zależy od terminu przelotu satelity, wielkości obszaru i złożoności produktu @ref-84. Katalog produktów obejmuje wykrywanie statków, obiektów, aktywności i rozlewów olejowych. Raport wykrycia statku zawiera pozycję echa, miarę pewności wykrycia w skali 1–100% oraz, jeżeli jest to możliwe, długość i szerokość jednostki wraz z oszacowaniem błędu @ref-84. Wykrycia koreluje się następnie ze śladami z IMS, co pozwala sprawdzić alert ABM wygenerowany dla danego akwenu.

Satelita obserwuje akwen jedynie w chwili przelotu, dlatego uzupełnieniem są bezzałogowe systemy powietrzne (RPAS), zdolne do wielogodzinnego dozorowania wskazanego obszaru. Rozwiązaniem charakterystycznym dla obszaru kontroli emisji (ECA) Morza Północnego i kanału La Manche jest pomiar emisji ze statków za pomocą drona. Bezzałogowy śmigłowiec Schiebel Camcopter S-100, udostępniany przez EMSA i operowany przez firmę Nordic Unmanned, przelatuje przez smugę spalin statku, a czujnik firmy Explicit analizuje pobrane próbki gazu @ref-85. Na tej podstawie oblicza się poziom związków siarki i azotu, a wskazanie przekroczenia norm może skutkować inspekcją w następnym porcie zawinięcia. Od 2020~r. dron w tej konfiguracji wykonał ponad 430 godzin lotu nad ponad 600 statkami i przeprowadził pomiary dla 375 statków handlowych @ref-85. Na Morzu Śródziemnym Frontex wykorzystuje bezzałogowiec średniego pułapu o długim czasie lotu (MALE) Heron 1, eksploatowany w modelu usługowym z Malty i Krety. W operacji maltańskiej przekroczył on w 2026~r. 10~000 godzin lotu @ref-86.

=== Wymiana danych między służbami: środowisko CISE <sec-2-4-3>

Dane o sytuacji morskiej gromadzi w UE wiele instytucji, m.in. administracje morskie, straże graniczne, służby rybackie, celne i ochrony środowiska oraz marynarki wojenne, z których każda korzysta z własnego systemu. Wspólne środowisko wymiany informacji (CISE) nie zastępuje tych systemów, lecz łączy je w architekturze zdecentralizowanej, w której informacje przesyła się bezpośrednio między systemami uczestników @ref-87. Każdy uczestnik stosuje dwa komponenty. Węzeł CISE jest oprogramowaniem wspólnym dla wszystkich partnerów, lecz zarządzanym przez każdego z nich samodzielnie. Adapter tłumaczy formaty danych i protokoły komunikacyjne systemu krajowego na format standardowy @ref-87. Standard tworzą model danych CISE oraz model usług, czyli wspólny protokół komunikacyjny @ref-87. Rozwiązanie to ogranicza liczbę wymaganych interfejsów: instytucja wdraża jedno tłumaczenie formatu zamiast osobnego połączenia z każdym partnerem. Pozwala to przekazać alert wygenerowany w systemie jednej służby (#link(<sec-2-4-1>)[podrozdział 2.4.1]) innej służbie w jej własnym formacie, bez ręcznego przepisywania danych. Po fazie przejściowej w latach 2019–2023 CISE weszło w 2024~r. w fazę operacyjną, której celem jest pełne włączenie wymiany informacji w codzienną działalność służb morskich @ref-88.

=== Łączność satelitarna i ratownictwo: Galileo RLS, GOVSATCOM i IRIS#super[2] <sec-2-4-4>

Europejskim rozszerzeniem systemu Cospas-Sarsat jest usługa kanału zwrotnego (RLS) systemu Galileo, uznana za operacyjną w styczniu 2020~r. @ref-89. Satelity Galileo przekazują do radiopławy awaryjnej potwierdzenie odebrania alarmu, osadzone w nadawanych przez nie sygnałach. W większości przypadków potwierdzenie dociera w ciągu kilku minut, a najpóźniej po 30 minutach @ref-89. Osoba w niebezpieczeństwie uzyskuje w ten sposób informację, że alarm przyjęto i akcja ratownicza została podjęta. W marcu 2021~r. rada Cospas-Sarsat zatwierdziła osiągnięcie przez usługę pełnej zdolności operacyjnej w skali globalnej @ref-90.

Druga grupa rozwiązań dotyczy łączności służb państwowych. Program GOVSATCOM łączy istniejące zasoby rządowej i wojskowej łączności satelitarnej państw członkowskich i udostępnia je w sposób bezpieczny i anonimowy przez naziemną infrastrukturę GOVSATCOM Hub, nadzorowaną przez agencję EUSPA @ref-91. Usługi uruchomiono w styczniu 2026~r., a wśród uprawnionych użytkowników wymieniono m.in. Frontex @ref-91. Docelowo usługi rządowe ma świadczyć konstelacja IRIS#super[2]. Umowa wykonawcza podpisana w sierpniu 2026~r. przewiduje 348 satelitów, w tym 330 na wyższej orbicie niskiej (LEO) i 18 na orbicie średniej (MEO), oraz dodatkowe 66 satelitów do zadań obronnych, bezpieczeństwa i reagowania kryzysowego. Pierwsze starty zaplanowano na 2029~r., a świadczenie usług od 2030~r. @ref-92. Zapewni to jednostkom i bezzałogowcom służb państwowych szyfrowane łącze również poza zasięgiem sieci naziemnych.

=== Wnioski: luki technologiczne i kierunki rozwoju <sec-2-4-5>

Z analizy rozwiązań opisanych w rozdziale 2 wynikają cztery wnioski. Po pierwsze, podstawowym źródłem danych o ruchu statków pozostaje AIS, system pozbawiony uwierzytelniania (#link(<sec-2-1-4>)[podrozdział 2.1.4]). Wiarygodność europejskiego obrazu sytuacji zależy zatem od weryfikacji sensorami niekooperacyjnymi: radarem satelitarnym, zobrazowaniami optycznymi, bezzałogowcami i czujnikami światłowodowymi (#link(<sec-2-2-1>)[podrozdziały 2.2.1], #link(<sec-2-2-2>)[2.2.2] i #link(<sec-2-4-2>)[2.4.2]). Kierunkiem rozwoju jest uwierzytelnianie komunikatów w systemie VDES oraz sygnałów nawigacyjnych w usługach OSNMA i SAS (#link(<sec-2-3-3>)[podrozdziały 2.3.3] i #link(<sec-2-3-5>)[2.3.5]). Najbliższą datą graniczną jest 1 stycznia 2028~r., od którego statki mogą zastąpić AIS systemem VDES. Będzie to pierwsza zmiana usuwająca przyczynę fałszowania obrazu ruchu, a nie tylko ułatwiająca jego wykrywanie, przy czym jej skutki będą narastać stopniowo, wraz z wymianą urządzeń na statkach.

Po drugie, obserwacja satelitarna ma ograniczoną ciągłość: akwen jest widoczny wyłącznie w chwili przelotu, a zobrazowanie zamawia się z wyprzedzeniem. Ciągły nadzór nad wąskimi gardłami i infrastrukturą podmorską zapewniają sensory stałe, takie jak radary VTS i czujniki DAS, natomiast satelity i bezzałogowce służą przede wszystkim do weryfikacji alertów.

Po trzecie, CISE ogranicza rozproszenie danych między służbami, lecz jego skuteczność zależy od liczby podłączonych systemów krajowych i od gotowości instytucji, w tym wojskowych, do udostępniania informacji. Wspólnym kierunkiem rozwoju jest dalsza automatyzacja analizy, w tym rozbudowa zestawów reguł ABM, oraz bezpieczna łączność GOVSATCOM i IRIS#super[2], umożliwiająca przekazywanie wyników tej analizy jednostkom na morzu.

Po czwarte, zestawienie z rozwiązaniami amerykańskimi opisanymi w #link(<sec-1-3>)[podrozdziale 1.3] pokazuje, że po obu stronach Atlantyku stosuje się te same klasy narzędzi, w tym odbiór AIS z orbity i system Cospas-Sarsat. Różnice dotyczą organizacji nadzoru i tempa wdrożeń. W Stanach Zjednoczonych zadania dzieli kilka instytucji jednego państwa, m.in. Straż Przybrzeżna (USCG), natomiast w UE są one rozłożone między agencje unijne i służby wielu państw członkowskich, co tłumaczy potrzebę wspólnego nadzoru morskiego opartego na wymianie danych w środowisku CISE. W nawigacji satelitarnej Europa wdrożyła uwierzytelnianie wcześniej: usługa OSNMA działa operacyjnie, a jej amerykański odpowiednik pozostaje eksperymentem (#link(<sec-2-3-5>)[podrozdział 2.3.5]).

== Podsumowanie <sec-2-5>

Nadzór nad żeglugą wokół Europy opiera się na kilku warstwach o różnym zasięgu. W cieśninach i na podejściach do portów działają systemy rozgraniczenia ruchu, obowiązkowe systemy meldunkowe i służby VTS, a poza zasięgiem stacji brzegowych pozostają odbiór satelitarny AIS, system LRIT i zobrazowania radarowe SAR. Żadna z tych technik nie wystarcza samodzielnie: AIS nie jest uwierzytelniany, radar SAR obrazuje dany akwen co kilka dni i nie pozwala rozpoznać typu jednostki, a obserwacja z orbity nie obejmuje dna morskiego, dlatego ochronę kabli uzupełniają czujniki światłowodowe DAS.

Zagrożenia fizyczne i cyfrowe są ze sobą powiązane. Jednostki uczestniczące w atakach, uszkodzeniach infrastruktury lub obchodzeniu sankcji wyłączają nadajniki AIS albo nadają fałszywe dane, a zakłócenia GNSS zniekształcają jednocześnie pozycję statku i obraz ruchu widziany przez służby. Wykrywanie polega więc na zestawianiu niezależnych źródeł: echa radarowego z komunikatem AIS, zgłoszonej pozycji z kinematyką statku oraz pomiaru radiowego z treścią komunikatu.

Rozwiązania zwiększające odporność są na różnym etapie wdrożenia. Operacyjnie działają uwierzytelnianie depeszy Galileo (OSNMA), odbiorniki wielosystemowe i wymagania cyberbezpieczeństwa dla nowych statków. W fazie testów pozostają uwierzytelnianie sygnału (SAS), system VDES jako następca AIS oraz naziemny system R-Mode na Bałtyku. Najwięcej może zmienić VDES: od 1 stycznia 2028~r. statki mogą stosować go zamiast AIS, a uwierzytelnianie komunikatów utrudni podszywanie się pod inne jednostki i nadawanie fałszywych pozycji. Do tego czasu, a także później, dopóki oba systemy będą używane równolegle, wiarygodność obrazu ruchu zależy od weryfikacji niezależnymi sensorami.

Rola Europy nie ogranicza się do systemu Galileo. Własnymi rozwiązaniami europejskimi są również satelity radarowe Sentinel-1 programu Copernicus, usługi agencji EMSA, środowisko CISE, łączność GOVSATCOM i IRIS#super[2] oraz pole testowe R-Mode. W uwierzytelnianiu sygnału nawigacyjnego Europa wyprzedza Stany Zjednoczone, gdzie analogiczny mechanizm dla GPS jest dopiero testowany. Pod względem sprawności portów przewagę mają natomiast porty azjatyckie. Wspólny nadzór morski, czyli łączenie danych wielu służb i państw w jeden obraz sytuacji, jest odpowiedzią na rozproszenie kompetencji w UE i pozostaje zbieżny z wnioskiem rozdziału 1 o współpracy państw po obu stronach Atlantyku.
